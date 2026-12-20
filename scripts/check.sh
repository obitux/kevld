#!/usr/bin/env bash
# Vérifie les invariants des pages du site. Code 0 si tout passe, 1 sinon.
set -u
cd "$(dirname "$0")/.."

FR_REQUIRED=1
LINKEDIN='https://www.linkedin.com/in/kevld/'
SAILY='https://saily.io'
SITE='https://obitux.github.io/kevld/'
status=0

fail() { echo "FAIL: $1: $2"; status=1; }

has() { grep -qF -- "$2" "$1" || fail "$1" "manque: $2"; }

check_page() {
  local page=$1 lang=$2 css=$3 switch=$4 url=$5 locale=$6 other=$7
  iconv -f utf-8 -t utf-8 "$page" >/dev/null 2>&1 || fail "$page" "pas en UTF-8 valide"
  has "$page" '<meta charset="utf-8">'
  has "$page" "<html lang=\"$lang\">"
  has "$page" "$LINKEDIN"
  has "$page" "$SAILY"
  has "$page" "<link rel=\"alternate\" hreflang=\"en\" href=\"$SITE\">"
  has "$page" "<link rel=\"alternate\" hreflang=\"fr\" href=\"${SITE}fr/\">"
  has "$page" "<link rel=\"alternate\" hreflang=\"x-default\" href=\"$SITE\">"
  has "$page" "<meta property=\"og:url\" content=\"$url\">"
  has "$page" "<meta property=\"og:locale\" content=\"$locale\">"
  has "$page" "<meta property=\"og:image\" content=\"${SITE}og.png\">"
  has "$page" "aria-label=\"$other\""
  if perl -ne 'exit 1 if /(?<!aria-hidden="true">)(## |▸ |→ )/' "$page"; then :; else
    fail "$page" "glyphe décoratif (##, ▸, →) lu par les lecteurs d'écran, à mettre en aria-hidden"
  fi
  has "$page" "href=\"$css\""
  has "$page" "href=\"$switch\""
  if grep -qiE "(href|src|srcset)[[:space:]]*=[[:space:]]*[\"']?/" "$page"; then
    fail "$page" "lien absolu au site (href=/…), casse le sous-chemin /kevld/"
  fi
  if grep -qi '<script' "$page"; then
    fail "$page" "contient <script>"
  fi
}

if [ -f index.html ]; then
  check_page index.html en style.css fr/ "$SITE" en_US Français
else
  fail index.html "absent"
fi

if [ -f fr/index.html ]; then
  check_page fr/index.html fr ../style.css ../ "${SITE}fr/" fr_FR English
elif [ "$FR_REQUIRED" = 1 ]; then
  fail fr/index.html "absent"
fi

[ -f og.png ] || fail og.png "absent (image d'aperçu)"

if grep -qiE "url\([[:space:]]*[\"']?/" style.css; then
  fail style.css "url() absolue, casse le sous-chemin /kevld/"
fi

[ "$status" = 0 ] && echo "OK"
exit "$status"
