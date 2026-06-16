-- Fikra MVP — initial schema, RLS, and helper functions.
-- Run this against your Supabase project (SQL editor or `supabase db push`).

create extension if not exists "pgcrypto";

-- ---------------------------------------------------------------------------
-- cards — the idea cards (readable by all authenticated users)
-- ---------------------------------------------------------------------------
create table if not exists public.cards (
  id            uuid primary key default gen_random_uuid(),
  topic         text not null,
  teaser        jsonb not null,        -- { "ary": "...", "ar": "...", "fr": "...", "en": "..." }
  reveal        jsonb not null,        -- same per-locale shape
  guess_type    text not null check (guess_type in ('number', 'multiple_choice', 'reveal_only')),
  guess_options jsonb,                 -- multiple_choice: { "ary": ["..."], ... }
  guess_answer  text,                  -- correct answer for number / multiple_choice
  source        text,
  created_at    timestamptz not null default now()
);

-- ---------------------------------------------------------------------------
-- profiles — extends auth.users
-- ---------------------------------------------------------------------------
create table if not exists public.profiles (
  id               uuid primary key references auth.users (id) on delete cascade,
  display_name     text,
  locale           text not null default 'ary',
  streak_count     int not null default 0,
  last_active_date date,
  created_at       timestamptz not null default now()
);

-- ---------------------------------------------------------------------------
-- interactions — engagement log (the data that validates the hypothesis)
-- ---------------------------------------------------------------------------
create table if not exists public.interactions (
  id          uuid primary key default gen_random_uuid(),
  user_id     uuid not null references public.profiles (id) on delete cascade,
  card_id     uuid not null references public.cards (id) on delete cascade,
  action      text not null check (action in ('viewed', 'guessed', 'revealed', 'voted_useful', 'voted_inspiring')),
  guess_value text,
  created_at  timestamptz not null default now()
);

create index if not exists interactions_user_idx on public.interactions (user_id);
create index if not exists interactions_card_idx on public.interactions (card_id);
create index if not exists interactions_created_idx on public.interactions (created_at);

-- ---------------------------------------------------------------------------
-- Row Level Security
-- ---------------------------------------------------------------------------
alter table public.cards enable row level security;
alter table public.profiles enable row level security;
alter table public.interactions enable row level security;

-- cards: readable by any authenticated user; no client writes.
drop policy if exists "cards_read_authenticated" on public.cards;
create policy "cards_read_authenticated"
  on public.cards for select
  to authenticated
  using (true);

-- profiles: users can only read/write their own row.
drop policy if exists "profiles_select_own" on public.profiles;
create policy "profiles_select_own"
  on public.profiles for select
  to authenticated
  using (auth.uid() = id);

drop policy if exists "profiles_insert_own" on public.profiles;
create policy "profiles_insert_own"
  on public.profiles for insert
  to authenticated
  with check (auth.uid() = id);

drop policy if exists "profiles_update_own" on public.profiles;
create policy "profiles_update_own"
  on public.profiles for update
  to authenticated
  using (auth.uid() = id)
  with check (auth.uid() = id);

-- interactions: users can only read/write their own.
drop policy if exists "interactions_select_own" on public.interactions;
create policy "interactions_select_own"
  on public.interactions for select
  to authenticated
  using (auth.uid() = user_id);

drop policy if exists "interactions_insert_own" on public.interactions;
create policy "interactions_insert_own"
  on public.interactions for insert
  to authenticated
  with check (auth.uid() = user_id);

-- ---------------------------------------------------------------------------
-- Auto-create a profile row on signup
-- ---------------------------------------------------------------------------
create or replace function public.handle_new_user()
returns trigger
language plpgsql
security definer
set search_path = public
as $$
begin
  insert into public.profiles (id, display_name)
  values (new.id, split_part(new.email, '@', 1))
  on conflict (id) do nothing;
  return new;
end;
$$;

drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created
  after insert on auth.users
  for each row execute function public.handle_new_user();

-- ---------------------------------------------------------------------------
-- log_interaction — atomically records an interaction AND updates the streak.
-- Streak rule: on the first interaction of a calendar day,
--   - last_active_date == yesterday  -> streak += 1
--   - last_active_date <  yesterday  -> streak  = 1 (reset)
--   - last_active_date == today      -> unchanged
-- Returns the user's current streak_count.
-- ---------------------------------------------------------------------------
create or replace function public.log_interaction(
  p_card_id    uuid,
  p_action     text,
  p_guess_value text default null
)
returns int
language plpgsql
security definer
set search_path = public
as $$
declare
  v_uid   uuid := auth.uid();
  v_last  date;
  v_today date := (now() at time zone 'utc')::date;
  v_streak int;
begin
  if v_uid is null then
    raise exception 'not authenticated';
  end if;

  -- Record the interaction.
  insert into public.interactions (user_id, card_id, action, guess_value)
  values (v_uid, p_card_id, p_action, p_guess_value);

  -- Update streak only once per day (on the first interaction of the day).
  select last_active_date, streak_count
    into v_last, v_streak
  from public.profiles
  where id = v_uid
  for update;

  if v_last is distinct from v_today then
    if v_last = v_today - 1 then
      v_streak := coalesce(v_streak, 0) + 1;
    else
      v_streak := 1;
    end if;

    update public.profiles
      set streak_count = v_streak,
          last_active_date = v_today
    where id = v_uid;
  end if;

  return v_streak;
end;
$$;

grant execute on function public.log_interaction(uuid, text, text) to authenticated;
