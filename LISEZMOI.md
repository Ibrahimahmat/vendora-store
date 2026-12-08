# VENDORA — Lot 1 (audit + liens + connexion admin)

## Où mettre les fichiers dans `vendora-store`
| Fichier de ce lot | Maquette Stitch | À faire |
|---|---|---|
| `js/config.js` | — | Coller la clé **anon** publique |
| `database/001_owner_et_acces.sql` | — | Exécuter dans Supabase (SQL Editor) |
| `admin/login.html` | admin_login | **Connecté à Supabase Auth** |
| `checkout/index.html` | guest_checkout | Maquette nettoyée, pas encore fonctionnelle |
| `checkout/failed.html` | payment_failed_retry | Maquette nettoyée |
| `checkout/success.html` | purchase_success_download | Maquette nettoyée |
| `support/index.html` | support_faq_legal | Prête (liens corrigés) |
| `admin/products.html` | admin_product_management | Maquette nettoyée |
| `admin/upload.html` | product_upload | Maquette nettoyée |
| `admin/settings.html` | admin_settings_security | Maquette nettoyée |
| `index.html` | marketplace_homepage | **Catalogue branché sur Supabase** (lot 2). Comparez avec votre `index.html` actuel avant de remplacer (faites un commit avant). |
| `index.mobile.stitch.html` | homepage_mobile | Référence mobile |
| `product.html` | product_detail | **Fiche produit branchée sur Supabase** (lot 2), mêmes précautions. |
| `admin/dashboard.stitch.html` | admin_dashboard | **Ne pas écraser `admin/index.html`** |

## Ce qui a été fait
- Liens `../homepage/...` remplacés par les vrais chemins du dépôt (`/index.html`, `/product.html`, `/checkout/...`, `/admin/...`, `/support/index.html`).
- Valeurs préremplies retirées : e-mails, mot de passe, carte 4242, date, CVC, fausse clé Flutterwave.
- Connexion admin : `signInWithPassword` puis contrôle `is_owner()` côté base ; sinon déconnexion immédiate.
- Mention « 2FA Hardware Key Ready » retirée (fonction inexistante).
- Design inchangé.

## Ce qui n'est PAS fait (volontairement)
- Prix en `$`, produits et chiffres de démonstration : à remplacer par Supabase (lot suivant).
- `checkout/index.html` propose encore carte / PayPal / virement : à remplacer par MTN / Orange Money via Fapshi.
- `admin/settings.html` liste Flutterwave, Stripe, PayPal, CinetPay : à remplacer par Fapshi ; les clés iront dans les secrets Cloudflare.
- Les pages admin n'ont pas encore de garde de session (à ajouter avec `is_owner()`).
- Rien n'a été testé contre votre vrai projet Supabase.

## Ordre pour activer la connexion
1. SQL Editor : exécuter `database/001_owner_et_acces.sql` (UUID propriétaire déjà renseigné).
2. Vérifier que la dernière requête renvoie : true, false, false, false, true, false.
3. Coller la clé anon dans `js/config.js`.
4. Authentication → Sign In / Providers : désactiver « Allow new users to sign up » (boutique à propriétaire unique).
5. Publier, puis tester `/admin/login.html` avec un bon et un mauvais compte.

## Correction du parcours d'achat (lot 1 bis)
- `product.stitch.html` : le champ e-mail est supprimé. Un seul bouton « Acheter » mène au checkout (`/checkout/index.html?p=<slug>`).
- `checkout/index.html` : le pays par défaut est le Cameroun (XAF). Si le pays n'est pas servi (`SUPPORTED_COUNTRIES`, actuellement `['CM']`, à confirmer avec Fapshi), un message s'affiche avant le paiement et le bouton Payer est bloqué.
- Pour le Cameroun : prestataire « Fapshi », MTN et Orange Money uniquement, plus de carte.
- L'e-mail reste demandé à l'étape 1 du checkout (livraison du lien et de la facture, sans compte).

## Lot 2 — catalogue
- `database/002_catalogue.sql` : à exécuter après 001 (colonnes `category` et `is_archived`, `updated_at` automatique). Contient un produit de test optionnel (commenté).
- `js/vendora-api.js` : lecture publique du catalogue (colonnes listées explicitement, sans `file_path`) + formats (FCFA, Go/Mo).
- `_redirects` : fait fonctionner les liens de partage `/p/<slug>` sur Cloudflare Pages.
- Accueil : cartes générées depuis la base, filtres et recherche conservés, carte « produit phare » et compteur réels, messages vide/erreur.
- Fiche : titre, description, prix (promo barrée), galerie, fichier, taille, format réels ; bouton d'achat vers `/checkout/index.html?p=<slug>` ; lien de partage réel.
- Testé en simulation (faux Supabase) : rendu, filtres, FR/EN, échappement HTML, produit inconnu, erreur réseau. Pas encore testé contre votre vraie base.
- Catégories reconnues : software, games, video, ui, archives, audio.

## Liens canoniques Cloudflare
Pages redirige `/x.html` vers `/x` et `/dossier/index.html` vers `/dossier/`. Tous les liens utilisent donc les adresses finales (`/product?p=…`, `/checkout/?p=…`, `/admin/login`…), et `_redirects` contient `/p/*  /product  200`. Voir `DEPLOIEMENT.md`.
