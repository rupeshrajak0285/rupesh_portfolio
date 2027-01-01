// node --test notifier/
const test = require('node:test'), assert = require('node:assert'), fs = require('fs'), vm = require('vm'), path = require('path');
// mailVisits null keeps the setting in Code.gs.
function world(db, props = {}, waStatus = 200, mailVisits = true) {
  const w = { mail: [], wa: [], meta: [], props: { LAST_VISIT: '2026-01-01T00:00:00Z', LAST_MESSAGE: '2026-01-01T00:00:00Z', ...props }, triggers: [] };
  const P = { getProperty: k => w.props[k] ?? null, setProperty: (k, v) => (w.props[k] = v), setProperties: o => Object.assign(w.props, o) };
  const wrap = o => Object.fromEntries(Object.entries(o).map(([k, v]) => [k, /^(at|createdAt)$/.test(k) ? { timestampValue: v } : { stringValue: v }]));
  const ctx = {
    console, PropertiesService: { getScriptProperties: () => P }, LockService: { getScriptLock: () => ({ tryLock: () => true, releaseLock() {} }) },
    MailApp: { sendEmail: m => w.mail.push(m) },
    Utilities: { formatDate: d => d.toISOString() },
    ScriptApp: { getOAuthToken: () => 'T', getProjectTriggers: () => [...w.triggers], deleteTrigger: t => w.triggers.splice(w.triggers.indexOf(t), 1),
      newTrigger: h => ({ timeBased: () => ({ everyMinutes: () => ({ create: () => w.triggers.push({ getHandlerFunction: () => h }) }) }) }) },
    UrlFetchApp: { fetch(url, o) {
      if (url.includes('callmebot')) { if (waStatus === 200) w.wa.push(new URL(url).searchParams.get('text')); return { getResponseCode: () => waStatus }; }
      if (url.includes('graph.facebook')) { w.meta.push({ url, ...JSON.parse(o.payload) }); return { getResponseCode: () => waStatus, getContentText: () => 'x' }; }
      const q = JSON.parse(o.payload).structuredQuery, c = q.from[0].collectionId, f = q.where?.fieldFilter;
      const rows = (db[c] || []).filter(d => !f || d[f.field.fieldPath] > f.value.timestampValue);
      return { getContentText: () => JSON.stringify(rows.length ? rows.map((d, i) => ({ document: { name: `x/${c}/${d.id || i}`, fields: wrap(d) } })) : [{ readTime: 'x' }]) };
    } } };
  vm.createContext(ctx); vm.runInContext(fs.readFileSync(path.join(__dirname, 'Code.gs'), 'utf8'), ctx);
  if (mailVisits !== null) ctx.MAIL_VISITS = mailVisits;
  return Object.assign(w, { run: f => ctx[f]() });
}
const visit = (at, more = {}) => ({ at, event: 'portfolio', device: 'Mobile · Chrome', zone: 'Asia/Kolkata', ...more });
const msg = { createdAt: '2026-12-25T10:00:00Z', name: 'HR', email: 'hr@tcs.com', subject: 'Job\nx', message: 'Hello', company: 'TCS' };
const wa = { WHATSAPP_PHONE: '+910000000000', WHATSAPP_APIKEY: 'k' };

