// Pure helpers for the visitor report: no Firebase imports so they can be unit
// tested with `node --test` and reused by both the scheduled jobs.

const IST_OFFSET_MS = (5 * 60 + 30) * 60 * 1000;

/** `YYYY-MM-DD` for a Date in Indian Standard Time. */
export function dayIdIST(date = new Date()) {
  return new Date(date.getTime() + IST_OFFSET_MS).toISOString().slice(0, 10);
}

/** The `count` day ids ending yesterday (IST), oldest first. */
export function lastDays(count, now = new Date()) {
  const todayIST = new Date(now.getTime() + IST_OFFSET_MS);
  const out = [];
  for (let i = count; i >= 1; i--) {
    const d = new Date(todayIST);
    d.setUTCDate(d.getUTCDate() - i);
    out.push(d.toISOString().slice(0, 10));
  }
  return out;
}

const n = (v) => (typeof v === 'number' && Number.isFinite(v) ? v : 0);

/** Sum per-day stat docs (`{ day, views, uniques, referrers, sections, … }`). */
export function summarise(days, docsByDay) {
  const totals = { views: 0, uniques: 0, resumeClicks: 0, contactSubmissions: 0 };
  const referrers = new Map();
  const sections = new Map();
  const trend = [];
  for (const day of days) {
    const d = docsByDay[day] || {};
    totals.views += n(d.views);
    totals.uniques += n(d.uniques);
    totals.resumeClicks += n(d.resumeClicks);
    totals.contactSubmissions += n(d.contactSubmissions);
    for (const [k, v] of Object.entries(d.referrers || {})) referrers.set(k, (referrers.get(k) || 0) + n(v));
    for (const [k, v] of Object.entries(d.sections || {})) sections.set(k, (sections.get(k) || 0) + n(v));
    trend.push({ day, views: n(d.views), uniques: n(d.uniques) });
  }
  const top = (m, limit) => [...m.entries()].sort((a, b) => b[1] - a[1]).slice(0, limit);
  return { totals, topReferrers: top(referrers, 8), topSections: top(sections, 8), trend };
}

/** Percent change of `cur` vs `prev`, as a signed string; null when prev is 0. */
export function delta(cur, prev) {
  if (!prev) return null;
  const pct = Math.round(((cur - prev) / prev) * 100);
  return `${pct >= 0 ? '+' : ''}${pct}%`;
}

