-- Gather room persistence. Run in the Supabase SQL editor for a dedicated project.
-- This deliberately stores room codes, names, and game scores only; no accounts needed.
create table if not exists public.gather_rooms (
  code text primary key check (code ~ '^[A-Z0-9]{6}$'),
  host_id text not null,
  round integer not null default 1 check (round between 1 and 12),
  rounds integer not null default 3 check (rounds between 1 and 12),
  status text not null default 'waiting' check (status in ('waiting','playing','finished')),
  players jsonb not null default '[]'::jsonb check (jsonb_typeof(players) = 'array'),
  updated_at timestamptz not null default now(),
  created_at timestamptz not null default now()
);

alter table public.gather_rooms enable row level security;
grant select, insert, update on public.gather_rooms to anon, authenticated;

drop policy if exists "Anyone can read a room by code" on public.gather_rooms;
create policy "Anyone can read a room by code"
  on public.gather_rooms for select to anon, authenticated using (true);
drop policy if exists "Players can create a room" on public.gather_rooms;
create policy "Players can create a room"
  on public.gather_rooms for insert to anon, authenticated with check (true);
drop policy if exists "Players can update room state" on public.gather_rooms;
create policy "Players can update room state"
  on public.gather_rooms for update to anon, authenticated using (true) with check (true);

alter table public.gather_rooms replica identity full;
do $$ begin
  alter publication supabase_realtime add table public.gather_rooms;
exception when duplicate_object then null;
end $$;
