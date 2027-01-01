# Email alerts + visitor stats — setup guide

Portfolio: https://rupeshrajak0285.github.io/
Inbox: `rupesh.rajak.official9211@gmail.com` (change in `PortfolioData.email` / EmailJS template)

What the code does today (option **B**, no backend, no Blaze plan):

| Piece | Where | Needs |
|---|---|---|
| Contact / hire-me form → e-mail alert | `lib/services/emailjs_service.dart`, `contact_service.dart` | EmailJS account (free: 200 mails/month) |
| Backup copy of every lead | Firestore `messages/{id}` via `firebase_service.dart` | Firebase project + Firestore |
| Visitor counter (views, uniques, referrers, sections, resume clicks, leads) | `lib/services/visitor_stats.dart` → Firestore `stats/{yyyy-mm-dd}` | Firebase project + Firestore |
| Private dashboard | `/admin` → `lib/presentation/pages/admin_page.dart` | Google sign-in enabled (§1) |
| Weekly / daily report **by e-mail** | `functions/` (written, not deployed) | Blaze plan — see §6 |

Nothing secret is committed. EmailJS ids are passed with `--dart-define` at build time; `deploy_pages.sh` reads them from a git-ignored `.env.local`.

---

## 1. Firebase project

Project **`rupeshflutter-1d43a`** (owner: the portfolio owner's personal Google account, free Spark plan). Firestore is in `asia-south1`; the web app is registered and its config is in `lib/services/firebase_options.dart` (`projectId` and `apiKey` are repeated in `web/cv/index.html`; a test checks they match).

* After changing `firestore.rules`: `firebase deploy --only firestore`
* `/admin` needs **Authentication → Sign-in method → Google → Enable** and `rupeshrajak0285.github.io` under **Authentication → Settings → Authorized domains**.
* The account allowed to read data is set in `isOwner()` in `firestore.rules`.

## 2. EmailJS (one time, ~10 min)

1. https://dashboard.emailjs.com/sign-up → create account (free plan = 200 e-mails/month, enough for a portfolio).
2. **Email Services → Add new service → Gmail** → *Connect account* with `rupesh.rajak.official9211@gmail.com` → note the **Service ID** (`service_xxxxxxx`).
3. **Email Templates → Create new template**, then fill:

   * **To Email**: `rupesh.rajak.official9211@gmail.com`
   * **From Name**: `Portfolio · {{from_name}}`
   * **Reply To**: `{{from_email}}`  ← this is what makes "Reply" in Gmail go to the visitor
   * **Subject**: `[Portfolio lead · {{source}}] {{subject}} — {{from_name}}`
   * **Content** (switch the editor to *Code* and paste):

   ```html
   <div style="font-family:-apple-system,Segoe UI,Roboto,sans-serif;max-width:620px;margin:auto;color:#222">
     <p style="color:#6C63FF;letter-spacing:2px;font-size:12px;text-transform:uppercase">New lead · {{source}}</p>
     <h2 style="margin:4px 0 16px">{{subject}}</h2>
     <div style="background:#f4f5fa;border-radius:12px;padding:16px 18px;white-space:pre-wrap;line-height:1.55">{{message}}</div>
     <table style="margin-top:18px;font-size:13px;border-collapse:collapse">
       <tr><td style="color:#777;padding:4px 14px 4px 0">From</td><td><b>{{from_name}}</b> &lt;{{from_email}}&gt;</td></tr>
       <tr><td style="color:#777;padding:4px 14px 4px 0">Company / project</td><td>{{company}}</td></tr>
       <tr><td style="color:#777;padding:4px 14px 4px 0">Form</td><td>{{source}}</td></tr>
       <tr><td style="color:#777;padding:4px 14px 4px 0">Time</td><td>{{timestamp}}</td></tr>
       <tr><td style="color:#777;padding:4px 14px 4px 0">Page</td><td>{{page_url}}</td></tr>
       <tr><td style="color:#777;padding:4px 14px 4px 0">Referrer</td><td>{{referrer}}</td></tr>
       <tr><td style="color:#777;padding:4px 14px 4px 0">Browser</td><td style="word-break:break-all">{{user_agent}}</td></tr>
     </table>
     <p style="margin-top:22px"><a href="mailto:{{from_email}}?subject=Re:%20{{subject}}" style="background:#6C63FF;color:#fff;text-decoration:none;padding:11px 20px;border-radius:10px;display:inline-block">Reply to {{from_name}}</a></p>
   </div>
   ```

   Variables the app sends (must match exactly): `from_name`, `from_email`, `company`, `subject`, `message`, `source`, `timestamp`, `page_url`, `referrer`, `user_agent`.
   `source` is `contact_form` (visitor scrolled to the form) or `hire_cta` (came via the Hire-me "Start a project" button).
4. **Save** → note the **Template ID** (`template_xxxxxxx`).
5. **Account → General** → copy the **Public Key**.
6. **Account → Security**: tick **"Allow EmailJS API for non-browser applications" = OFF** (default) and add the site to **Allowed origins / Domain whitelist**: `rupeshrajak0285.github.io` (+ `localhost` while testing). This is what keeps the public key safe to ship.
7. Test from the dashboard: template → **Test it** → fill the variables → *Send test email*.

## 3. Build-time config

Create `.env.local` in the repo root (git-ignored):

```bash
EMAILJS_SERVICE_ID=service_xxxxxxx
EMAILJS_TEMPLATE_ID=template_xxxxxxx
EMAILJS_PUBLIC_KEY=XXXXXXXXXXXXXXXXX
```

Then deploy as before:

```bash
./deploy_pages.sh
```

The script turns each variable into `--dart-define=…`, and copies `index.html` to `404.html` so `/rupesh_portfolio/admin` deep-links work on GitHub Pages. For a local run:

```bash
flutter run -d chrome --dart-define-from-file=.env.local   # or the individual --dart-define flags
```

Without the EmailJS variables the form still stores leads in Firestore (if configured) and otherwise opens the visitor's mail client.

## 4. Form behaviour (what to expect)

* Submit → EmailJS mail (Reply-To = visitor) **and** Firestore `messages` doc with `emailed: true/false`, `source`, `pageUrl`, `referrer`, `userAgent`, `clientTime`, `createdAt`, `company`.
* Toasts: green "Thanks! Your message has been sent." · amber "Could not send right now" with **Retry** / **Email** · "wait a minute" when throttled.
* Anti-spam: hidden honeypot field (`Website`) — filled → silently dropped; client throttle 1/min and 5/hour per browser; Firestore rules enforce field whitelist, sizes, e-mail format.
* Where to read leads: Firebase console → Firestore → `messages` (the site itself can never read them). Filter `emailed == false` to find any whose mail failed.

## 5. Visitor stats

* `stats/<yyyy-mm-dd>` (IST days): `views`, `uniques` (localStorage flag per day, no cookies/fingerprinting), `referrers{host:n}`, `sections{name:n}` (once per session per section), `resumeClicks`, `contactSubmissions`.
* Dashboard: **https://rupeshrajak0285.github.io/admin** → Google sign-in → 7/30-day tiles with delta vs previous period, daily bar chart, top referrers, sections viewed.
* Analytics (GA4) events are still logged: `portfolio_open`, `resume_click`, `hire_cta`, `contact_submitted`, `contact_email_failed`, `project_open`, `video_open` — see Firebase console → Analytics → Events (24 h delay).

## 5b. Links for companies and people (who opened it)

* On `/admin` → *Company links*: type a company or person, and optionally their LinkedIn link → **Copy resume link** (`…/cv/?c=tcs-4f9k2q`, counts and opens the PDF) or **Copy portfolio link** (`…/?c=tcs-4f9k2q`).
* Counts are in Firestore `links/<code>`: `resumeOpens`, `portfolioViews`, `days{date:n}`. Only the owner can create, list or remove links.
* *Recent visits* (`visits/<id>`) lists each portfolio or resume open live: time, device, browser time zone, referrer and the company link used. No IP is stored. A name is known only for a visitor who used their own link, or who typed it in the *Who is visiting?* card (`event: intro`); nothing else can reveal a LinkedIn visitor. A forwarded link counts for the same company, and some mail scanners may add a false open.
* A browser where `/admin` was opened by the owner is not counted.

## 5c. Alerts for new visits and messages (Apps Script, free)

`notifier/Code.gs` runs in the owner's Google account every 5 minutes and reads Firestore directly, so no key is in the public site.

1. https://script.google.com (owner's account) → New project → paste `Code.gs`; Project Settings → *Show appsscript.json* → paste `appsscript.json`.
2. Run `setup` once and allow access. Form messages now arrive by e-mail at `ALERT_TO` in `Code.gs`; visits too when `MAIL_VISITS` is `true` (now `false`). `stop` turns it off.
3. WhatsApp, official Cloud API (test number, no payment card):
   1. https://developers.facebook.com/apps → **Create App** → *Connect with customers through WhatsApp*.
   2. **API Setup**: add the receiving number under **To**, verify the code sent to it, send the sample message. Copy the **Phone number ID**.
   3. WhatsApp Manager → **Message templates** → create `portfolio_alert`, category *Utility*, language *English*, body `New activity on your portfolio: {{1}}. Open your admin page for details.` Wait for approval.
   4. Business Settings → **System users** → add one, assign the app and the WhatsApp account, **Generate token** with `whatsapp_business_messaging`. A 60-day token must be renewed; until then alerts fall back to e-mail.
   5. Apps Script → Project Settings → *Script properties*: `WHATSAPP_PHONE` (`+91…`), `META_PHONE_ID`, `META_TOKEN`. Run `testWhatsApp`.

   Alternative when it has free slots: [CallMeBot](https://www.callmebot.com/blog/free-api-whatsapp-messages/), with `WHATSAPP_PHONE` and `WHATSAPP_APIKEY`.

   Visits then go to WhatsApp. Form messages still come by e-mail; WhatsApp only says that one arrived.

Tests: `node --test notifier/Code.test.js`

## 6. Later: e-mailed weekly report (needs Blaze)

The scheduled report and a server-side lead alert are already written in `functions/` (Node 20, 2nd-gen functions, Nodemailer; `cd functions && npm test` runs its unit tests). To turn them on:

1. Firebase console → gear → **Usage and billing → Details & settings → Modify plan → Blaze**. Add a card; set a **budget alert** (₹100) — functions + Firestore for this traffic stay inside the free quota (2M invocations, 50k reads/day). To check the current plan: console → gear → *Usage and billing*; "Spark" = free, no functions.
2. Gmail → Google Account → **Security → 2-Step Verification → App passwords** → create one for "Portfolio" (16 chars).
3. In the repo:

   ```bash
   firebase use <project-id>
   cp functions/.env.example functions/.env       # edit ALERT_TO, SMTP_USER, DAILY_REPORT
   firebase functions:secrets:set SMTP_PASS       # paste the app password
   firebase deploy --only functions
   ```

   Deploys `onLeadCreated` (Firestore trigger → mail, marks `emailed: true`), `weeklyVisitorReport` (Monday 09:00 IST) and `dailyVisitorReport` (09:00 IST, only when `DAILY_REPORT=true`). Region `asia-south1`; change `setGlobalOptions` in `functions/index.js` if your Firestore is elsewhere.
4. Then you can drop EmailJS (remove the `EMAILJS_*` lines from `.env.local`).

Alternative to Nodemailer: the official **Trigger Email from Firestore** extension (Extensions → *Trigger Email* → collection `mail`); it needs the same SMTP app password and Blaze.

## 7. Checklist

- [x] Firebase project, Firestore, web app and rules
- [ ] Google sign-in enabled, GitHub Pages domain authorized
- [ ] EmailJS service + template + public key, domain whitelist set
- [ ] `.env.local` with `EMAILJS_*`, then `./deploy_pages.sh`
- [ ] Send yourself a test message from the live site; check Gmail (Reply-To) and Firestore `messages`
- [ ] Open `/admin` → Google sign-in → numbers appear after the first visits
- [ ] (later) Blaze + `firebase deploy --only functions` for e-mailed reports
