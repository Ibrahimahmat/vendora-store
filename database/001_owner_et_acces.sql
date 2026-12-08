-- VENDORA — 001 : propriétaire, droits d'accès, stockage
-- Idempotent. Ne supprime aucune donnée. Ne modifie aucune politique RLS existante.

-- 1) Propriétaire : même identifiant que vos politiques RLS actuelles
create or replace function public.is_owner()
returns boolean
language sql stable
as $$ select auth.uid() = 'eaf13a8f-e64d-477b-8ee9-164f39f46cbe'::uuid; $$;
revoke all on function public.is_owner() from public, anon;
grant execute on function public.is_owner() to authenticated;

-- 2) Droits d'accès (anon / authenticated) : uniquement le nécessaire
revoke all on all tables in schema public from anon, authenticated;
alter default privileges for role postgres in schema public
  revoke all on tables from anon, authenticated;

-- Visiteurs : catalogue publié, SANS file_path (chemin du fichier payant)
grant select (id, title, slug, short_description, description, image_url, gallery,
              regular_price, sale_price, currency, file_name, file_size_bytes,
              is_published, is_featured, created_at, updated_at)
  on public.products to anon;

-- Propriétaire connecté : produits complets + lecture des ventes
grant select, insert, update, delete on public.products to authenticated;
grant select on public.orders, public.order_items, public.payment_transactions,
                public.refunds, public.downloads to authenticated;
-- webhook_events : aucun droit API (écriture/lecture par le serveur uniquement)

-- 3) Stockage : fichiers payants privés, images publiques
insert into storage.buckets (id, name, public) values
  ('product-files',  'product-files',  false),
  ('product-images', 'product-images', true)
on conflict (id) do nothing;

drop policy if exists "VENDORA owner manages product storage" on storage.objects;
create policy "VENDORA owner manages product storage" on storage.objects
  for all to authenticated
  using      (bucket_id in ('product-files','product-images') and auth.uid() = 'eaf13a8f-e64d-477b-8ee9-164f39f46cbe'::uuid)
  with check (bucket_id in ('product-files','product-images') and auth.uid() = 'eaf13a8f-e64d-477b-8ee9-164f39f46cbe'::uuid);

-- 4) Vérification (résultats attendus en commentaire)
select
  has_column_privilege('anon','public.products','title','select')          as anon_voit_titre,        -- true
  has_column_privilege('anon','public.products','file_path','select')      as anon_voit_file_path,    -- false
  has_table_privilege('anon','public.orders','select')                     as anon_voit_commandes,    -- false
  has_table_privilege('anon','public.products','truncate')                 as anon_truncate,          -- false
  has_table_privilege('authenticated','public.products','insert')          as proprio_insere_produit, -- true
  has_table_privilege('authenticated','public.orders','update')            as proprio_modifie_commande; -- false
