# Suivi des programmes · collège-lycée Chateaubriand

Site de suivi de l'avancement des programmes des classes d'examen (3e, 1re, terminale).
Pages statiques (GitHub Pages) et données dans Supabase, accessibles seulement après connexion.

- `index.html`, `app.js`, `style.css` : le site ; `config.js` : adresse du projet Supabase et clé publique
- `sql/` : scripts à lancer dans Supabase (structure, accès, programmes 2026-2027)
- `demo.json` : données d'exemple du mode démonstration (`?demo` dans l'adresse)
- `.github/workflows/veille.yml` : lecture tous les 3 jours pour éviter la mise en pause du projet Supabase gratuit