test('without WhatsApp, visits and messages go by e-mail, once', () => {
  const w = world({ visits: [visit('2026-12-25T10:00:00Z', { event: 'resume', link: 'tcs-abc234' })], links: [{ id: 'tcs-abc234', name: 'TCS' }], messages: [msg] });
  w.run('check'); w.run('check');
  assert.equal(w.mail.length, 2);
  assert.equal(w.mail[0].subject, 'Portfolio message: Job x'); assert.equal(w.mail[0].replyTo, 'hr@tcs.com');
  assert.match(w.mail[1].body, /TCS opened your resume/);
});
test('with WhatsApp, visits go there and private details do not', () => {
  const w = world({ visits: Array.from({ length: 20 }, (_, i) => visit(`2026-12-25T10:00:${10 + i}Z`)), messages: [msg] }, wa);
  w.run('check'); w.run('check');
  assert.equal(w.mail.length, 1); assert.equal(w.wa.length, 2);
  assert.doesNotMatch(w.wa.join(), /hr@tcs|Hello/); assert.match(w.wa[1], /\+ 5 more/);
});
test('official API gets a one-line template value', () => {
  const w = world({ visits: [visit('2026-12-25T10:00:00Z'), visit('2026-12-25T10:01:00Z', { event: 'resume' })] }, { WHATSAPP_PHONE: '+91 00000 00000', META_PHONE_ID: '123', META_TOKEN: 't' });
  w.run('check'); w.run('check');
  assert.equal(w.meta.length, 1); assert.equal(w.mail.length, 0);
  assert.equal(w.meta[0].to, '910000000000'); assert.match(w.meta[0].url, /\/123\/messages$/);
  const v = w.meta[0].template.components[0].parameters[0].text;
  assert.doesNotMatch(v, /[\n\t]| {4}|https?:/); assert.match(v, /visited your portfolio.* \| .*opened your resume/);
});
test('when WhatsApp fails, the visit arrives by e-mail with the reason, once', () => {
  const w = world({ visits: [visit('2026-12-25T10:00:00Z')], messages: [msg] }, wa, 500);
  w.run('check'); w.run('check');
  assert.equal(w.mail.length, 2); assert.match(w.mail[1].body, /visited your portfolio[^]*answered 500/);
});
test('nothing new sends nothing; setup twice keeps one trigger', () => {
  const w = world({}); w.run('check'); assert.equal(w.mail.length, 0);
  w.run('setup'); w.run('setup'); assert.equal(w.triggers.length, 1); w.run('stop'); assert.equal(w.triggers.length, 0);
});
test('a visitor who left a name arrives by e-mail with the LinkedIn link, once, and on WhatsApp when it is on', () => {
  const visits = [visit('2026-12-25T10:00:00Z'), visit('2026-12-25T10:01:00Z', { event: 'intro', name: 'Asha', linkedin: 'https://www.linkedin.com/in/asha' })];
  for (const props of [{}, wa]) {
    const w = world({ visits }, props); w.run('check'); w.run('check');
    assert.equal(w.mail.length, props === wa ? 1 : 2); assert.equal(w.mail[0].to, 'rupesh.flutterdev@gmail.com');
    assert.equal(w.mail[0].subject, 'Portfolio visitor: Asha'); assert.match(w.mail[0].body, /linkedin\.com\/in\/asha/);
    assert.equal(w.wa.length, props === wa ? 1 : 0);
    if (props === wa) assert.match(w.wa[0], /Asha left their name[^]*linkedin\.com\/in\/asha/);
  }
});
test('a link made for a person names them, with their profile', () => {
  const w = world({ visits: [visit('2026-12-25T10:00:00Z', { link: 'asha-abc234' })], links: [{ id: 'asha-abc234', name: 'Asha', linkedin: 'https://www.linkedin.com/in/asha' }] });
  w.run('check'); w.run('check');
  assert.equal(w.mail.length, 1); assert.match(w.mail[0].body, /Asha visited your portfolio[^]*linkedin\.com\/in\/asha/);
});
test('says where a visitor came from, when known', () => {
  const w = world({ visits: [visit('2026-12-25T10:00:00Z', { source: 'linkedin_com' }), visit('2026-12-25T10:01:00Z', { source: '(direct)' })] });
  w.run('check');
  assert.match(w.mail[0].body, /from linkedin\.com/); assert.doesNotMatch(w.mail[0].body, /direct/);
});
test('as configured, only form messages are mailed, and visits do not pile up', () => {
  const visits = [visit('2026-12-25T10:00:00Z'), visit('2026-12-25T10:01:00Z', { event: 'intro', name: 'Asha' })];
  const w = world({ visits, messages: [msg] }, {}, 200, null);
  w.run('check'); w.run('check');
  assert.deepEqual(w.mail.map(m => m.subject), ['Portfolio message: Job x']);
  assert.equal(w.props.LAST_VISIT, '2026-12-25T10:01:00Z');
});
test('a message sent while the alerts were off arrives after setup', () => {
  const w = world({ messages: [msg] }, {}, 200, null);
  w.run('setup'); w.run('check');
  assert.deepEqual(w.mail.map(m => m.subject), ['Portfolio alerts are on', 'Portfolio message: Job x']);
});
