create table if not exists public.relay_vaults (
  user_id uuid primary key references auth.users (id) on delete cascade,
  payload jsonb not null check (jsonb_typeof(payload) = 'object'),
  updated_at timestamptz not null default now()
);

alter table public.relay_vaults enable row level security;

revoke all on public.relay_vaults from anon, authenticated;
grant select, insert, update, delete on public.relay_vaults to authenticated;

drop policy if exists "Users can read their Relay vault" on public.relay_vaults;
create policy "Users can read their Relay vault"
  on public.relay_vaults for select
  to authenticated
  using (auth.uid() = user_id);

drop policy if exists "Users can create their Relay vault" on public.relay_vaults;
create policy "Users can create their Relay vault"
  on public.relay_vaults for insert
  to authenticated
  with check (auth.uid() = user_id);

drop policy if exists "Users can update their Relay vault" on public.relay_vaults;
create policy "Users can update their Relay vault"
  on public.relay_vaults for update
  to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

drop policy if exists "Users can delete their Relay vault" on public.relay_vaults;
create policy "Users can delete their Relay vault"
  on public.relay_vaults for delete
  to authenticated
  using (auth.uid() = user_id);
