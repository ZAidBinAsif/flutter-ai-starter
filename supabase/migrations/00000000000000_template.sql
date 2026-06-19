-- Template migration. Rename with `supabase migration new <name>`.

create table public.example_items (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null references auth.users(id) on delete cascade,
  title text not null,
  created_at timestamptz not null default now()
);

alter table public.example_items enable row level security;

create policy "owners can read their example items"
on public.example_items
for select
to authenticated
using (owner_id = auth.uid());

create policy "owners can insert their example items"
on public.example_items
for insert
to authenticated
with check (owner_id = auth.uid());

create policy "owners can update their example items"
on public.example_items
for update
to authenticated
using (owner_id = auth.uid())
with check (owner_id = auth.uid());

create policy "owners can delete their example items"
on public.example_items
for delete
to authenticated
using (owner_id = auth.uid());
