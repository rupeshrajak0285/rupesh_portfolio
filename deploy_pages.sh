#!/usr/bin/env bash
# Build with the repo base path and force-push build output to the gh-pages branch.
#
# Build-time config (never committed) is read from .env.local, e.g.
#   EMAILJS_SERVICE_ID=service_xxx
#   EMAILJS_TEMPLATE_ID=template_xxx
#   EMAILJS_PUBLIC_KEY=XXXXXXXXXXXX
# See docs/email_alerts_setup.md.
set -euo pipefail
cd "$(dirname "$0")"

if [[ -f .env.local ]]; then
  set -a; source .env.local; set +a
fi
defines=()
for key in EMAILJS_SERVICE_ID EMAILJS_TEMPLATE_ID EMAILJS_PUBLIC_KEY; do
  if [[ -n "${!key:-}" ]]; then defines+=("--dart-define=$key=${!key}"); fi
done
if [[ -z "${EMAILJS_PUBLIC_KEY:-}" ]]; then
  echo "warning: EMAILJS_* not set; the contact form will fall back to Firestore / mailto only" >&2
fi

# Generated cache: a stale one can miss newly added web plugins (e.g. firebase_auth).
rm -rf .dart_tool/flutter_build
flutter build web --release --base-href /rupesh_portfolio/ -o build/pages ${defines[@]+"${defines[@]}"}
touch build/pages/.nojekyll
# GitHub Pages has no SPA rewrite: serving index.html as the 404 page keeps
# deep links such as /rupesh_portfolio/admin working.
cp build/pages/index.html build/pages/404.html

tmp=$(mktemp -d)
cp -R build/pages/. "$tmp"
cd "$tmp" && git init -q -b gh-pages && git add -A && git commit -q -m "Deploy portfolio to GitHub Pages" \
  && git push -f https://github.com/rupeshrajak0285/rupesh_portfolio.git gh-pages

# Same build at the short address, https://rupeshrajak0285.github.io/. Only the
# base path differs; the long address stays live for links already shared.
sed -i.bak 's#<base href="/rupesh_portfolio/">#<base href="/">#' index.html && rm index.html.bak
grep -q '<base href="/">' index.html
cp index.html 404.html
git add -A && git commit -q -m "Deploy portfolio to the short address" \
  && git push -f https://github.com/rupeshrajak0285/rupeshrajak0285.github.io.git gh-pages:main
rm -rf "$tmp"
