# Rupesh Rajak · Portfolio

Software Engineer (Flutter & .NET) portfolio built with **Flutter Web** and **Firebase**.
Live (GitHub Pages): https://rupeshrajak0285.github.io/rupesh_portfolio/

## Features
- Full-width, responsive layout from phone to large monitor
- Interactive project showcase, filterable project grid and case-study dialogs
- Engineering section: how calling, live GPS and a six-role app are built
- Work experience, skills, services and contact form
- Search with Ctrl / Cmd + K and shareable project links
- Contact form saved to Cloud Firestore (falls back to `mailto:`)
- Widget tests that check every section for overflow at ten screen widths

## Structure
```
lib/
  core/          theme, responsive helpers, url utils
  data/          models + all résumé content (portfolio_data.dart)
  services/      Firebase wrapper + firebase_options.dart
  presentation/  providers, reusable widgets, sections, pages
```

## Firebase setup (one-time)
```bash
firebase login                      # account that owns the rupeshflutter-1d43a project
dart pub global activate flutterfire_cli
flutterfire configure --project=rupeshflutter-1d43a --platforms=web
```
That regenerates `lib/services/firebase_options.dart` with real keys. Then enable **Firestore** in the console and deploy the rules in `firestore.rules`.

## Run / deploy
```bash
flutter run -d chrome
./deploy.sh
```

## Deploy to GitHub Pages
```bash
./deploy_pages.sh
```
