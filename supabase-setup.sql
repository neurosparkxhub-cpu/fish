-- TideLine POS Cloud Sync — Supabase setup
-- Run this once in Supabase Dashboard → SQL Editor

create table if not exists public.pos_cloud (
  shop_id     text primary key,
  payload     text not null,
  revision    bigint not null default 0,
  updated_at  timestamptz not null default now(),
  device      text
);

alter table public.pos_cloud enable row level security;

drop policy if exists "pos_cloud_anon_all" on public.pos_cloud;
create policy "pos_cloud_anon_all"
on public.pos_cloud
for all
to anon
using (true)
with check (true);

grant select, insert, update on public.pos_cloud to anon;

-- Optional: keep only the newest row per shop (already enforced by primary key)
-- Payload is AES-256-GCM encrypted on the device before upload.
