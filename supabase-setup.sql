-- ============================================================
-- Bima Finance: setup database Supabase
-- Jalankan SEKALI di Supabase -> SQL Editor -> New query -> Run
-- ============================================================

-- 1) Tabel data utama: 1 baris per akun, berisi seluruh data aplikasi
create table if not exists public.bima_state (
  user_id    uuid primary key default auth.uid() references auth.users(id) on delete cascade,
  data       jsonb       not null,
  version    bigint      not null default 1,
  updated_at timestamptz not null default now(),
  device     text
);

-- 2) Riwayat versi (cadangan otomatis di server, maksimal 1 per jam, simpan 100 terakhir)
create table if not exists public.bima_history (
  id       bigserial primary key,
  user_id  uuid        not null references auth.users(id) on delete cascade,
  data     jsonb       not null,
  version  bigint,
  device   text,
  saved_at timestamptz not null default now()
);
create index if not exists bima_history_user_idx on public.bima_history (user_id, id desc);

-- 3) Keamanan: setiap akun HANYA bisa membaca/mengubah datanya sendiri
alter table public.bima_state   enable row level security;
alter table public.bima_history enable row level security;

drop policy if exists "bima_state_select" on public.bima_state;
drop policy if exists "bima_state_insert" on public.bima_state;
drop policy if exists "bima_state_update" on public.bima_state;
drop policy if exists "bima_history_select" on public.bima_history;

create policy "bima_state_select" on public.bima_state
  for select to authenticated using ((select auth.uid()) = user_id);
create policy "bima_state_insert" on public.bima_state
  for insert to authenticated with check ((select auth.uid()) = user_id);
create policy "bima_state_update" on public.bima_state
  for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
create policy "bima_history_select" on public.bima_history
  for select to authenticated using ((select auth.uid()) = user_id);

-- 4) Simpan versi lama otomatis setiap kali data diperbarui
create or replace function public.bima_keep_history()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  if not exists (
    select 1 from public.bima_history
    where user_id = old.user_id and saved_at > now() - interval '1 hour'
  ) then
    insert into public.bima_history (user_id, data, version, device)
    values (old.user_id, old.data, old.version, old.device);
    delete from public.bima_history
    where user_id = old.user_id
      and id not in (
        select id from public.bima_history
        where user_id = old.user_id
        order by id desc
        limit 100
      );
  end if;
  return new;
end;
$$;

drop trigger if exists bima_state_history on public.bima_state;
create trigger bima_state_history
  before update on public.bima_state
  for each row execute function public.bima_keep_history();
