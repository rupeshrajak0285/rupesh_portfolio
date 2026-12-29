/**
 * Portfolio alerts (Google Apps Script, free, runs in the owner's account).
 *
 * Every 5 minutes: reads new `visits` and `messages` from Firestore and alerts
 * the owner. Form messages always go by e-mail. Visits go to WhatsApp once it is
 * set up, and by e-mail until then. No key is ever in the public site.
 *
 * WhatsApp settings (Project Settings → Script properties):
 *   WHATSAPP_PHONE    +91…  the number that receives the alerts
 * and one of:
 *   META_PHONE_ID + META_TOKEN   official WhatsApp Cloud API, needs the approved
 *                                template below
 *   WHATSAPP_APIKEY              CallMeBot
 *
 * Start: run setup() once. Stop: run stop().
 */
var PROJECT = 'rupeshflutter-1d43a';
var ADMIN_URL = 'https://rupeshrajak0285.github.io/rupesh_portfolio/admin';
var MAX_LINES = 15;

// Utility template, language English (en), body:
//   New activity on your portfolio: {{1}}. Open your admin page for details.
var META_TEMPLATE = 'portfolio_alert';
var META_API = 'https://graph.facebook.com/v23.0/';

function setup() {
  stop();
  var now = new Date().toISOString();
  PropertiesService.getScriptProperties().setProperties({ LAST_VISIT: now, LAST_MESSAGE: now });
  ScriptApp.newTrigger('check').timeBased().everyMinutes(5).create();
  sendMail_('Portfolio alerts are on', 'You will be told about new visits and messages.\n' + ADMIN_URL);
}

function stop() {
  ScriptApp.getProjectTriggers().forEach(function (t) {
    if (t.getHandlerFunction() === 'check') ScriptApp.deleteTrigger(t);
  });
}

function check() {
  var lock = LockService.getScriptLock();
  if (!lock.tryLock(1000)) return;
  try {
    var props = PropertiesService.getScriptProperties();

    // Each position moves only after its alert was sent, so a failure retries.
    var messages = newDocs_('messages', 'createdAt', props.getProperty('LAST_MESSAGE'));
    messages.forEach(function (m) {
      sendMail_('Portfolio message: ' + oneLine_(m.subject), [
        'From: ' + m.name + ' <' + m.email + '>', 'Company: ' + (m.company || '-'), '', m.message
      ].join('\n'), m.email);
      props.setProperty('LAST_MESSAGE', m.createdAt);
    });
    if (messages.length && whatsAppOn_()) {
      // The visitor's details stay out of WhatsApp: the free gateway is a third party.
      try { sendWhatsApp_('✉️ ' + messages.length + ' new portfolio message(s). See your e-mail.'); } catch (e) { console.warn(e); }
    }

    var visits = newDocs_('visits', 'at', props.getProperty('LAST_VISIT'));
    if (visits.length) {
      var text = visitText_(visits, visits.some(function (v) { return v.link; }) ? companyNames_() : {});
      var note = '';
      if (whatsAppOn_()) {
        try { sendWhatsApp_(text); } catch (e) { note = '\n\nSent by e-mail because WhatsApp failed: ' + e.message; }
      }
      if (note || !whatsAppOn_()) sendMail_('Portfolio: ' + visits.length + ' new visit(s)', text + note);
      props.setProperty('LAST_VISIT', visits[visits.length - 1].at);
    }
  } finally {
    lock.releaseLock();
  }
}

function visitText_(visits, names) {
  var lines = visits.slice(0, MAX_LINES).map(function (v) {
    var who = v.link ? names[v.link] || v.link : 'Someone';
    var what = v.event === 'resume' ? 'opened your resume' : 'visited your portfolio';
    var when = Utilities.formatDate(new Date(v.at), 'Asia/Kolkata', 'd MMM, h:mm a');
    return '👀 ' + who + ' ' + what + '\n' + [when, v.device, v.zone].filter(String).join(' · ');
  });
  if (visits.length > MAX_LINES) lines.push('+ ' + (visits.length - MAX_LINES) + ' more');
  return lines.concat(ADMIN_URL).join('\n\n');
}

function companyNames_() {
  var names = {};
  query_({ from: [{ collectionId: 'links' }], limit: 500 }).forEach(function (d) { names[d.id] = d.name; });
  return names;
}

