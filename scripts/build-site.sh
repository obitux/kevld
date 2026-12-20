#!/usr/bin/env bash
# Rassemble dans <dossier> les seuls fichiers publiés (pas docs/, scripts/, README).
set -euo pipefail
out=${1:?usage: build-site.sh <dossier>}
cd "$(dirname "$0")/.."
rm -rf "$out" && mkdir -p "$out/fr"
cp index.html style.css og.png .nojekyll "$out/"
cp fr/index.html "$out/fr/"
