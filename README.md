# Plan des stands — Fenou Higbé · Spéciale Sèmè 2026

Plan interactif des stands du marché Fenou Higbé, édition spéciale Sèmè 2026.

- **135 stands** : ligne A (A1–A64), ligne B (B1–B56), ligne C (C1–C15)
- Décor : podium, bâche centrale, bâches côté, cocotier, parking, portail, murs
- Échelle réelle : 1 m = 12,25 unités du plan (les dimensions s'affichent en mètres)

## Utilisation

Ouvrir `index.html` dans un navigateur (aucune installation, fonctionne hors ligne).

- Glisser un stand pour le déplacer, double-cliquer pour saisir l'exposant
- Liste des stands, filtres par ligne, onglet « Non placés »
- **Enregistrer** (Ctrl/⌘ + S) : réécrit le fichier HTML avec le plan à jour
- **Exporter** : image PNG, liste CSV (Excel), sauvegarde JSON

## Technique

Un seul fichier HTML autonome : HTML, CSS et JavaScript sans framework, plan dessiné en SVG, polices intégrées.
Les données du plan sont incluses dans le fichier ; une copie de secours est gardée dans le navigateur (localStorage).
