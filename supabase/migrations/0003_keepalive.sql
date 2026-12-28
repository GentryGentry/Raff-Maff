-- Raff Maff – keepalive.
-- Liten tabell som GitHub Action läser varje dag så att Supabase (gratisplanen) inte pausas av inaktivitet.
-- Innehåller ingen persondata. anon får ENDAST läsa; ingen skrivrättighet delas ut.
-- Idempotent: går att köra flera gånger.

create table if not exists public.keepalive (
  id int primary key,
  note text not null default 'keepalive'
);

insert into public.keepalive (id) values (1) on conflict (id) do nothing;

alter table public.keepalive enable row level security;

drop policy if exists "anon read keepalive" on public.keepalive;
create policy "anon read keepalive" on public.keepalive for select to anon using (true);

revoke all on public.keepalive from anon, authenticated;
grant select on public.keepalive to anon;
