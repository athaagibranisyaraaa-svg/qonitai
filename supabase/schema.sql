-- 1. Tabel PROFILES
create table public.profiles (
  id uuid primary key,
  username text unique,
  is_admin boolean default false,
  created_at timestamptz default now()
);

-- 2. Trigger auto-create profile
create or replace function handle_new_user() ...

-- 3. Tabel CHAT_HISTORY (sinkron multi-device)
create table public.chat_history (
  id bigint primary key,
  user_id uuid,
  source text ('coding'|'guru'),
  role text ('user'|'ai'),
  message text,
  created_at timestamptz
);

-- 4. Tabel ANNOUNCEMENTS (broadcast)
create table public.announcements (
  id bigint primary key,
  message text,
  type text ('info'|'warning'|'success'),
  active boolean,
  created_by uuid,
  created_at timestamptz
);

-- 5. RLS policies (keamanan)
--    - profiles: semua bisa baca, admin bisa baca semua
--    - chat_history: user cuma bisa lihat milik sendiri, admin bisa lihat semua
--    - announcements: semua bisa baca, cuma admin yang bisa insert/update/delete

-- 6. Realtime publication
alter publication supabase_realtime add table announcements; 