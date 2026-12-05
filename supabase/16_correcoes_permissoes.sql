-- Correções de permissão. Rode no SQL Editor do Supabase (pode repetir).

-- 1) O servidor (service_role) não tinha acesso às tabelas criadas depois do script 13
--    (regras_escala e indisponibilidades). Sem acesso, a geração de escala lia "nenhuma indisponibilidade".
grant usage on schema louvor to service_role;
grant all on all tables in schema louvor to service_role;
alter default privileges in schema louvor grant all on tables to service_role;

-- 2) Equipe de som enxerga todos os cultos, escalas e repertórios (somente leitura).
create or replace function louvor.eh_som() returns boolean
language sql stable security definer set search_path = '' as $$
  select exists (select 1 from louvor.membros where user_id = auth.uid() and som)
$$;
revoke all on function louvor.eh_som() from public, anon;
grant execute on function louvor.eh_som() to authenticated;

drop policy if exists leitura on louvor.cultos;
create policy leitura on louvor.cultos for select to authenticated
  using (louvor.eh_lider() or louvor.eh_som() or louvor.escalado(id));

drop policy if exists leitura on louvor.escala;
create policy leitura on louvor.escala for select to authenticated
  using (louvor.eh_lider() or louvor.eh_som() or louvor.escalado(culto_id));

drop policy if exists leitura on louvor.repertorio;
create policy leitura on louvor.repertorio for select to authenticated
  using (louvor.eh_lider() or louvor.eh_som() or louvor.escalado(culto_id));

notify pgrst, 'reload schema';
