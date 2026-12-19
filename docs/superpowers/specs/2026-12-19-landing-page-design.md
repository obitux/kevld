# Landing page perso — design

## Intention

Une page pour se présenter, pensée d'abord pour le réseau tech et les recruteurs. Le message :
ingénieur logiciel senior, marin, qui construit ses propres outils. La voile sert de fil rouge et
explique pourquoi Saily existe. Le visiteur doit repartir en sachant qui est Kevin, ce qu'il sait
faire, et avec le lien LinkedIn pour le contacter.

## Objectifs, non-objectifs, anti-objectifs

- **Objectifs** : une seule page, bilingue FR/EN, rapide, lisible sur téléphone, facile à modifier à la main.
- **Non-objectifs** : pas de blog, pas de timeline de carrière, pas de formulaire de contact, pas de CV PDF.
- **Anti-objectifs** : un site qui fasse « template de portfolio » générique, ou qui demande un build ou
  des dépendances pour changer une ligne.

## Contraintes

- Hébergement sur GitHub Pages, depuis le dépôt `kevld`.
- Contact : LinkedIn uniquement (https://www.linkedin.com/in/kevld/).
- Mauka n'a pas de site public : on le décrit, sans lien.

## Approches envisagées

1. **HTML/CSS pur, deux pages** (`index.html` en anglais, `fr/index.html` en français) — **retenue**.
   Rien à installer ni à builder. Chaque langue a sa propre URL, bien référencée. La structure est
   dupliquée, ce qui reste acceptable pour une seule page.
2. HTML pur avec bascule de langue en JS : rien n'est dupliqué, mais il n'y a qu'une URL et la
   deuxième langue est moins bien référencée.
3. Astro : i18n natif, mais npm, une étape de build et une GitHub Action pour une seule page. Trop
   lourd pour l'instant. On pourra y passer si un blog arrive.

## Décisions de Kevin

- Public : réseau tech et recruteurs.
- Langues : FR + EN.
- Voile : fil rouge (dans l'accroche, le ton et quelques clins d'œil visuels).
- Parcours : poste actuel et stack, sans historique.
- Style : minimal dev (monospace, très épuré, façon terminal ou README).
- Stack affichée : TypeScript, Node/Express, Rust, Python, Docker, Terraform, agents IA (Claude).

## Contenu (esquisse, version EN)

```
kevin le dû                                              [fr] / en
─────────────────────────────────────────────────────────────────
$ whoami
Senior software engineer @ Wakam. Sailor.
I build the tools I want on board.

## now
Senior Software Engineer — Wakam (insurtech)

## projects
▸ Saily — saily.io
  Weather routing for sailing, anywhere in the world. Compares ~20
  weather models, keeps routes clear of coasts and shallow water,
  21k+ ORC polars. Rust routing engine, TS/Express API, iOS/Android.
▸ Mauka
  A small AI-driven software factory: an agent triages signals, writes
  the code, a separate Claude reviews it, a PR opens — a human merges.

## stack
TypeScript · Node/Express · Rust · Python · Docker · Terraform · AI agents

## contact
→ linkedin.com/in/kevld
```

## Laissé au builder

- Le choix de la police monospace (police système ou Google Font), les couleurs exactes et le
  mode sombre automatique (`prefers-color-scheme`).
- Les clins d'œil marins, à garder discrets : coordonnées ou cap dans l'en-tête, un caractère de vague
  ou de bouée en séparateur, par exemple.
- Les balises `hreflang`, les métadonnées Open Graph et la favicon.
- La configuration de GitHub Pages (branche `main`, racine du dépôt).

## Adresse

Validé par Kevin : `https://obitux.github.io/kevld/`, sans domaine perso. Tous les liens internes
sont relatifs, pour que le site marche sous le sous-chemin `/kevld/`.
