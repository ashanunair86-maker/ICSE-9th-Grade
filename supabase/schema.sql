-- ============================================================
--  ICSE Learn — Fresh Schema
--  Run this FIRST in Supabase SQL Editor
-- ============================================================

create extension if not exists "uuid-ossp";

-- Profiles
create table if not exists public.profiles (
  id         uuid primary key references auth.users(id) on delete cascade,
  name       text not null default 'Student',
  phone      text not null default '',
  created_at timestamptz default now()
);

-- Subjects
create table if not exists public.subjects (
  id          uuid primary key default uuid_generate_v4(),
  slug        text unique not null,
  title       text not null,
  emoji       text not null,
  order_index int default 0
);

insert into public.subjects (slug, title, emoji, order_index) values
  ('maths',     'Mathematics', '📐', 1),
  ('physics',   'Physics',     '⚡', 2),
  ('chemistry', 'Chemistry',   '🧪', 3),
  ('biology',   'Biology',     '🌱', 4)
on conflict (slug) do nothing;

-- Chapters
create table if not exists public.chapters (
  id          uuid primary key default uuid_generate_v4(),
  subject     text not null,
  quarter     text not null default 'Q1',
  title       text not null,
  description text not null default '',
  order_index int default 0
);

-- Lessons
create table if not exists public.lessons (
  id             uuid primary key default uuid_generate_v4(),
  chapter_id     uuid references public.chapters(id) on delete cascade,
  title          text not null,
  quarter        text not null default 'Q1',
  order_index    int default 0,
  real_life_hook text not null default '',
  explanation    text not null default '',
  example        text not null default '',
  key_points     jsonb default '[]',
  smart_tricks   jsonb default '[]',
  gk_questions   jsonb default '[]',
  created_at     timestamptz default now()
);

-- Questions
create table if not exists public.questions (
  id            uuid primary key default uuid_generate_v4(),
  lesson_id     uuid references public.lessons(id) on delete cascade,
  text          text not null,
  hook          text not null default '',
  options       jsonb not null,
  correct_index int not null,
  explanation   text not null,
  difficulty    int not null check (difficulty between 1 and 5),
  xp            int not null default 10,
  order_index   int default 0
);

-- Progress
create table if not exists public.progress (
  id                         uuid primary key default uuid_generate_v4(),
  user_id                    uuid references public.profiles(id) on delete cascade,
  lesson_id                  uuid references public.lessons(id) on delete cascade,
  completed                  boolean default false,
  score                      int default 0,
  max_score                  int default 0,
  highest_difficulty_reached int default 1,
  completed_at               timestamptz,
  unique(user_id, lesson_id)
);

-- Streaks
create table if not exists public.streaks (
  user_id             uuid primary key references public.profiles(id) on delete cascade,
  current_streak      int default 0,
  longest_streak      int default 0,
  last_completed_date date
);

-- Daily tasks
create table if not exists public.daily_tasks (
  id        uuid primary key default uuid_generate_v4(),
  user_id   uuid references public.profiles(id) on delete cascade,
  lesson_id uuid references public.lessons(id) on delete cascade,
  date      date not null,
  completed boolean default false,
  unique(user_id, lesson_id, date)
);

-- ── Row Level Security ────────────────────────────────────────
alter table public.profiles    enable row level security;
alter table public.progress    enable row level security;
alter table public.streaks     enable row level security;
alter table public.daily_tasks enable row level security;

-- Drop existing policies if any (safe re-run)
drop policy if exists "own profile"      on public.profiles;
drop policy if exists "own progress"     on public.progress;
drop policy if exists "own streak"       on public.streaks;
drop policy if exists "own daily_tasks"  on public.daily_tasks;
drop policy if exists "public subjects"  on public.subjects;
drop policy if exists "public chapters"  on public.chapters;
drop policy if exists "public lessons"   on public.lessons;
drop policy if exists "public questions" on public.questions;

create policy "own profile"      on public.profiles    for all using (auth.uid() = id);
create policy "own progress"     on public.progress    for all using (auth.uid() = user_id);
create policy "own streak"       on public.streaks     for all using (auth.uid() = user_id);
create policy "own daily_tasks"  on public.daily_tasks for all using (auth.uid() = user_id);
create policy "public subjects"  on public.subjects    for select using (true);
create policy "public chapters"  on public.chapters    for select using (true);
create policy "public lessons"   on public.lessons     for select using (true);
create policy "public questions" on public.questions   for select using (true);

-- ── Streak update function ────────────────────────────────────
create or replace function public.update_streak(p_user_id uuid)
returns void language plpgsql as $$
declare
  v_last    date;
  v_today   date := current_date;
  v_current int;
  v_longest int;
begin
  select last_completed_date, current_streak, longest_streak
    into v_last, v_current, v_longest
    from public.streaks where user_id = p_user_id;

  if v_last is null or v_last < v_today - interval '1 day' then
    update public.streaks
      set current_streak = 1,
          longest_streak = greatest(1, v_longest),
          last_completed_date = v_today
      where user_id = p_user_id;
  elsif v_last = v_today - interval '1 day' then
    update public.streaks
      set current_streak = v_current + 1,
          longest_streak = greatest(v_current + 1, v_longest),
          last_completed_date = v_today
      where user_id = p_user_id;
  end if;
end;
$$;

-- ── Auto-create profile on phone signup ──────────────────────
create or replace function public.handle_new_user()
returns trigger language plpgsql security definer as $$
begin
  insert into public.profiles (id, name, phone)
  values (
    new.id,
    'Student',
    coalesce(new.phone, '')
  )
  on conflict (id) do nothing;

  insert into public.streaks (user_id, current_streak, longest_streak)
  values (new.id, 0, 0)
  on conflict (user_id) do nothing;

  return new;
end;
$$;

drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created
  after insert on auth.users
  for each row execute procedure public.handle_new_user();
