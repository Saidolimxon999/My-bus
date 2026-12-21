-- My Bus realtime backend schema (Supabase / PostgreSQL)
create extension if not exists pgcrypto;

create table if not exists public.buses (
  id uuid primary key default gen_random_uuid(),
  bus_number text not null unique,
  route_name text not null default '',
  driver_user_id uuid references auth.users(id) on delete set null,
  latitude double precision,
  longitude double precision,
  heading double precision,
  speed_kmh double precision,
  gps_updated_at timestamptz,
  is_active boolean not null default false,
  created_at timestamptz not null default now(),
  constraint valid_lat check (latitude is null or latitude between -90 and 90),
  constraint valid_lng check (longitude is null or longitude between -180 and 180)
);

create table if not exists public.stops (
  id uuid primary key default gen_random_uuid(),
  stop_name text not null,
  latitude double precision,
  longitude double precision,
  created_at timestamptz not null default now()
);

create table if not exists public.passenger_requests (
  id uuid primary key default gen_random_uuid(),
  stop_id uuid references public.stops(id) on delete set null,
  stop_name text not null,
  bus_number text not null,
  people_count integer not null check (people_count between 1 and 50),
  status text not null default 'waiting' check (status in ('waiting','seen','arrived','cancelled')),
  passenger_user_id uuid references auth.users(id) on delete set null,
  created_at timestamptz not null default now(),
  expires_at timestamptz not null default (now() + interval '30 minutes')
);

alter table public.buses enable row level security;
alter table public.stops enable row level security;
alter table public.passenger_requests enable row level security;

-- Public read access to active bus positions and public stop directory.
create policy "Anyone can read active buses" on public.buses
for select using (is_active = true);
create policy "Anyone can read stops" on public.stops
for select using (true);

-- Passenger requests: authenticated users can create and read only their own.
create policy "Passengers create own requests" on public.passenger_requests
for insert to authenticated
with check (auth.uid() = passenger_user_id);
create policy "Passengers read own requests" on public.passenger_requests
for select to authenticated
using (auth.uid() = passenger_user_id);

-- IMPORTANT:
-- Driver GPS writes and driver access to requests must be granted only after
-- implementing verified driver-to-bus assignments and server-side role checks.
-- Never expose the service_role key in browser code.
-- Enable Realtime for buses and passenger_requests in Supabase Dashboard.
