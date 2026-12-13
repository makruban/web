/**
 * Перевірка й оформлення заявки для Telegram.
 * Окремий файл, бо з index.js можна експортувати лише обробник запитів.
 */

/** Найбільша довжина полів, символів. Ті самі значення стоять у maxlength на сайті. */
export const LIMITS = { name: 100, contact: 100, company: 150, process: 2000 };

/** Людина навряд чи заповнить форму швидше. */
export const MIN_FILL_MS = 3000;

// Керівні символи, крім табуляції й переносу рядка.
const CONTROL_CHARS = /[\u0000-\u0008\u000B\u000C\u000E-\u001F\u007F]/g;

/** Значення поля в один рядок. */
export function oneLine(value) {
  return typeof value === 'string' ? value.replace(CONTROL_CHARS, '').replace(/\s+/g, ' ').trim() : '';
}

/** Значення багаторядкового поля: зайві порожні рядки прибрано. */
function multiLine(value) {
  return typeof value === 'string'
    ? value
        .replace(CONTROL_CHARS, '')
        .replace(/\r\n?/g, '\n')
        .replace(/\n{3,}/g, '\n\n')
        .trim()
    : '';
}

/**
 * Перевіряє заявку. Повертає очищені поля або null, якщо заявка неправильна.
 * @param {Record<string, unknown>} data
 */
export function validate(data) {
  const lead = {
    name: oneLine(data.name),
    contact: oneLine(data.contact),
    company: oneLine(data.company),
    process: multiLine(data.process),
  };
  if (!lead.name || lead.contact.length < 3) return null;
  for (const [key, max] of Object.entries(LIMITS)) {
    if (lead[key].length > max) return null;
  }
  const elapsed = Number(data.elapsed);
  return { ...lead, elapsed: Number.isFinite(elapsed) && elapsed >= 0 ? elapsed : 0 };
}

/** @param {string} s */
function escapeHtml(s) {
  return s.replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;');
}

/**
 * Текст повідомлення в Telegram (HTML-розмітка Telegram).
 * @param {{name: string, contact: string, company: string, process: string, elapsed: number}} lead
 */
export function formatMessage(lead) {
  const lines = [
    '<b>Нова заявка з byruban.com</b>',
    '',
    `<b>Імʼя:</b> ${escapeHtml(lead.name)}`,
    `<b>Контакт:</b> ${escapeHtml(lead.contact)}`,
  ];
  if (lead.company) lines.push(`<b>Бізнес:</b> ${escapeHtml(lead.company)}`);
  if (lead.process) lines.push('', '<b>Що забирає найбільше часу:</b>', escapeHtml(lead.process));
  if (lead.elapsed < MIN_FILL_MS) {
    const seconds = Math.round(lead.elapsed / 1000);
    lines.push('', `⚠️ Форму заповнили за ${seconds} с. Схоже на бота.`);
  }
  return lines.join('\n');
}
