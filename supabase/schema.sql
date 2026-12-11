-- 東西在哪：Supabase 資料庫設定
-- 用法：Supabase 專案 → SQL Editor → New query → 貼上整份 → Run（可重複執行）

-- 1. 共享空間（一個家 = 一個空間）
create table if not exists public.spaces (
  id uuid primary key default gen_random_uuid(),
  name text not null default '我的家',
  join_code text unique not null default upper(substr(replace(gen_random_uuid()::text, '-', ''), 1, 12)),
  created_by uuid not null default auth.uid(),
  created_at timestamptz not null default now()
);

-- 2. 成員
create table if not exists public.members (
  space_id uuid not null references public.spaces on delete cascade,
  user_id uuid not null default auth.uid(),
  joined_at timestamptz not null default now(),
  primary key (space_id, user_id)
);

-- 3. 資料（房間、容器、物品都存在這裡，用 kind 區分）
create table if not exists public.nodes (
  space_id uuid not null references public.spaces on delete cascade,
  id text not null,
  kind text not null check (kind in ('room', 'container', 'item')),
  data jsonb not null,
  deleted boolean not null default false,
  client text,
  updated_at timestamptz not null default now(),
  primary key (space_id, id)
);
create index if not exists nodes_space_idx on public.nodes (space_id);

-- 是否為空間成員（給權限規則用）
create or replace function public.is_member(s uuid)
returns boolean language sql security definer stable set search_path = public as $$
  select exists (select 1 from public.members where space_id = s and user_id = auth.uid());
$$;

-- 建立空間（同時把自己加入成員）
create or replace function public.create_space(p_name text)
returns public.spaces language plpgsql security definer set search_path = public as $$
declare s public.spaces;
begin
  if auth.uid() is null then raise exception 'not signed in'; end if;
  insert into public.spaces (name, created_by)
    values (coalesce(nullif(trim(p_name), ''), '我的家'), auth.uid())
    returning * into s;
  insert into public.members (space_id, user_id) values (s.id, auth.uid());
  return s;
end $$;

-- 用邀請碼加入空間
create or replace function public.join_space(p_code text)
returns public.spaces language plpgsql security definer set search_path = public as $$
declare s public.spaces;
begin
  if auth.uid() is null then raise exception 'not signed in'; end if;
  select * into s from public.spaces where join_code = upper(trim(p_code));
  if s.id is null then raise exception 'invalid code'; end if;
  insert into public.members (space_id, user_id) values (s.id, auth.uid()) on conflict do nothing;
  return s;
end $$;

-- 權限規則（Row Level Security）：只有成員能讀寫該空間
alter table public.spaces enable row level security;
alter table public.members enable row level security;
alter table public.nodes enable row level security;

drop policy if exists "members read space" on public.spaces;
create policy "members read space" on public.spaces for select to authenticated using (public.is_member(id));
drop policy if exists "members rename space" on public.spaces;
create policy "members rename space" on public.spaces for update to authenticated using (public.is_member(id));

drop policy if exists "members see members" on public.members;
create policy "members see members" on public.members for select to authenticated using (public.is_member(space_id));
drop policy if exists "leave space" on public.members;
create policy "leave space" on public.members for delete to authenticated using (user_id = auth.uid());

drop policy if exists "members use nodes" on public.nodes;
create policy "members use nodes" on public.nodes for all to authenticated
  using (public.is_member(space_id)) with check (public.is_member(space_id));

-- 即時同步
do $$ begin
  alter publication supabase_realtime add table public.nodes;
exception when duplicate_object then null; end $$;

-- 照片（私有 bucket，路徑為 <space_id>/<檔名>）
insert into storage.buckets (id, name, public) values ('photos', 'photos', false)
  on conflict (id) do nothing;

drop policy if exists "members read photos" on storage.objects;
create policy "members read photos" on storage.objects for select to authenticated
  using (bucket_id = 'photos' and public.is_member(((storage.foldername(name))[1])::uuid));
drop policy if exists "members upload photos" on storage.objects;
create policy "members upload photos" on storage.objects for insert to authenticated
  with check (bucket_id = 'photos' and public.is_member(((storage.foldername(name))[1])::uuid));
drop policy if exists "members delete photos" on storage.objects;
create policy "members delete photos" on storage.objects for delete to authenticated
  using (bucket_id = 'photos' and public.is_member(((storage.foldername(name))[1])::uuid));
