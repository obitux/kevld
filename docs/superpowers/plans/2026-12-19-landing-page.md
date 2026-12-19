# Landing page perso — plan d'implémentation

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Une page de présentation statique, bilingue EN/FR, style minimal dev, servie par GitHub Pages sur `https://obitux.github.io/kevld/`.

**Architecture:** Deux fichiers HTML écrits à la main (`index.html` en anglais, `fr/index.html` en français) partagent une feuille de style `style.css`. Pas de JS, pas de build, pas de dépendance. Un script shell `scripts/check.sh` vérifie les invariants des deux pages et sert de test.

**Tech Stack:** HTML5, CSS (police monospace système), bash + grep pour les vérifications, Playwright (MCP) pour le contrôle visuel.

**Spec:** `docs/superpowers/specs/2026-12-19-landing-page-design.md`

## Global Constraints

- Une seule page par langue. Pas de blog, pas de timeline de carrière, pas de formulaire, pas de CV PDF.
- Aucun build, aucune dépendance npm, aucun JavaScript.
- Tous les liens internes (CSS, favicon, bascule de langue) sont **relatifs** : le site vit sous `/kevld/`.
- Contact : LinkedIn seulement, `https://www.linkedin.com/in/kevld/`.
- Saily est lié à `https://saily.io`. Mauka n'a **aucun lien**.
- Stack affichée, dans cet ordre : TypeScript · Node/Express · Rust · Python · Docker · Terraform · AI agents (Claude) (en français : agents IA (Claude)).
- Nom affiché : `kevin le dû`. Poste : Senior Software Engineer @ Wakam.
- Style minimal dev : monospace, très épuré. Mode sombre via `prefers-color-scheme`. Les clins d'œil marins restent discrets.
- Lisible à 360 px de large, sans défilement horizontal.

## Review Focus

1. **Sous-chemin `/kevld/`** : un `href="/style.css"` absolu casse la page en production alors qu'elle s'affiche bien en local à la racine. → `check.sh` refuse tout `href`/`src` qui commence par `/`.
2. **Accents et caractères spéciaux** (« dû », « œ ») : il faut un `<meta charset="utf-8">` dans chaque page, sinon le texte est corrompu. → `check.sh` le vérifie.
3. **Bascule de langue** : depuis `/kevld/fr/`, le lien EN doit mener à `../`, et depuis `/kevld/`, le lien FR à `fr/`. → `check.sh` vérifie les deux.
4. **Téléphone étroit** : les longues lignes monospace (URL, ligne de stack) ne doivent pas faire déborder la page. → contrôle Playwright à 360 px dans la tâche 3.
5. **Mode sombre** : le texte doit rester lisible quand le système est en sombre. → capture Playwright en `colorScheme: dark` dans la tâche 3.

---

### Task 1: Page anglaise, feuille de style et script de vérification

**Files:**
- Create: `scripts/check.sh` (exécutable)
- Create: `index.html`
- Create: `style.css`

**Interfaces:**
- Produces: `scripts/check.sh` qui sort avec le code 0 si tout passe, 1 sinon, et affiche `FAIL: <fichier>: <raison>` pour chaque échec. Il vérifie chaque page de la liste `PAGES=(index.html fr/index.html)` et saute une page absente seulement si elle est marquée optionnelle (tâche 1 : `fr/index.html` optionnelle, tâche 2 : obligatoire).
- Produces: les classes CSS utilisées par les deux pages : `.wrap` (conteneur), `.prompt` (ligne `$ whoami`), `.muted`, `.project`, `.lang` (sélecteur de langue en en-tête), `.sep` (séparateur vague).

- [ ] **Step 1 : écrire `scripts/check.sh`**

Pour chaque page présente, il vérifie avec `grep` :
- `<meta charset="utf-8">`
- `<html lang="en">` pour `index.html`, `<html lang="fr">` pour `fr/index.html`
- la présence de `https://www.linkedin.com/in/kevld/` et de `https://saily.io`
- l'absence de tout attribut `href="/` ou `src="/` (liens absolus au site)
- l'absence de `<script`
- la présence de `<link rel="alternate" hreflang="en"` et de `hreflang="fr"`
- le lien de bascule : `href="fr/"` dans `index.html`, `href="../"` dans `fr/index.html`
- le lien CSS : `href="style.css"` dans `index.html`, `href="../style.css"` dans `fr/index.html`

Variable en tête : `FR_REQUIRED=0` (passée à `1` à la tâche 2).

- [ ] **Step 2 : lancer `bash scripts/check.sh`**

Résultat attendu : FAIL, `index.html` est absent.

- [ ] **Step 3 : écrire `index.html` et `style.css`**