const esc = (s) => String(s ?? '').replace(/[&<>"']/g, (c) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c]));

const WEEKDAY = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];
const weekday = (dayId) => WEEKDAY[new Date(`${dayId}T00:00:00Z`).getUTCDay()];

/** Text + HTML bodies for the report mail. `previous` is the same summary for the period before. */
export function renderReport({ title, period, summary, previous, siteUrl }) {
  const t = summary.totals;
  const p = previous?.totals;
  const line = (label, cur, prev) => `${label}: ${cur}${prev != null && delta(cur, prev) ? ` (${delta(cur, prev)} vs previous)` : ''}`;

  const text = [
    `${title} — ${period}`,
    siteUrl,
    '',
    line('Page views', t.views, p?.views),
    line('Unique visitors', t.uniques, p?.uniques),
    line('Resume clicks', t.resumeClicks, p?.resumeClicks),
    line('Contact submissions', t.contactSubmissions, p?.contactSubmissions),
    '',
    'Top referrers:',
    ...(summary.topReferrers.length ? summary.topReferrers.map(([k, v]) => `  ${k}: ${v}`) : ['  (none)']),
    '',
    'Most viewed sections:',
    ...(summary.topSections.length ? summary.topSections.map(([k, v]) => `  ${k}: ${v}`) : ['  (none)']),
    '',
    'Daily trend (views / uniques):',
    ...summary.trend.map((d) => `  ${d.day} ${weekday(d.day)}  ${d.views} / ${d.uniques}`),
  ].join('\n');

  const max = Math.max(1, ...summary.trend.map((d) => d.views));
  const bar = (v) => `<div style="background:#6C63FF;height:10px;border-radius:5px;width:${Math.round((v / max) * 100)}%;min-width:2px"></div>`;
  const stat = (label, cur, prev) => `
    <td style="padding:14px 16px;background:#12141d;border-radius:12px;vertical-align:top">
      <div style="font-size:12px;color:#8a8fa3;text-transform:uppercase;letter-spacing:1px">${esc(label)}</div>
      <div style="font-size:28px;font-weight:700;color:#fff;margin-top:4px">${cur}</div>
      ${prev != null && delta(cur, prev) ? `<div style="font-size:12px;color:${cur >= prev ? '#3ddc97' : '#ff7b7b'}">${esc(delta(cur, prev))} vs previous</div>` : ''}
    </td>`;
  const list = (rows) => rows.length
    ? `<table style="border-collapse:collapse;width:100%">${rows.map(([k, v]) => `<tr><td style="padding:4px 0;color:#d6d8e0">${esc(k)}</td><td style="padding:4px 0;text-align:right;color:#fff;font-weight:600">${v}</td></tr>`).join('')}</table>`
    : '<div style="color:#8a8fa3">none</div>';

  const html = `<!doctype html><html><body style="margin:0;background:#07080D;font-family:-apple-system,Segoe UI,Roboto,sans-serif;color:#e6e7ee">
  <div style="max-width:620px;margin:0 auto;padding:28px 20px">
    <div style="font-size:12px;letter-spacing:2px;text-transform:uppercase;color:#6C63FF">Portfolio report</div>
    <h1 style="margin:6px 0 2px;font-size:22px;color:#fff">${esc(title)}</h1>
    <div style="color:#8a8fa3;font-size:14px">${esc(period)} · <a href="${esc(siteUrl)}" style="color:#00D4FF">${esc(siteUrl)}</a></div>
    <table style="border-collapse:separate;border-spacing:8px 0;margin:22px -8px 10px;width:calc(100% + 16px)"><tr>
      ${stat('Views', t.views, p?.views)}${stat('Uniques', t.uniques, p?.uniques)}
    </tr><tr>
      ${stat('Resume clicks', t.resumeClicks, p?.resumeClicks)}${stat('Contact leads', t.contactSubmissions, p?.contactSubmissions)}
    </tr></table>
    <h3 style="margin:22px 0 8px;font-size:15px;color:#fff">Daily trend</h3>
    <table style="border-collapse:collapse;width:100%">${summary.trend.map((d) => `
      <tr><td style="padding:3px 8px 3px 0;color:#8a8fa3;font-size:13px;white-space:nowrap">${esc(d.day)} <span style="color:#555a6e">${weekday(d.day)}</span></td>
          <td style="width:100%;padding:3px 0">${bar(d.views)}</td>
          <td style="padding:3px 0 3px 10px;text-align:right;font-size:13px;color:#fff;white-space:nowrap">${d.views} <span style="color:#8a8fa3">/ ${d.uniques}</span></td></tr>`).join('')}
    </table>
    <table style="width:100%;border-collapse:separate;border-spacing:0 0;margin-top:20px"><tr>
      <td style="vertical-align:top;width:50%;padding-right:10px"><h3 style="margin:0 0 8px;font-size:15px;color:#fff">Top referrers</h3>${list(summary.topReferrers)}</td>
      <td style="vertical-align:top;width:50%;padding-left:10px"><h3 style="margin:0 0 8px;font-size:15px;color:#fff">Sections viewed</h3>${list(summary.topSections)}</td>
    </tr></table>
    <p style="margin-top:28px;font-size:12px;color:#555a6e">Counted first-party in Firestore (<code>stats/&lt;day&gt;</code>, IST days). Uniques = one per browser per day via localStorage.</p>
  </div></body></html>`;
  return { text, html };
}

/** Text + HTML for a contact-form alert. `doc` is the Firestore message data. */
export function renderLeadMail(doc, { id, consoleUrl }) {
  const when = doc.createdAt?.toDate ? doc.createdAt.toDate() : (doc.clientTime ? new Date(doc.clientTime) : new Date());
  const ist = new Date(when.getTime() + IST_OFFSET_MS).toISOString().replace('T', ' ').slice(0, 16) + ' IST';
  const rows = [
    ['From', `${doc.name || '—'} <${doc.email || '—'}>`],
    ['Company / project', doc.company || '—'],
    ['Form', doc.source || 'contact_form'],
    ['Time', ist],
    ['Page', doc.pageUrl || '—'],
    ['Referrer', doc.referrer || '—'],
    ['Browser', doc.userAgent || '—'],
    ['Firestore id', id],
  ];
  const text = [
    `New portfolio lead: ${doc.subject || '(no subject)'}`,
    '',
    ...rows.map(([k, v]) => `${k}: ${v}`),
    '',
    'Message:',
    doc.message || '',
    '',
    `Reply to this e-mail to answer ${doc.name || 'them'} directly.`,
    consoleUrl ? `Console: ${consoleUrl}` : '',
  ].join('\n');
  const html = `<!doctype html><html><body style="margin:0;background:#07080D;font-family:-apple-system,Segoe UI,Roboto,sans-serif;color:#e6e7ee">
  <div style="max-width:620px;margin:0 auto;padding:28px 20px">
    <div style="font-size:12px;letter-spacing:2px;text-transform:uppercase;color:#6C63FF">New lead · ${esc(doc.source || 'contact_form')}</div>
    <h1 style="margin:6px 0 16px;font-size:22px;color:#fff">${esc(doc.subject || '(no subject)')}</h1>
    <div style="background:#12141d;border-radius:12px;padding:18px 20px;white-space:pre-wrap;line-height:1.55;color:#e6e7ee">${esc(doc.message || '')}</div>
    <table style="border-collapse:collapse;margin-top:18px;width:100%;font-size:13px">
      ${rows.map(([k, v]) => `<tr><td style="padding:5px 12px 5px 0;color:#8a8fa3;white-space:nowrap;vertical-align:top">${esc(k)}</td><td style="padding:5px 0;color:#fff;word-break:break-all">${esc(v)}</td></tr>`).join('')}
    </table>
    <p style="margin-top:22px"><a href="mailto:${esc(doc.email || '')}?subject=${encodeURIComponent('Re: ' + (doc.subject || 'your enquiry'))}" style="background:linear-gradient(135deg,#6C63FF,#00D4FF);color:#fff;text-decoration:none;padding:12px 22px;border-radius:12px;font-weight:600;display:inline-block">Reply to ${esc(doc.name || 'sender')}</a>
    ${consoleUrl ? ` &nbsp; <a href="${esc(consoleUrl)}" style="color:#00D4FF">open in Firestore</a>` : ''}</p>
  </div></body></html>`;
  return { text, html };
}
