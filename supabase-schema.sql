-- Run in Supabase SQL Editor. Passwords are handled by Supabase Auth, never stored in plain text.
create table if not exists public.profiles (
 id uuid primary key references auth.users(id) on delete cascade,
 full_name text not null,
 phone text,
 created_at timestamptz default now()
);
create table if not exists public.donors (
 id uuid primary key default gen_random_uuid(),
 user_id uuid not null unique references public.profiles(id) on delete cascade,
 blood_group text not null check (blood_group in ('A+','A-','B+','B-','AB+','AB-','O+','O-')),
 city text not null,
 availability text not null default 'Available' check (availability in ('Available','Unavailable')),
 created_at timestamptz default now()
);
create table if not exists public.blood_requests (
 id uuid primary key default gen_random_uuid(),
 requester_id uuid not null references public.profiles(id) on delete cascade,
 patient_name text not null,
 blood_group text not null check (blood_group in ('A+','A-','B+','B-','AB+','AB-','O+','O-')),
 city text not null, hospital text not null,
 units integer not null check (units between 1 and 10),
 urgency text not null, status text not null default 'Open',
 created_at timestamptz default now()
);
create table if not exists public.contact_messages (
 id uuid primary key default gen_random_uuid(),
 sender_id uuid references public.profiles(id) on delete set null,
 sender_email text, message text not null, created_at timestamptz default now()
);
alter table public.profiles enable row level security;
alter table public.donors enable row level security;
alter table public.blood_requests enable row level security;
alter table public.contact_messages enable row level security;
create policy "profile own read" on public.profiles for select to authenticated using(auth.uid()=id);
create policy "profile own update" on public.profiles for update to authenticated using(auth.uid()=id);
create policy "public donor directory" on public.donors for select to anon,authenticated using(true);
create policy "own donor insert" on public.donors for insert to authenticated with check(auth.uid()=user_id);
create policy "own donor update" on public.donors for update to authenticated using(auth.uid()=user_id) with check(auth.uid()=user_id);
create policy "own donor delete" on public.donors for delete to authenticated using(auth.uid()=user_id);
create policy "own request insert" on public.blood_requests for insert to authenticated with check(auth.uid()=requester_id);
create policy "own request read" on public.blood_requests for select to authenticated using(auth.uid()=requester_id);
create policy "own contact insert" on public.contact_messages for insert to authenticated with check(auth.uid()=sender_id);
create or replace function public.handle_new_user() returns trigger language plpgsql security definer set search_path=public as $$
begin
 insert into public.profiles(id,full_name,phone) values(new.id,coalesce(new.raw_user_meta_data->>'full_name','LifeLink user'),new.raw_user_meta_data->>'phone');
 return new;
end; $$;
drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created after insert on auth.users for each row execute procedure public.handle_new_user();
