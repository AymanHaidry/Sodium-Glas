-- Glas folder hierarchy. Apply to the intended Supabase project after reviewing it.
create table if not exists public.folders(
 id uuid primary key default gen_random_uuid(),
 user_id uuid not null references auth.users(id) on delete cascade,
 parent_id uuid null,
 name text not null check(char_length(name) between 1 and 100),
 created_at timestamptz not null default now(),
 updated_at timestamptz not null default now(),
 constraint folders_id_user_unique unique(id,user_id),
 constraint folders_parent_owner_fk foreign key(parent_id,user_id) references public.folders(id,user_id) on delete cascade
);
create index if not exists folders_user_parent_idx on public.folders(user_id,parent_id);
alter table public.folders enable row level security;
drop policy if exists "Users manage their folders" on public.folders;
create policy "Users manage their folders" on public.folders for all to authenticated using((select auth.uid())=user_id) with check((select auth.uid())=user_id);
grant select,insert,update,delete on public.folders to authenticated;
