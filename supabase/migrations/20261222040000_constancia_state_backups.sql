-- Cópias completas do histórico guardadas antes de uma poda ou outra
-- operação feita direto no banco. Só leitura para o dono; gravação apenas
-- pelo banco (postgres/service_role). Nunca limpar para ganhar espaço.
create table if not exists public.constancia_state_backups(
 id bigint generated always as identity primary key,
 user_id uuid not null references auth.users(id) on delete cascade,
 reason text not null,
 revision bigint,
 state jsonb not null,
 created_at timestamptz not null default now()
);
alter table public.constancia_state_backups enable row level security;
revoke all on public.constancia_state_backups from anon, authenticated;
grant select on public.constancia_state_backups to authenticated;
drop policy if exists "owner reads backups" on public.constancia_state_backups;
create policy "owner reads backups" on public.constancia_state_backups for select to authenticated using (user_id = auth.uid());
