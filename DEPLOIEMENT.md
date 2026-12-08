# Quoi publier, quoi ne pas publier (état du lot 2)

## Publiable une fois 001 + 002 exécutés et la clé anon collée
- `index.html`, `product.html`, `js/config.js`, `js/vendora-api.js`, `_redirects`
- `admin/login.html` (la redirection vers `/admin/` suppose qu'une page d'administration existe dans le dépôt)

## À NE PAS publier tel quel (maquettes avec données et actions fictives)
- `checkout/index.html`, `checkout/success.html`, `checkout/failed.html` : le bouton de téléchargement affiche « Secure download stream started » sans rien télécharger.
- `admin/products.html`, `admin/upload.html`, `admin/settings.html`, `admin/dashboard.stitch.html` : chiffres, clients, fournisseurs et journaux inventés.
- `support/index.html` : le formulaire annonce « Message delivered » sans rien envoyer ; la FAQ cite NaPay.

Tant que le checkout réel n'existe pas, le bouton « Acheter » de `product.html` mène à une page non finalisée.
Ne remplacez donc `product.html` du dépôt que si vous acceptez cela, ou gardez l'ancien bouton désactivé.

## Vérifications au premier déploiement
1. `https://<domaine>/p/<slug>` affiche la fiche (l'adresse reste `/p/<slug>`).
2. `https://<domaine>/product?p=<slug>` affiche la même fiche.
3. `https://<domaine>/checkout/?p=<slug>` s'ouvre avec `?p=` conservé.
4. `https://<domaine>/product.html?p=<slug>` doit rediriger vers `/product?p=<slug>` en gardant `?p=`.
