# kevld

Ma page perso : https://obitux.github.io/kevld/ (EN) et https://obitux.github.io/kevld/fr/ (FR).

HTML et CSS écrits à la main, sans build ni dépendance, servis tels quels par GitHub Pages
(branche `main`, racine du dépôt).

| Fichier | Rôle |
| --- | --- |
| `index.html` | Page en anglais |
| `fr/index.html` | Page en français |
| `style.css` | Feuille de style commune (mode sombre automatique) |
| `scripts/check.sh` | Vérifie les invariants des deux pages |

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
