-- Maria Leal Nails Studio: esquema inicial para Supabase
-- Ejecutar en Supabase SQL Editor después de crear el proyecto.
create extension if not exists pgcrypto;

create table if not exists public.app_admins (
  user_id uuid primary key references auth.users(id) on delete cascade,
  created_at timestamptz not null default now()
);
create table if not exists public.services (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  description text default '',
  price_cop integer not null default 0 check (price_cop >= 0),
  active boolean not null default true,
  created_at timestamptz not null default now()
);
create table if not exists public.photos (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  description text default '',
  storage_path text not null unique,
  created_at timestamptz not null default now()
);
create table if not exists public.promotions (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  description text default '',
  active boolean not null default true,
  created_at timestamptz not null default now()
);
create table if not exists public.posts (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  body text not null default '',
  published boolean not null default false,
  created_at timestamptz not null default now()
);
create table if not exists public.site_settings (
  id integer primary key default 1 check (id=1),
  business_name text not null default 'Maria Leal Nails Studio',
  whatsapp_number text not null default '573104710120',
  updated_at timestamptz not null default now()
);
insert into public.site_settings(id) values(1) on conflict do nothing;

create or replace function public.is_app_admin()
returns boolean language sql stable security definer set search_path=public
as $$ select exists(select 1 from public.app_admins where user_id=auth.uid()); $$;

alter table public.app_admins enable row level security;
alter table public.services enable row level security;
alter table public.photos enable row level security;
alter table public.promotions enable row level security;
alter table public.posts enable row level security;
alter table public.site_settings enable row level security;

create policy "admins read admin list" on public.app_admins for select to authenticated using (public.is_app_admin());
create policy "public read active services" on public.services for select to anon, authenticated using (active or public.is_app_admin());
create policy "admins manage services" on public.services for all to authenticated using (public.is_app_admin()) with check (public.is_app_admin());
create policy "public read photos" on public.photos for select to anon, authenticated using (true);
create policy "admins manage photos" on public.photos for all to authenticated using (public.is_app_admin()) with check (public.is_app_admin());
create policy "public read active promos" on public.promotions for select to anon, authenticated using (active or public.is_app_admin());
create policy "admins manage promos" on public.promotions for all to authenticated using (public.is_app_admin()) with check (public.is_app_admin());
create policy "public read published posts" on public.posts for select to anon, authenticated using (published or public.is_app_admin());
create policy "admins manage posts" on public.posts for all to authenticated using (public.is_app_admin()) with check (public.is_app_admin());
create policy "public read site settings" on public.site_settings for select to anon, authenticated using (true);
create policy "admins update site settings" on public.site_settings for all to authenticated using (public.is_app_admin()) with check (public.is_app_admin());

-- Crear bucket nail-photos como PUBLIC desde Storage > New bucket.
-- Lectura pública de objetos del bucket:
create policy "public read nail photos" on storage.objects for select to anon, authenticated using (bucket_id='nail-photos');
-- Solo administradores autorizados pueden subir/borrar objetos:
create policy "admins upload nail photos" on storage.objects for insert to authenticated with check (bucket_id='nail-photos' and public.is_app_admin());
create policy "admins delete nail photos" on storage.objects for delete to authenticated using (bucket_id='nail-photos' and public.is_app_admin());

-- Después de crear el primer usuario en Authentication, añade su UUID aquí:
-- insert into public.app_admins(user_id) values ('UUID_DEL_USUARIO_ADMIN');
