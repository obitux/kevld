#!/usr/bin/env bash
# Vérifie que check.sh échoue sur des pages cassées (et passe sur les vraies).
set -u
root="$(cd "$(dirname "$0")/.." && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
status=0

fresh() {
  rm -rf "$tmp/site" && mkdir -p "$tmp/site/fr" "$tmp/site/scripts"
  cp "$root/index.html" "$root/style.css" "$root/og.png" "$tmp/site/"
  cp "$root/fr/index.html" "$tmp/site/fr/"
  cp "$root/scripts/check.sh" "$tmp/site/scripts/"
}

expect() { # expect <0|1> <nom> : lance check.sh sur la copie mutée
  bash "$tmp/site/scripts/check.sh" >/dev/null 2>&1
  local got=$?
  [ "$got" -ne 0 ] && got=1
  if [ "$got" = "$1" ]; then echo "ok   $2"; else echo "FAIL $2 (exit $got, attendu $1)"; status=1; fi
}

fresh; expect 0 "pages réelles"

fresh; sed -i.bak '/<link rel="alternate" hreflang="fr"/d' "$tmp/site/index.html"
expect 1 "hreflang fr supprimé de la page EN"

fresh; sed -i.bak 's#obitux.github.io/kevld#obitux.github.io/kevId#g' "$tmp/site/index.html"
expect 1 "URL canonique fautive (kevId)"

fresh; sed -i.bak "s#<link rel=\"stylesheet\" href=\"style.css\">#&<a href='/kevld/'>x</a>#" "$tmp/site/index.html"
expect 1 "lien absolu entre apostrophes"

fresh; sed -i.bak 's#<link rel="stylesheet" href="style.css">#<link rel="stylesheet" href="style.css"><a href = "/x">x</a>#' "$tmp/site/index.html"
expect 1 "lien absolu avec espaces"

fresh; printf 'body { background: url(/bg.png); }\n' >> "$tmp/site/style.css"
expect 1 "url() absolue dans style.css"

fresh; perl -pi -e 's/\xc3\xbb/\xfb/g' "$tmp/site/index.html"  # « û » en Latin-1
expect 1 "page encodée en Latin-1"

exit "$status"
