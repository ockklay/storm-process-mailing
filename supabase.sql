-- Table de sauvegarde de Storm process mailing (une ligne par utilisateur)
create table if not exists public.storm_mail_state (
  user_id uuid primary key references auth.users(id) on delete cascade,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);
alter table public.storm_mail_state enable row level security;
create policy "storm_mail_state_select_own" on public.storm_mail_state for select using (auth.uid() = user_id);
create policy "storm_mail_state_insert_own" on public.storm_mail_state for insert with check (auth.uid() = user_id);
create policy "storm_mail_state_update_own" on public.storm_mail_state for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "storm_mail_state_delete_own" on public.storm_mail_state for delete using (auth.uid() = user_id);

-- Droits d'accès pour les utilisateurs connectés (les règles RLS ci-dessus limitent chacun à sa ligne)
grant usage on schema public to authenticated;
grant select, insert, update, delete on public.storm_mail_state to authenticated;
