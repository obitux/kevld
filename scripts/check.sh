#!/usr/bin/env bash
# Vérifie les invariants des pages du site. Code 0 si tout passe, 1 sinon.
set -u
cd "$(dirname "$0")/.."

FR_REQUIRED=1
LINKEDIN='https://www.linkedin.com/in/kevld/'
SAILY='https://saily.io'
status=0

fail() { echo "FAIL: $1: $2"; status=1; }

has() { grep -qF -- "$2" "$1" || fail "$1" "manque: $2"; }

check_page() {
  local page=$1 lang=$2 css=$3 switch=$4
  has "$page" '<meta charset="utf-8">'
  has "$page" "<html lang=\"$lang\">"
  has "$page" "$LINKEDIN"
  has "$page" "$SAILY"
  has "$page" '<link rel="alternate" hreflang="en"'
  has "$page" 'hreflang="fr"'
  has "$page" "href=\"$css\""
  has "$page" "href=\"$switch\""
  if grep -qE '(href|src)="/' "$page"; then
    fail "$page" "lien absolu au site (href=\"/ ou src=\"/), casse le sous-chemin /kevld/"
  fi
  if grep -qi '<script' "$page"; then
    fail "$page" "contient <script>"
  fi
}

if [ -f index.html ]; then
  check_page index.html en style.css fr/
else
  fail index.html "absent"
fi

if [ -f fr/index.html ]; then
  check_page fr/index.html fr ../style.css ../
elif [ "$FR_REQUIRED" = 1 ]; then
  fail fr/index.html "absent"
fi

[ "$status" = 0 ] && echo "OK"
exit "$status"
