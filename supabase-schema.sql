-- Mercadinho da Vila: estrutura inicial para guardar o estado do aplicativo.
-- Execute este SQL no SQL Editor do projeto Supabase depois de criar o projeto.
-- A integração do HTML com esta tabela será configurada na próxima etapa.

create table if not exists public.app_state (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null references auth.users(id) on delete cascade,
  store_name text not null default 'Mercadinho da Vila',
  state jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now(),
  constraint app_state_one_row_per_owner unique (owner_id)
);

alter table public.app_state enable row level security;

create policy "Cada usuário acessa somente seus próprios dados"
on public.app_state
for all
to authenticated
using (auth.uid() = owner_id)
with check (auth.uid() = owner_id);

create index if not exists app_state_owner_id_idx on public.app_state(owner_id);
