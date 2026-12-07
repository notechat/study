-- Run once in your existing StudyDuo database. Does not remove existing data.
create table if not exists public.sticky_notes (
 id uuid primary key default gen_random_uuid(),
 user_id uuid not null references public.profiles(id),
 body text not null check (char_length(btrim(body)) between 1 and 1000),
 color text not null default 'lavender' check (color in ('lavender','pink','yellow','mint')),
 created_at timestamptz not null default now()
);
alter table public.sticky_notes enable row level security;
revoke all on public.sticky_notes from anon, authenticated;
grant select, insert, delete on public.sticky_notes to authenticated;
drop policy if exists notes_read on public.sticky_notes;
create policy notes_read on public.sticky_notes for select to authenticated using (public.is_member());
drop policy if exists notes_add on public.sticky_notes;
create policy notes_add on public.sticky_notes for insert to authenticated with check (public.is_member() and user_id=auth.uid());
drop policy if exists notes_delete on public.sticky_notes;
create policy notes_delete on public.sticky_notes for delete to authenticated using (public.is_member() and user_id=auth.uid());
do $$ begin
 if not exists (select 1 from pg_publication_tables where pubname='supabase_realtime' and schemaname='public' and tablename='sticky_notes') then
 alter publication supabase_realtime add table public.sticky_notes;
 end if;
end $$;
