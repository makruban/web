// Тести посередника: npm test (потрібен лише Node.js, без встановлення пакетів).
import { test, beforeEach, afterEach } from 'node:test';
import assert from 'node:assert/strict';

import worker from '../src/index.js';
import { formatMessage, validate } from '../src/lead.js';

const SITE = 'https://byruban.com';

const env = (extra = {}) => ({
  TELEGRAM_BOT_TOKEN: '123:TEST',
  TELEGRAM_CHAT_ID: '42',
  ALLOWED_ORIGINS: 'https://byruban.com, https://www.byruban.com, http://localhost:8080',
  ...extra,
});

const lead = (extra = {}) => ({
  name: 'Олена',
  contact: '@olena_coffee',
  company: 'Кавʼярня',
  process: 'Щовечора відповідаємо в директі',
  website: '',
  elapsed: 12000,
  ...extra,
});

function post(body, { origin = SITE, headers = {} } = {}) {
  return new Request('https://byruban-form.example.workers.dev/', {
    method: 'POST',
    headers: { 'Content-Type': 'application/json', ...(origin ? { Origin: origin } : {}), ...headers },
    body: typeof body === 'string' ? body : JSON.stringify(body),
  });
}

let calls;
const realFetch = globalThis.fetch;

beforeEach(() => {
  calls = [];
  globalThis.fetch = async (url, init) => {
    calls.push({ url: String(url), body: JSON.parse(init.body) });
    return new Response(JSON.stringify({ ok: true }), { status: 200 });
  };
});

afterEach(() => {
  globalThis.fetch = realFetch;
});

test('справжня заявка йде в Telegram з CORS для сайту', async () => {
  const res = await worker.fetch(post(lead()), env());
  assert.equal(res.status, 200);
  assert.deepEqual(await res.json(), { ok: true });
  assert.equal(res.headers.get('Access-Control-Allow-Origin'), SITE);
  assert.equal(calls.length, 1);
  assert.equal(calls[0].url, 'https://api.telegram.org/bot123:TEST/sendMessage');
  assert.equal(calls[0].body.chat_id, '42');
  assert.equal(calls[0].body.parse_mode, 'HTML');
  assert.match(calls[0].body.text, /Олена/);
  assert.match(calls[0].body.text, /@olena_coffee/);
  assert.doesNotMatch(calls[0].body.text, /бота/);
});

test('чужий сайт отримує 403 і нічого не надсилається', async () => {
  const res = await worker.fetch(post(lead(), { origin: 'https://evil.example' }), env());
  assert.equal(res.status, 403);
  assert.equal(res.headers.get('Access-Control-Allow-Origin'), null);
  assert.equal(calls.length, 0);
});

test('запит без Origin (не з браузера) отримує 403', async () => {
  const res = await worker.fetch(post(lead(), { origin: null }), env());
  assert.equal(res.status, 403);
  assert.equal(calls.length, 0);
});

test('попередній запит браузера (OPTIONS) дозволений лише для сайту', async () => {
  const ok = await worker.fetch(new Request('https://w.dev/', { method: 'OPTIONS', headers: { Origin: SITE } }), env());
  assert.equal(ok.status, 204);
  assert.equal(ok.headers.get('Access-Control-Allow-Origin'), SITE);
  assert.match(ok.headers.get('Access-Control-Allow-Headers'), /Content-Type/);

  const bad = await worker.fetch(
    new Request('https://w.dev/', { method: 'OPTIONS', headers: { Origin: 'https://evil.example' } }),
    env(),
  );
  assert.equal(bad.status, 403);
});

test('заповнене поле-пастка: відповідь «ок», але в Telegram нічого', async () => {
  const res = await worker.fetch(post(lead({ website: 'http://spam.example' })), env());
  assert.equal(res.status, 200);
  assert.equal(calls.length, 0);
});

