-- RADIX database foundation
-- Run in Supabase Dashboard > SQL Editor.
-- This sets up per-user notes and learning progress with Row Level Security.
create table if not exists public.study_notes (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  title text not null default 'Untitled note',
  body text not null,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.study_progress (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  activity_type text not null,
  activity_key text not null,
  score integer,
  completed_at timestamptz not null default now()
);

alter table public.study_notes enable row level security;
alter table public.study_progress enable row level security;

drop policy if exists "Users manage own notes" on public.study_notes;
create policy "Users manage own notes" on public.study_notes
for all to authenticated
using (auth.uid() = user_id)
with check (auth.uid() = user_id);

drop policy if exists "Users manage own progress" on public.study_progress;
create policy "Users manage own progress" on public.study_progress
for all to authenticated
using (auth.uid() = user_id)
with check (auth.uid() = user_id);

-- PDF resource storage is intentionally not enabled by default.
-- Before adding teacher/admin uploads:
-- 1. Create a PRIVATE Storage bucket named radix-resources.
-- 2. Assign admin privileges using trusted app_metadata (not user-editable metadata).
-- 3. Add restrictive Storage policies for admins and read policies for authenticated students.
-- Never put a Supabase service_role or secret key in frontend code.
