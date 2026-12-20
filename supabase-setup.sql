-- Run this in Supabase Dashboard → SQL Editor.
-- The browser uses only the anon/publishable key. Never put service_role here.

create table if not exists public.wagner_records (
  id uuid primary key,
  user_id uuid not null references auth.users(id) on delete cascade,
  patient_name text not null,
  medical_record_no text not null,
  collected_at timestamptz not null,
  grade smallint not null check (grade between 0 and 5),
  grade_name text not null,
  reason text not null,
  indicators jsonb not null default '{}'::jsonb,
  details jsonb not null default '{}'::jsonb,
  photo_paths text[] not null default '{}',
  created_at timestamptz not null default now()
);

alter table public.wagner_records enable row level security;
drop policy if exists "Users manage their own Wagner records" on public.wagner_records;
create policy "Users manage their own Wagner records"
  on public.wagner_records for all to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('wagner-foot-photos', 'wagner-foot-photos', false, 10485760, array['image/jpeg','image/png','image/webp','image/heic','image/heif'])
on conflict (id) do update set public = false, file_size_limit = 10485760;

drop policy if exists "Users upload their own Wagner photos" on storage.objects;
create policy "Users upload their own Wagner photos"
  on storage.objects for insert to authenticated
  with check (bucket_id = 'wagner-foot-photos' and (storage.foldername(name))[1] = auth.uid()::text);

drop policy if exists "Users read their own Wagner photos" on storage.objects;
create policy "Users read their own Wagner photos"
  on storage.objects for select to authenticated
  using (bucket_id = 'wagner-foot-photos' and (storage.foldername(name))[1] = auth.uid()::text);

drop policy if exists "Users delete their own Wagner photos" on storage.objects;
create policy "Users delete their own Wagner photos"
  on storage.objects for delete to authenticated
  using (bucket_id = 'wagner-foot-photos' and (storage.foldername(name))[1] = auth.uid()::text);
