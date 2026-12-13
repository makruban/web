/**
 * byruban-form — посередник між формою запису на byruban.com і Telegram.
 *
 * Сайт статичний (GitHub Pages), тому токен бота не можна класти в код сторінки:
 * його побачить будь-хто. Форма надсилає заявку сюди, а посередник з токеном
 * у секретах Cloudflare пересилає її в Telegram.
 *
 * Секрети (wrangler secret put …):
 *   TELEGRAM_BOT_TOKEN — токен бота від @BotFather;
 *   TELEGRAM_CHAT_ID   — куди надсилати (ваш chat_id).
 * Змінні (wrangler.jsonc → vars):
 *   ALLOWED_ORIGINS    — сайти, з яких приймаються заявки, через кому.
 * Привʼязка (wrangler.jsonc → ratelimits):
 *   RATE_LIMITER       — не більше 5 заявок за хвилину з однієї IP-адреси.
 *
 * Захист від спаму:
 *   - заявки приймаються лише зі сторінок з ALLOWED_ORIGINS (CORS + перевірка Origin);
 *   - приховане поле-пастка `website`: людина його не бачить, бот заповнює — така заявка тихо відкидається;
 *   - обмеження частоти з однієї IP-адреси;
 *   - обмеження розміру й довжини полів;
 *   - якщо форму заповнили швидше ніж за 3 секунди, заявка все одно приходить, але з позначкою
 *     «схоже на бота» (щоб не загубити справжню заявку, заповнену автозаповненням).
 */

import { formatMessage, oneLine, validate } from './lead.js';

// Увага: з цього файлу експортується лише обробник (export default).
// Cloudflare вважає кожен іменований експорт окремою точкою входу, тому допоміжні функції — у lead.js.

/** Найбільший розмір тіла запиту, байт. */
const MAX_BODY_BYTES = 10_000;

const TELEGRAM_API = 'https://api.telegram.org';

export default {
  /**
   * @param {Request} request
   * @param {Record<string, any>} env
   */
  async fetch(request, env) {
    const url = new URL(request.url);
    const origin = request.headers.get('Origin');
    const cors = origin && allowedOrigins(env).includes(origin) ? corsHeaders(origin) : null;

    // Перевірка, що посередник працює і секрети задані (без самих значень).
    if (request.method === 'GET' && url.pathname === '/') {
      return json({ ok: true, configured: Boolean(env.TELEGRAM_BOT_TOKEN && env.TELEGRAM_CHAT_ID) });
    }

    if (request.method === 'OPTIONS') {
      return cors ? new Response(null, { status: 204, headers: cors }) : new Response(null, { status: 403 });
    }

    if (request.method !== 'POST' || url.pathname !== '/') {
      return json({ ok: false, error: 'not_found' }, 404, cors);
    }

    if (!cors) return json({ ok: false, error: 'origin' }, 403);

    if (env.RATE_LIMITER) {
      const ip = request.headers.get('CF-Connecting-IP') || 'unknown';
      const { success } = await env.RATE_LIMITER.limit({ key: ip });
      if (!success) return json({ ok: false, error: 'rate' }, 429, cors);
    }

    const raw = await readBody(request);
    if (raw === null) return json({ ok: false, error: 'size' }, 413, cors);

    let data;
    try {
      data = JSON.parse(raw);
    } catch {
      return json({ ok: false, error: 'invalid' }, 400, cors);
    }
    if (!data || typeof data !== 'object' || Array.isArray(data)) {
      return json({ ok: false, error: 'invalid' }, 400, cors);
    }

    // Поле-пастка заповнене — це бот. Відповідаємо «ок», щоб він не пробував інакше.
    if (oneLine(data.website)) return json({ ok: true }, 200, cors);

    const lead = validate(data);
    if (!lead) return json({ ok: false, error: 'invalid' }, 400, cors);

    if (!env.TELEGRAM_BOT_TOKEN || !env.TELEGRAM_CHAT_ID) {
      console.error('Не задані секрети TELEGRAM_BOT_TOKEN або TELEGRAM_CHAT_ID.');
      return json({ ok: false, error: 'config' }, 500, cors);
    }

    const sent = await sendToTelegram(env, formatMessage(lead));
    if (!sent) return json({ ok: false, error: 'telegram' }, 502, cors);

    return json({ ok: true }, 200, cors);
  },
};

/** @param {Record<string, any>} env */
function allowedOrigins(env) {
  return String(env.ALLOWED_ORIGINS || '')
    .split(',')
    .map((s) => s.trim().replace(/\/+$/, ''))
    .filter(Boolean);
}

/** @param {string} origin */
function corsHeaders(origin) {
  return {
    'Access-Control-Allow-Origin': origin,
    'Access-Control-Allow-Methods': 'POST, OPTIONS',
    'Access-Control-Allow-Headers': 'Content-Type',
    'Access-Control-Max-Age': '86400',
    Vary: 'Origin',
  };
}

/**
 * @param {unknown} body
 * @param {number} [status]
 * @param {Record<string, string> | null} [cors]
 */
function json(body, status = 200, cors = null) {
  return new Response(JSON.stringify(body), {
    status,
    headers: { 'Content-Type': 'application/json; charset=utf-8', 'Cache-Control': 'no-store', ...(cors || {}) },
  });
}

/**
 * Читає тіло запиту, якщо воно не більше MAX_BODY_BYTES. Інакше — null.
 * @param {Request} request
 */
async function readBody(request) {
  const declared = Number(request.headers.get('Content-Length'));
  if (Number.isFinite(declared) && declared > MAX_BODY_BYTES) return null;
  const text = await request.text();
  if (new TextEncoder().encode(text).length > MAX_BODY_BYTES) return null;
  return text;
}

/**
 * @param {Record<string, any>} env
 * @param {string} text
 * @returns {Promise<boolean>}
 */
async function sendToTelegram(env, text) {
  try {
    const res = await fetch(`${TELEGRAM_API}/bot${env.TELEGRAM_BOT_TOKEN}/sendMessage`, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({
        chat_id: env.TELEGRAM_CHAT_ID,
        text,
        parse_mode: 'HTML',
        link_preview_options: { is_disabled: true },
      }),
      signal: AbortSignal.timeout(10_000),
    });
    if (res.ok) return true;
    // У журнал — лише код і опис помилки від Telegram, без токена.
    const body = await res.json().catch(() => ({}));
    console.error(`Telegram відповів ${res.status}: ${body.description || 'без опису'}`);
    return false;
  } catch (err) {
    console.error(`Не вдалося звʼязатися з Telegram: ${err && err.name ? err.name : err}`);
    return false;
  }
}
