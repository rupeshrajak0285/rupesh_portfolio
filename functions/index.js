// Cloud Functions (2nd gen) for the portfolio.
//
//  onLeadCreated      Firestore trigger  messages/{id}  → e-mail alert to ALERT_TO (Reply-To = sender)
//  weeklyVisitorReport  Monday 09:00 IST                → 7-day visitor report
//  dailyVisitorReport   every day 09:00 IST (only when DAILY_REPORT=true)
//
// Secrets / params (see docs/email_alerts_setup.md):
//   SMTP_PASS (Secret Manager)   Gmail app password or SMTP password
//   ALERT_TO, SMTP_HOST, SMTP_PORT, SMTP_USER, MAIL_FROM_NAME, DAILY_REPORT, SITE_URL (functions/.env)

import { initializeApp } from 'firebase-admin/app';
import { getFirestore, FieldValue } from 'firebase-admin/firestore';
import { onDocumentCreated } from 'firebase-functions/v2/firestore';
import { onSchedule } from 'firebase-functions/v2/scheduler';
import { defineSecret, defineString } from 'firebase-functions/params';
import { setGlobalOptions, logger } from 'firebase-functions/v2';
import nodemailer from 'nodemailer';

import { lastDays, renderLeadMail, renderReport, summarise } from './report.js';

initializeApp();
// asia-south1 (Mumbai): closest to the inbox, and Firestore triggers must run
// in the same region family as the database. Change if your DB is elsewhere.
setGlobalOptions({ region: 'asia-south1', maxInstances: 5, memory: '256MiB' });

const SMTP_PASS = defineSecret('SMTP_PASS');
const ALERT_TO = defineString('ALERT_TO', { description: 'Inbox that receives lead alerts and reports' });
const SMTP_HOST = defineString('SMTP_HOST', { default: 'smtp.gmail.com' });
const SMTP_PORT = defineString('SMTP_PORT', { default: '465' });
const SMTP_USER = defineString('SMTP_USER', { description: 'SMTP login, e.g. the Gmail address' });
const MAIL_FROM_NAME = defineString('MAIL_FROM_NAME', { default: 'Portfolio Bot' });
const DAILY_REPORT = defineString('DAILY_REPORT', { default: 'false' });
const SITE_URL = defineString('SITE_URL', { default: 'https://rupeshrajak0285.github.io/rupesh_portfolio/' });

function transporter() {
  const port = Number(SMTP_PORT.value()) || 465;
  return nodemailer.createTransport({
    host: SMTP_HOST.value(),
    port,
    secure: port === 465,
    auth: { user: SMTP_USER.value(), pass: SMTP_PASS.value() },
  });
}

function from() {
  return `"${MAIL_FROM_NAME.value().replace(/"/g, '')}" <${SMTP_USER.value()}>`;
}

const db = () => getFirestore();

// ---------------------------------------------------------------------------
// 1. Lead alert
// ---------------------------------------------------------------------------
export const onLeadCreated = onDocumentCreated(
  { document: 'messages/{id}', secrets: [SMTP_PASS], retry: false },
  async (event) => {
    const snap = event.data;
    if (!snap) return;
    const doc = snap.data();
    const id = event.params.id;

    if (doc.emailed === true) {
      logger.info('lead already e-mailed, skipping', { id });
      return;
    }

    const projectId = process.env.GCLOUD_PROJECT;
    const consoleUrl = projectId
      ? `https://console.firebase.google.com/project/${projectId}/firestore/data/~2Fmessages~2F${id}`
      : '';
    const { text, html } = renderLeadMail(doc, { id, consoleUrl });
    const replyTo = typeof doc.email === 'string' && /^[^@\s]+@[^@\s]+\.[^@\s]+$/.test(doc.email) ? doc.email : undefined;

    try {
      const info = await transporter().sendMail({
        from: from(),
        to: ALERT_TO.value(),
        replyTo,
        subject: `[Portfolio lead · ${doc.source || 'contact_form'}] ${doc.subject || '(no subject)'} — ${doc.name || 'unknown'}`,
        text,
        html,
        headers: { 'X-Portfolio-Source': String(doc.source || 'contact_form') },
      });
      await snap.ref.update({ emailed: true, emailedAt: FieldValue.serverTimestamp(), emailMessageId: info.messageId || null });
      logger.info('lead alert sent', { id, messageId: info.messageId });
    } catch (err) {
      // Keep the lead (it is safe in Firestore) and record the failure so you
      // can spot it in the console; retry is off to avoid duplicate mails.
      logger.error('lead alert failed', { id, error: String(err) });
      await snap.ref.update({ emailed: false, emailError: String(err).slice(0, 500) });
    }
  },
);

// ---------------------------------------------------------------------------
// 2. Visitor reports
// ---------------------------------------------------------------------------
async function loadDays(days) {
  const refs = days.map((d) => db().collection('stats').doc(d));
  const snaps = await db().getAll(...refs);
  const out = {};
  snaps.forEach((s, i) => { if (s.exists) out[days[i]] = s.data(); });
  return out;
}

async function sendReport({ days, prevDays, title }) {
  const [cur, prev] = await Promise.all([loadDays(days), loadDays(prevDays)]);
  const summary = summarise(days, cur);
  const previous = summarise(prevDays, prev);
  const period = days.length === 1 ? days[0] : `${days[0]} → ${days[days.length - 1]}`;
  const { text, html } = renderReport({ title, period, summary, previous, siteUrl: SITE_URL.value() });
  const t = summary.totals;
  const info = await transporter().sendMail({
    from: from(),
    to: ALERT_TO.value(),
    subject: `${title}: ${t.views} views · ${t.uniques} uniques · ${t.contactSubmissions} leads (${period})`,
    text,
    html,
  });
  logger.info('report sent', { title, period, totals: t, messageId: info.messageId });
}

export const weeklyVisitorReport = onSchedule(
  { schedule: 'every monday 09:00', timeZone: 'Asia/Kolkata', secrets: [SMTP_PASS] },
  async () => {
    const days = lastDays(7);
    const prevDays = lastDays(14).slice(0, 7);
    await sendReport({ days, prevDays, title: 'Weekly portfolio report' });
  },
);

export const dailyVisitorReport = onSchedule(
  { schedule: 'every day 09:00', timeZone: 'Asia/Kolkata', secrets: [SMTP_PASS] },
  async () => {
    if (DAILY_REPORT.value() !== 'true') {
      logger.info('daily report disabled (DAILY_REPORT != true)');
      return;
    }
    const days = lastDays(1);
    const prevDays = lastDays(2).slice(0, 1);
    await sendReport({ days, prevDays, title: 'Daily portfolio report' });
  },
);
