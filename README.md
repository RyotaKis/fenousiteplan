# Plan des stands — Fenou Higbé · Spéciale Sèmè 2026

Plan interactif des stands du marché Fenou Higbé, édition spéciale Sèmè 2026.

- **75 stands** : ligne A (A1–A32), ligne B (B1–B28), ligne C (C1–C15) — un stand par tonnelle
- Décor : podium, bâche centrale, bâches côté, cocotier, parking, portail, murs
- Échelle réelle : 1 m = 12,25 unités du plan (les dimensions s'affichent en mètres)

## Utilisation

- Glisser un stand pour le déplacer, double-cliquer pour saisir l'exposant
- Liste des stands, filtres par ligne, onglet « Non placés »
- **Enregistrer** (Ctrl/⌘ + S) : enregistre le plan en ligne ; tous les appareils voient la nouvelle version en direct. Un code d'édition est demandé.
- **Exporter** : image PNG, liste CSV (Excel), sauvegarde JSON, copie hors ligne (HTML)

## Mise en ligne de l'enregistrement (Supabase)

1. Créer un projet sur [supabase.com](https://supabase.com).
2. Dans **SQL Editor**, coller le contenu de `supabase/setup.sql`, remplacer `CHANGE-MOI` par le code d'édition choisi, puis exécuter.
3. Dans **Project Settings → API**, copier l'URL du projet (sans `/rest/v1/`) et la clé publique (`sb_publishable_…`) dans `config.js`.
4. Pousser sur `main` : Vercel redéploie le site.

Pour changer le code d'édition, relancer uniquement la dernière instruction de `supabase/setup.sql` avec le nouveau code.

Sans `config.js` rempli, le plan fonctionne hors ligne et « Enregistrer » télécharge le fichier HTML à jour.

## Technique

Un seul fichier HTML autonome : HTML, CSS et JavaScript sans framework, plan dessiné en SVG, polices intégrées.
Enregistrement en ligne et synchronisation en temps réel avec Supabase (lecture publique, écriture protégée par le code d'édition via la fonction `save_plan`). Une copie de secours est gardée dans le navigateur (localStorage).
