create table if not exists public.enquiries (
  id bigint generated always as identity primary key,
  enquiry_id text not null unique,
  name text not null,
  phone text not null,
  email text not null,
  service text not null,
  location text not null,
  description text not null,
  created_at timestamptz not null default now()
);

alter table public.enquiries enable row level security;

-- The backend validates every request before inserting with the publishable key.
-- Public reads and deletes are intentionally denied.
create policy "Allow public enquiry inserts"
on public.enquiries
for insert
to anon, authenticated
with check (true);
