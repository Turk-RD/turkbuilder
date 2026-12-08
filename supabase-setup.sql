-- TurkBuilder: run this once in Supabase → SQL Editor → New query → Run.
-- It creates the two tables the app uses and lets the app read and write them.

create table if not exists public.logs (
  id   text primary key,
  who  text not null,
  t    bigint not null,
  data jsonb not null
);
create index if not exists logs_t_idx on public.logs (t desc);

create table if not exists public.program (
  id      text primary key,
  updated bigint,
  data    jsonb not null
);

alter table public.logs    enable row level security;
alter table public.program enable row level security;

drop policy if exists "turkbuilder open" on public.logs;
drop policy if exists "turkbuilder open" on public.program;
create policy "turkbuilder open" on public.logs    for all to anon using (true) with check (true);
create policy "turkbuilder open" on public.program for all to anon using (true) with check (true);

grant select, insert, update, delete on public.logs, public.program to anon;
