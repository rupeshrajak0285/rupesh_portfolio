import { test } from 'node:test';
import assert from 'node:assert/strict';
import { dayIdIST, delta, lastDays, renderLeadMail, renderReport, summarise } from './report.js';

test('dayIdIST rolls the day over at 18:30 UTC', () => {
  assert.equal(dayIdIST(new Date('2026-12-12T18:29:00Z')), '2026-12-12');
  assert.equal(dayIdIST(new Date('2026-12-12T18:30:00Z')), '2026-12-13');
});

test('lastDays ends yesterday (IST), oldest first', () => {
  const days = lastDays(7, new Date('2026-12-14T03:30:00Z')); // Monday 09:00 IST
  assert.deepEqual(days, ['2026-12-07', '2026-12-08', '2026-12-09', '2026-12-10', '2026-12-11', '2026-12-12', '2026-12-13']);
});

test('summarise totals, ranks referrers and fills missing days with zeros', () => {
  const days = ['2026-12-01', '2026-12-02'];
  const s = summarise(days, {
    '2026-12-01': { views: 10, uniques: 4, referrers: { linkedin_com: 3, '(direct)': 7 }, sections: { about: 5 } },
  });
  assert.deepEqual(s.totals, { views: 10, uniques: 4, resumeClicks: 0, contactSubmissions: 0 });
  assert.deepEqual(s.topReferrers[0], ['(direct)', 7]);
  assert.deepEqual(s.trend[1], { day: '2026-12-02', views: 0, uniques: 0 });
});

test('delta formats sign and handles zero baseline', () => {
  assert.equal(delta(12, 10), '+20%');
  assert.equal(delta(5, 10), '-50%');
  assert.equal(delta(5, 0), null);
});

test('renderReport and renderLeadMail escape HTML', () => {
  const days = ['2026-12-01'];
  const summary = summarise(days, { '2026-12-01': { views: 1, uniques: 1, referrers: { '<b>x</b>': 1 } } });
  const r = renderReport({ title: 'T', period: 'p', summary, previous: summarise(days, {}), siteUrl: 'https://x' });
  assert.ok(r.html.includes('&lt;b&gt;x&lt;/b&gt;'));
  assert.ok(!r.html.includes('<b>x</b>'));
  const m = renderLeadMail({ name: 'A <script>', email: 'a@b.co', subject: 's', message: 'hi', source: 'hire_cta' }, { id: '1', consoleUrl: '' });
  assert.ok(m.html.includes('&lt;script&gt;'));
  assert.ok(m.text.includes('Form: hire_cta'));
});
