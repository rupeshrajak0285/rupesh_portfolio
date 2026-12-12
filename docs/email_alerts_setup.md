# Email alerts + visitor stats — setup guide

Portfolio: https://rupeshrajak0285.github.io/rupesh_portfolio/
Inbox: `rupesh.rajak.official9211@gmail.com` (change in `PortfolioData.email` / EmailJS template)

What the code does today (option **B**, no backend, no Blaze plan):

| Piece | Where | Needs |
|---|---|---|
| Contact / hire-me form → e-mail alert | `lib/services/emailjs_service.dart`, `contact_service.dart` | EmailJS account (free: 200 mails/month) |
| Backup copy of every lead | Firestore `messages/{id}` via `firebase_service.dart` | Firebase project + Firestore |
| Visitor counter (views, uniques, referrers, sections, resume clicks, leads) | `lib/services/visitor_stats.dart` → Firestore `stats/{yyyy-mm-dd}` | Firebase project + Firestore |
| Private dashboard | `/admin` → `lib/presentation/pages/admin_page.dart` | `ADMIN_PASSPHRASE` dart-define |
| Weekly / daily report **by e-mail** | `functions/` (written, not deployed) | Blaze plan — see §6 |

Nothing secret is committed. EmailJS ids and the admin passphrase are passed with `--dart-define` at build time; `deploy_pages.sh` reads them from a git-ignored `.env.local`.

---

## 1. Firebase project (one time, ~10 min)

The code expects project id **`rupeshflutter`** (`lib/services/firebase_options.dart`, `.firebaserc`). That project does not exist in the `rupesh.rajak@pragtech.co.in` account; either it lives in another Google account or it must be created.

1. https://console.firebase.google.com → **Add project** → name `rupeshflutter` (if the id is taken, pick another and update `projectId` in `firebase_options.dart` and `.firebaserc`). Google Analytics: **enable** (the site already logs events).
2. Project → **Build → Firestore Database → Create database** → *Start in production mode* → location `asia-south1 (Mumbai)`.
3. Project settings (gear) → **Your apps → Web (</>)** → nickname `portfolio-web`, tick *Also set up Firebase Hosting* only if you want it (GitHub Pages is the current host) → **Register**.
4. Copy the `firebaseConfig` values into `lib/services/firebase_options.dart`:

   | console key | Dart field |
   |---|---|
   | `apiKey` | `apiKey` |
   | `appId` | `appId` |
   | `messagingSenderId` | `messagingSenderId` |
   | `measurementId` | `measurementId` |

   (or run `dart pub global activate flutterfire_cli && flutterfire configure --project=<id> --platforms=web` and move the generated file to `lib/services/firebase_options.dart`.) These web keys are *not* secrets; committing them is fine. The security comes from the rules below.
5. Deploy the Firestore rules from this repo:

   ```bash
   firebase login            # the account that owns the project
   firebase use <project-id>
   firebase deploy --only firestore:rules
   ```

   The rules (`firestore.rules`) allow: **create-only** on `messages` with field/size validation; **create/update** on `stats/<day>` where each top-level counter may grow by exactly 1 per write; **read** on `stats` (aggregate numbers only, for `/admin`); nothing else.
6. Optional: Firestore → **Rules → Playground** → simulate `create` on `/messages/x` with the fields `name, email, subject, message, createdAt (request.time)` to confirm "Allowed".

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
ADMIN_PASSPHRASE=a-long-phrase-only-you-know
```

Then deploy as before:

```bash
./deploy_pages.sh
```

The script turns each variable into `--dart-define=…`, and copies `index.html` to `404.html` so `/rupesh_portfolio/admin` deep-links work on GitHub Pages. For a local run:

```bash
flutter run -d chrome --dart-define-from-file=.env.local   # or the individual --dart-define flags
```

Without the EmailJS variables the form still stores leads in Firestore (if configured) and otherwise opens the visitor's mail client; the admin route shows "not enabled" without `ADMIN_PASSPHRASE`.

## 4. Form behaviour (what to expect)

* Submit → EmailJS mail (Reply-To = visitor) **and** Firestore `messages` doc with `emailed: true/false`, `source`, `pageUrl`, `referrer`, `userAgent`, `clientTime`, `createdAt`, `company`.
* Toasts: green "Thanks! Your message has been sent." · amber "Could not send right now" with **Retry** / **Email** · "wait a minute" when throttled.
* Anti-spam: hidden honeypot field (`Website`) — filled → silently dropped; client throttle 1/min and 5/hour per browser; Firestore rules enforce field whitelist, sizes, e-mail format.
* Where to read leads: Firebase console → Firestore → `messages` (the site itself can never read them). Filter `emailed == false` to find any whose mail failed.

## 5. Visitor stats

* `stats/<yyyy-mm-dd>` (IST days): `views`, `uniques` (localStorage flag per day, no cookies/fingerprinting), `referrers{host:n}`, `sections{name:n}` (once per session per section), `resumeClicks`, `contactSubmissions`.
* Dashboard: **https://rupeshrajak0285.github.io/rupesh_portfolio/admin** → passphrase → 7/30-day tiles with delta vs previous period, daily bar chart, top referrers, sections viewed.
* Analytics (GA4) events are still logged: `portfolio_open`, `resume_click`, `hire_cta`, `contact_submitted`, `contact_email_failed`, `project_open`, `video_open` — see Firebase console → Analytics → Events (24 h delay).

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
4. Then you can drop EmailJS (remove the `EMAILJS_*` lines from `.env.local`) and set `allow read: if false` on `stats` in `firestore.rules`, since the report no longer needs client reads.

Alternative to Nodemailer: the official **Trigger Email from Firestore** extension (Extensions → *Trigger Email* → collection `mail`); it needs the same SMTP app password and Blaze.

## 7. Checklist

- [ ] Firebase project created, Firestore enabled (asia-south1), web app registered
- [ ] `lib/services/firebase_options.dart` filled, `.firebaserc` project id matches
- [ ] `firebase deploy --only firestore:rules`
- [ ] EmailJS service + template + public key, domain whitelist set
- [ ] `.env.local` with `EMAILJS_*` + `ADMIN_PASSPHRASE`, then `./deploy_pages.sh`
- [ ] Send yourself a test message from the live site; check Gmail (Reply-To) and Firestore `messages`
- [ ] Open `/admin` → passphrase → numbers appear after the first visits
- [ ] (later) Blaze + `firebase deploy --only functions` for e-mailed reports
