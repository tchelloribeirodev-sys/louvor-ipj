-- Visibilidade dos cultos no banco (RLS). Rode no SQL Editor do Supabase. Pode rodar mais de uma vez.
-- Líder: vê tudo. Demais membros: só os cultos em que estão escalados,
-- com a escala e o repertório desses cultos. Músicas e membros continuam visíveis a todos.
-- A gravação continua só para líderes (políticas escrita_lider do schema.sql).

-- A pessoa logada está escalada neste culto?
-- security definer: lê a escala sem passar pela RLS (evita recursão na política da própria escala).
create or replace function louvor.escalado(p_culto uuid) returns boolean
language sql stable security definer set search_path = '' as $$
  select exists (
    select 1 from louvor.escala e
    join louvor.membros m on m.id = e.membro_id
    where e.culto_id = p_culto and m.user_id = auth.uid()
  )
$$;
revoke all on function louvor.escalado(uuid) from public, anon;
grant execute on function louvor.escalado(uuid) to authenticated;

drop policy if exists leitura on louvor.cultos;
create policy leitura on louvor.cultos for select to authenticated
  using (louvor.eh_lider() or louvor.escalado(id));

drop policy if exists leitura on louvor.escala;
create policy leitura on louvor.escala for select to authenticated
  using (louvor.eh_lider() or louvor.escalado(culto_id));

drop policy if exists leitura on louvor.repertorio;
create policy leitura on louvor.repertorio for select to authenticated
  using (louvor.eh_lider() or louvor.escalado(culto_id));

-- Histórico: continua mostrando os totais gerais para todos (só contagens, sem detalhes dos cultos).
-- Sem security_invoker, a view roda com o dono e não é recortada pela RLS acima.
alter view louvor.v_historico_musicas set (security_invoker = false);
alter view louvor.v_historico_membros set (security_invoker = false);
revoke all on louvor.v_historico_musicas, louvor.v_historico_membros from anon;

notify pgrst, 'reload schema';
