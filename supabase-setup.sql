-- Vista Daily Manager Check — one-time setup (run in Supabase SQL Editor)
create table if not exists public.daily_checks (
  id           bigint generated always as identity primary key,
  created_at   timestamptz not null default now(),
  store        text not null,
  check_date   date not null,
  shift        text not null check (shift in ('AM','PM')),
  manager      text,
  ok_count     int,
  fix_count    int,
  final_grade  numeric,                 -- shift grade (average of section scores, 1–5)
  data         jsonb not null,          -- answers, fix notes, temperatures, handoff notes
  received_by  text,                    -- next shift manager who signed off
  received_at  timestamptz,
  unique (store, check_date, shift)
);

alter table public.daily_checks enable row level security;

drop policy if exists "daily form can insert" on public.daily_checks;
create policy "daily form can insert" on public.daily_checks
  for insert to anon, authenticated with check (received_by is null);

drop policy if exists "daily form can read" on public.daily_checks;
create policy "daily form can read" on public.daily_checks
  for select to anon, authenticated using (true);

-- The next manager can only fill in the sign-off, once. No other edits from the form.
create or replace function public.ack_handoff(p_id bigint, p_name text)
returns void
language sql
security definer
set search_path = public
as $$
  update public.daily_checks
     set received_by = left(trim(p_name), 80), received_at = now()
   where id = p_id and received_by is null and length(trim(p_name)) > 0;
$$;

revoke all on function public.ack_handoff(bigint, text) from public;
grant execute on function public.ack_handoff(bigint, text) to anon, authenticated;
