-- TravelVoice Database Schema
-- Run this in your Supabase SQL editor

-- Enable UUID extension
create extension if not exists "uuid-ossp";

-- Destinations table
create table if not exists destinations (
  id uuid default uuid_generate_v4() primary key,
  name text not null,
  state text,
  country text default 'India',
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

-- Experiences table
create table if not exists experiences (
  id uuid default uuid_generate_v4() primary key,
  destination_id uuid references destinations(id) on delete set null,
  destination_name text not null,
  travel_date date,
  country text default 'India',
  city_state text,
  travel_type text,
  travel_companions text[] default '{}',
  story text not null,
  problems_faced text[] default '{}',
  biggest_difficulty text,
  how_solved text,
  wish_knew_before text,
  needed_but_couldnt_find text[] default '{}',
  made_journey_easier text,
  rating smallint check (rating >= 1 and rating <= 5),
  would_revisit text check (would_revisit in ('yes', 'maybe', 'no')),
  is_public boolean default true,
  is_anonymous boolean default false,
  display_name text,
  is_demo boolean default false,
  useful_yes integer default 0,
  useful_no integer default 0,
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

-- Interview requests table (PRIVATE — never exposed publicly)
create table if not exists interview_requests (
  id uuid default uuid_generate_v4() primary key,
  experience_id uuid references experiences(id) on delete cascade,
  name text not null,
  email text not null,
  phone text,
  contacted boolean default false,
  notes text,
  created_at timestamptz default now()
);

-- Enable Row Level Security
alter table experiences enable row level security;
alter table destinations enable row level security;
alter table interview_requests enable row level security;

-- Public can read public experiences
create policy "Public experiences are readable" on experiences
  for select using (is_public = true);

-- Anyone can insert an experience
create policy "Anyone can submit experience" on experiences
  for insert with check (true);

-- Public can read destinations
create policy "Destinations are public" on destinations
  for select using (true);

-- Only authenticated users (admins) can read interview requests
create policy "Only admins can read interview requests" on interview_requests
  for select using (auth.role() = 'authenticated');

-- Anyone can insert interview requests
create policy "Anyone can submit interview request" on interview_requests
  for insert with check (true);

-- Indexes
create index if not exists idx_experiences_destination_name on experiences(destination_name);
create index if not exists idx_experiences_is_public on experiences(is_public);
create index if not exists idx_experiences_created_at on experiences(created_at desc);
