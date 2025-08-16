-- Supabase migration: Create tables for PDF SaaS app

create table if not exists users (
  id uuid primary key default gen_random_uuid(),
  email text unique not null,
  created_at timestamp with time zone default now()
);

create table if not exists pdfs (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references users(id) on delete cascade,
  name text not null,
  url text not null,
  uploaded_at timestamp with time zone default now()
);

create table if not exists notes (
  id uuid primary key default gen_random_uuid(),
  pdf_id uuid references pdfs(id) on delete cascade,
  user_id uuid references users(id) on delete cascade,
  content text not null,
  created_at timestamp with time zone default now()
);

create table if not exists highlights (
  id uuid primary key default gen_random_uuid(),
  pdf_id uuid references pdfs(id) on delete cascade,
  user_id uuid references users(id) on delete cascade,
  topic text not null,
  created_at timestamp with time zone default now()
);