Contenu de la page, dans cet ordre, d'après l'esquisse du spec :
- En-tête : `kevin le dû` à gauche, à droite `.lang` avec `en` (courant, non lié) et `fr` (lien `fr/`). Clin d'œil marin discret dans l'en-tête, au choix de l'implémenteur (coordonnées ou cap en `.muted`).
- `$ whoami`, puis « Senior software engineer @ Wakam. Sailor. » et « I build the tools I want on board. »
- `## now` : Senior Software Engineer — Wakam (insurtech).
- `## projects` : Saily (lié à saily.io), avec le texte du spec, et Mauka, avec le texte du spec, sans lien.
- `## stack` : la liste des contraintes globales.
- `## contact` : `→ linkedin.com/in/kevld`, lié à l'URL complète, avec `rel="me"`.
- `<head>` : charset, viewport, `<title>Kevin Le Dû — Software engineer & sailor</title>`, meta description, les deux `hreflang` (`https://obitux.github.io/kevld/` et `https://obitux.github.io/kevld/fr/`), `og:title`, `og:description`, `og:url`, favicon en SVG inline par data URI (un caractère ⛵ ou ⚓).

`style.css` : pile de polices `ui-monospace, SFMono-Regular, Menlo, Consolas, monospace`, `max-width` d'environ 68ch, marges latérales d'au moins 16 px, couleurs en variables sur `:root` redéfinies sous `@media (prefers-color-scheme: dark)`, `overflow-wrap: anywhere` sur les liens. Un seul accent de couleur, bleu marine en clair et bleu clair en sombre.

- [ ] **Step 4 : lancer `bash scripts/check.sh`**

Résultat attendu : code 0, aucune ligne `FAIL`.

- [ ] **Step 5 : commit**

```bash
git add scripts/check.sh index.html style.css
git commit -m "feat: page d'accueil en anglais"
```

### Task 2: Page française

**Files:**
- Create: `fr/index.html`
- Modify: `scripts/check.sh` (`FR_REQUIRED=1`)

**Interfaces:**
- Consumes: `style.css` et ses classes (tâche 1), le contrat de `scripts/check.sh`.

- [ ] **Step 1 : passer `FR_REQUIRED=1` dans `scripts/check.sh`, puis le lancer**

Résultat attendu : FAIL, `fr/index.html` est absent.

- [ ] **Step 2 : écrire `fr/index.html`**

Même structure que `index.html`, traduite. Accroche : « Ingénieur logiciel senior chez Wakam. Marin. » / « Je construis les outils que je veux à bord. » Titres : `## en ce moment`, `## projets`, `## stack`, `## contact`. `<html lang="fr">`, CSS `../style.css`, bascule `en` vers `../` (`fr` courant, non lié), `og:url` sur `https://obitux.github.io/kevld/fr/`.

- [ ] **Step 3 : lancer `bash scripts/check.sh`**

Résultat attendu : code 0.

- [ ] **Step 4 : commit**

```bash
git add fr/index.html scripts/check.sh
git commit -m "feat: version française"
```

### Task 3: Contrôle visuel, README et publication

**Files:**
- Modify: `README.md`
- Create: `.nojekyll` (vide, pour que GitHub Pages serve les fichiers tels quels)

- [ ] **Step 1 : contrôle visuel avec Playwright**

Servir le dossier **sous un sous-chemin** pour reproduire la prod : `mkdir -p /tmp/srv && ln -sfn "$PWD" /tmp/srv/kevld && python3 -m http.server 8765 -d /tmp/srv`. Ouvrir `http://localhost:8765/kevld/` et `.../kevld/fr/`, en 1280 px et en 360 px, en mode clair et en mode sombre. Attendu : la CSS est chargée, `document.documentElement.scrollWidth <= window.innerWidth` à 360 px, le texte est lisible dans les deux modes, et la bascule EN ⇄ FR mène à la bonne page.

- [ ] **Step 2 : écrire `README.md`**

Ce qu'est le site, son URL, comment l'ouvrir en local (la commande du step 1) et `bash scripts/check.sh`.

- [ ] **Step 3 : commit**

```bash
git add README.md .nojekyll
git commit -m "docs: README et .nojekyll pour GitHub Pages"
```

- [ ] **Step 4 : publication (à confirmer avec Kevin avant d'agir)**

Le dépôt local n'a pas de remote. Il faut créer `obitux/kevld` public sur GitHub (`gh repo create obitux/kevld --public --source . --push`), puis activer Pages sur `main`, à la racine (`gh api -X POST repos/obitux/kevld/pages -f 'source[branch]=main' -f 'source[path]=/'`). C'est une action publique : on demande l'accord avant.