function newDocs_(collection, field, after) {
  return query_({
    from: [{ collectionId: collection }],
    where: { fieldFilter: { field: { fieldPath: field }, op: 'GREATER_THAN', value: { timestampValue: after } } },
    orderBy: [{ field: { fieldPath: field }, direction: 'ASCENDING' }],
    limit: 100
  });
}

function query_(query) {
  var res = UrlFetchApp.fetch(
    'https://firestore.googleapis.com/v1/projects/' + PROJECT + '/databases/(default)/documents:runQuery', {
      method: 'post',
      contentType: 'application/json',
      headers: { Authorization: 'Bearer ' + ScriptApp.getOAuthToken() },
      payload: JSON.stringify({ structuredQuery: query })
    });
  return JSON.parse(res.getContentText()).filter(function (r) { return r.document; }).map(function (r) {
    var out = { id: r.document.name.split('/').pop() }, f = r.document.fields || {};
    Object.keys(f).forEach(function (k) {
      var v = f[k];
      out[k] = v.stringValue !== undefined ? v.stringValue : v.timestampValue !== undefined ? v.timestampValue : v.booleanValue;
    });
    return out;
  });
}

function whatsAppOn_() {
  var p = PropertiesService.getScriptProperties();
  return Boolean(p.getProperty('WHATSAPP_PHONE') && (metaOn_() || p.getProperty('WHATSAPP_APIKEY')));
}

function metaOn_() {
  var p = PropertiesService.getScriptProperties();
  return Boolean(p.getProperty('META_PHONE_ID') && p.getProperty('META_TOKEN'));
}

function sendWhatsApp_(text) {
  if (metaOn_()) sendMeta_(text); else sendCallMeBot_(text);
}

/** Official API. A business may only start a chat with an approved template. */
function sendMeta_(text) {
  var p = PropertiesService.getScriptProperties();
  // Template values may not hold line breaks; the admin link is not needed in them.
  var line = text.replace(ADMIN_URL, '').trim().replace(/\n\n+/g, ' | ').replace(/\s+/g, ' ').slice(0, 900);
  var res = UrlFetchApp.fetch(META_API + p.getProperty('META_PHONE_ID') + '/messages', {
    method: 'post',
    contentType: 'application/json',
    headers: { Authorization: 'Bearer ' + p.getProperty('META_TOKEN') },
    muteHttpExceptions: true,
    payload: JSON.stringify({
      messaging_product: 'whatsapp',
      to: p.getProperty('WHATSAPP_PHONE').replace(/\D/g, ''),
      type: 'template',
      template: {
        name: META_TEMPLATE,
        language: { code: 'en' },
        components: [{ type: 'body', parameters: [{ type: 'text', text: line }] }]
      }
    })
  });
  if (res.getResponseCode() !== 200) {
    throw new Error('WhatsApp API answered ' + res.getResponseCode() + ': ' + res.getContentText().slice(0, 300));
  }
}

/** CallMeBot (free, personal use, sends only to the number that activated it). */
function sendCallMeBot_(text) {
  var p = PropertiesService.getScriptProperties();
  var res = UrlFetchApp.fetch('https://api.callmebot.com/whatsapp.php?phone=' + encodeURIComponent(p.getProperty('WHATSAPP_PHONE')) +
    '&apikey=' + encodeURIComponent(p.getProperty('WHATSAPP_APIKEY')) + '&text=' + encodeURIComponent(text), { muteHttpExceptions: true });
  // Never put the URL in the error: it holds the key.
  if (res.getResponseCode() !== 200) throw new Error('WhatsApp gateway answered ' + res.getResponseCode());
}

function sendMail_(subject, body, replyTo) {
  var mail = { to: Session.getEffectiveUser().getEmail(), subject: subject.slice(0, 200), body: body, name: 'Portfolio' };
  if (replyTo) mail.replyTo = replyTo;
  MailApp.sendEmail(mail);
}

function oneLine_(s) { return String(s || '').replace(/\s+/g, ' '); }

/** Run by hand to check the WhatsApp settings. */
function testWhatsApp() { sendWhatsApp_('✅ Portfolio alerts are connected.'); }