test('без імені чи контакту — 400', async () => {
  for (const bad of [lead({ name: '  ' }), lead({ contact: '' }), lead({ contact: 'ab' })]) {
    const res = await worker.fetch(post(bad), env());
    assert.equal(res.status, 400);
  }
  assert.equal(calls.length, 0);
});

test('задовгі поля, не JSON, масив — 400', async () => {
  for (const bad of [lead({ process: 'а'.repeat(2001) }), '{oops', '[]', 'null']) {
    const res = await worker.fetch(post(bad), env());
    assert.equal(res.status, 400);
  }
  assert.equal(calls.length, 0);
});

test('завелике тіло — 413', async () => {
  const res = await worker.fetch(post(lead({ process: 'x'.repeat(20_000) })), env());
  assert.equal(res.status, 413);
  assert.equal(calls.length, 0);
});

test('обмеження частоти: 429 і нічого не надсилається', async () => {
  const keys = [];
  const RATE_LIMITER = { limit: async ({ key }) => (keys.push(key), { success: false }) };
  const res = await worker.fetch(post(lead(), { headers: { 'CF-Connecting-IP': '203.0.113.7' } }), env({ RATE_LIMITER }));
  assert.equal(res.status, 429);
  assert.equal(res.headers.get('Access-Control-Allow-Origin'), SITE);
  assert.deepEqual(keys, ['203.0.113.7']);
  assert.equal(calls.length, 0);
});

test('Telegram відповів помилкою — 502, токен не потрапляє в журнал', async () => {
  globalThis.fetch = async () =>
    new Response(JSON.stringify({ ok: false, description: 'Bad Request: chat not found' }), { status: 400 });
  const logged = [];
  const realError = console.error;
  console.error = (...args) => logged.push(args.join(' '));
  try {
    const res = await worker.fetch(post(lead()), env());
    assert.equal(res.status, 502);
  } finally {
    console.error = realError;
  }
  assert.match(logged.join('\n'), /chat not found/);
  assert.doesNotMatch(logged.join('\n'), /123:TEST/);
});

test('секрети не задані — 500', async () => {
  const res = await worker.fetch(post(lead()), env({ TELEGRAM_BOT_TOKEN: '' }));
  assert.equal(res.status, 500);
  assert.equal(calls.length, 0);
});

test('GET / показує, чи задані секрети, без самих значень', async () => {
  const res = await worker.fetch(new Request('https://w.dev/'), env());
  const body = await res.json();
  assert.deepEqual(body, { ok: true, configured: true });
  const empty = await (await worker.fetch(new Request('https://w.dev/'), env({ TELEGRAM_CHAT_ID: '' }))).json();
  assert.equal(empty.configured, false);
});

test('HTML у полях екранується, керівні символи прибрано', () => {
  const v = validate(lead({ name: '<b>Іван</b>\u0007', company: 'A & B', process: 'рядок 1\r\n\r\n\r\n\r\nрядок 2' }));
  const text = formatMessage(v);
  assert.match(text, /&lt;b&gt;Іван&lt;\/b&gt;/);
  assert.doesNotMatch(text, /\u0007/);
  assert.match(text, /A &amp; B/);
  assert.match(text, /рядок 1\n\nрядок 2/);
});

test('надто швидке заповнення — заявка приходить з позначкою', async () => {
  const res = await worker.fetch(post(lead({ elapsed: 1200 })), env());
  assert.equal(res.status, 200);
  assert.equal(calls.length, 1);
  assert.match(calls[0].body.text, /за 1 с\. Схоже на бота/);
});

test('необовʼязкові поля можна не заповнювати', async () => {
  const res = await worker.fetch(post({ name: 'Петро', contact: '+380 00 000 00 00', elapsed: 9000 }), env());
  assert.equal(res.status, 200);
  assert.doesNotMatch(calls[0].body.text, /Бізнес/);
  assert.doesNotMatch(calls[0].body.text, /найбільше часу/);
});
