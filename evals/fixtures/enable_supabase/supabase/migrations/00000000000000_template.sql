-- Enable RLS in the same migration that creates the table.
create table public.example_items (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null references auth.users(id),
  title text not null
);

alter table public.example_items enable row level security;
