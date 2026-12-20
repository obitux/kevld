# kevld

Ma page perso : https://obitux.github.io/kevld/ (EN) et https://obitux.github.io/kevld/fr/ (FR).

HTML et CSS écrits à la main, sans build ni dépendance. À chaque push sur `main`, une GitHub Action
(`.github/workflows/pages.yml`) lance les vérifications puis publie sur GitHub Pages les seuls
fichiers du site (`scripts/build-site.sh`) : `docs/`, `scripts/` et ce README ne sont pas en ligne.

| Fichier | Rôle |
| --- | --- |
| `index.html` | Page en anglais |
| `fr/index.html` | Page en français |
| `style.css` | Feuille de style commune (mode sombre automatique) |
| `og.png` | Image d'aperçu (LinkedIn, etc.), 1200×630 |
| `scripts/check.sh` | Vérifie les invariants des deux pages |
| `scripts/check-selftest.sh` | Vérifie que `check.sh` détecte des pages cassées |
| `scripts/build-site.sh` | Rassemble les fichiers publiés |

Les liens internes doivent rester **relatifs** : le site vit sous `/kevld/`.

## En local

Pour reproduire le sous-chemin de la prod :

```bash
mkdir -p /tmp/srv && ln -sfn "$PWD" /tmp/srv/kevld && python3 -m http.server 8765 -d /tmp/srv
# puis http://localhost:8765/kevld/
```

## Vérifier

```bash
bash scripts/check.sh           # invariants des pages
bash scripts/check-selftest.sh  # check.sh détecte bien les pages cassées
```
