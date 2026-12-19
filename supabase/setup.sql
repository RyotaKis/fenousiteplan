-- Plan des stands Fenou Higbé : base de données Supabase
-- À exécuter une fois dans Supabase > SQL Editor.
-- AVANT d'exécuter : remplacer CHANGE-MOI (tout en bas) par le code d'édition choisi.

create extension if not exists pgcrypto with schema extensions;

-- Plans enregistrés (un par édition)
create table if not exists public.plans (
  id         text primary key,
  data       jsonb not null,
  saved_at   bigint not null default 0,
  updated_at timestamptz not null default now()
);
alter table public.plans enable row level security;

-- Tout le monde peut lire le plan ; personne ne peut écrire directement
drop policy if exists "Lecture publique des plans" on public.plans;
create policy "Lecture publique des plans" on public.plans
  for select to anon, authenticated using (true);

-- Code d'édition, stocké chiffré, invisible depuis l'API
create schema if not exists private;
revoke all on schema private from anon, authenticated;
create table if not exists private.edit_codes (
  id        int primary key default 1 check (id = 1),
  code_hash text not null
);

-- Enregistrement : seulement avec le bon code d'édition
create or replace function public.save_plan(p_id text, p_code text, p_data jsonb)
returns bigint
language plpgsql
security definer
set search_path = public, extensions, private
as $$
declare
  h  text;
  ts bigint := (extract(epoch from clock_timestamp()) * 1000)::bigint;
begin
  select code_hash into h from private.edit_codes where id = 1;
  if h is null or extensions.crypt(coalesce(p_code, ''), h) <> h then
    perform pg_sleep(1);
    raise exception 'Code d''édition incorrect' using errcode = '28000';
  end if;
  if jsonb_typeof(p_data -> 'items') is distinct from 'array' then
    raise exception 'Plan invalide';
  end if;
  insert into public.plans (id, data, saved_at, updated_at)
  values (p_id, p_data, ts, now())
  on conflict (id) do update
    set data = excluded.data, saved_at = excluded.saved_at, updated_at = now();
  return ts;
end;
$$;
revoke all on function public.save_plan(text, text, jsonb) from public;
grant execute on function public.save_plan(text, text, jsonb) to anon, authenticated;

-- Synchronisation en temps réel entre appareils
do $$
begin
  alter publication supabase_realtime add table public.plans;
exception when duplicate_object then null;
end $$;

-- Code d'édition (relancer seulement cette ligne pour le changer plus tard)
insert into private.edit_codes (id, code_hash)
values (1, extensions.crypt('CHANGE-MOI', extensions.gen_salt('bf')))
on conflict (id) do update set code_hash = excluded.code_hash;
