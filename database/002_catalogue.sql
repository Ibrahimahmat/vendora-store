-- VENDORA — 002 : catalogue (catégorie, archivage, updated_at)
-- À exécuter APRÈS 001. Idempotent, ne supprime aucune donnée.

alter table public.products add column if not exists category text;
alter table public.products add column if not exists is_archived boolean not null default false;

-- Un produit archivé ne peut pas rester publié
do $$ begin
  alter table public.products
    add constraint products_archived_not_published check (not (is_archived and is_published));
exception when duplicate_object then null; end $$;

-- Les visiteurs peuvent lire la catégorie (pas file_path)
grant select (category) on public.products to anon;

-- updated_at se met réellement à jour
create or replace function public.set_updated_at()
returns trigger language plpgsql as $$
begin new.updated_at = now(); return new; end $$;

do $$ declare t text; begin
  foreach t in array array['products','orders','payment_transactions','refunds'] loop
    execute format('drop trigger if exists %I on public.%I', t || '_set_updated_at', t);
    execute format('create trigger %I before update on public.%I for each row execute function public.set_updated_at()', t || '_set_updated_at', t);
  end loop;
end $$;

-- ---------------------------------------------------------------
-- OPTIONNEL : un produit de test (100 XAF = minimum Fapshi).
-- Décommentez pour tester l'accueil et la fiche, puis supprimez-le.
-- insert into public.products (title, slug, short_description, description, regular_price, currency, category, file_name, file_size_bytes, is_published, is_featured)
-- values ('Produit de test', 'produit-test', 'Produit de démonstration pour tester la boutique.',
--         'Ce produit sert uniquement à vérifier le catalogue, la fiche produit et le paiement.',
--         100, 'XAF', 'software', 'test.zip', 1048576, true, true);
-- Suppression : delete from public.products where slug = 'produit-test';
