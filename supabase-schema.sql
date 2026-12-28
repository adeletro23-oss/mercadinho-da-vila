-- Banco de dados do Mercadinho da Vila
create table if not exists public.app_state (
  user_id uuid primary key references auth.users(id) on delete cascade,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);
alter table public.app_state enable row level security;
drop policy if exists "Usuario pode consultar seus dados" on public.app_state;
drop policy if exists "Usuario pode inserir seus dados" on public.app_state;
drop policy if exists "Usuario pode atualizar seus dados" on public.app_state;
drop policy if exists "Usuario pode excluir seus dados" on public.app_state;
create policy "Usuario pode consultar seus dados" on public.app_state for select to authenticated using (auth.uid() = user_id);
create policy "Usuario pode inserir seus dados" on public.app_state for insert to authenticated with check (auth.uid() = user_id);
create policy "Usuario pode atualizar seus dados" on public.app_state for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "Usuario pode excluir seus dados" on public.app_state for delete to authenticated using (auth.uid() = user_id);
