#!/bin/bash
# Voyafy — tek kaynaktan dağıtım kopyalarını güncelle.
# Kaynak: ~/Claude/Voyafy  →  hedefler: voyafy-deploy (web) ve voyafy-ios/www (iOS)
set -euo pipefail

SRC="$HOME/Claude/Voyafy"
DEPLOY="$HOME/voyafy-deploy"
IOS="$HOME/voyafy-ios/www"

echo "→ Web (Netlify) kopyası güncelleniyor…"
mkdir -p "$DEPLOY"
cp "$SRC/index.html" "$SRC/sw.js" "$SRC/_redirects" "$DEPLOY/"

echo "→ iOS (Capacitor) kopyası güncelleniyor…"
mkdir -p "$IOS"
cp "$SRC/index.html" "$SRC/sw.js" "$IOS/"

echo
echo "✓ Kopyalar güncel."
echo
echo "Yayına almak için:"
echo "  cd $DEPLOY && npx netlify-cli deploy --prod --dir=."
echo
echo "iOS'a aktarmak için:"
echo "  cd $HOME/voyafy-ios && npx cap sync ios && npx cap open ios"
