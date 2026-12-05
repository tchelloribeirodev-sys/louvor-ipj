-- Visibilidade no banco (item 11). Rode no SQL Editor do Supabase. Pode repetir.
-- Antes, qualquer usuário logado conseguia ler (pela API) as indisponibilidades, os níveis e as regras de todos.
-- Agora: líder vê tudo; os demais veem só o que é seu.

-- Indisponibilidades: líder vê todas; membro vê as próprias
drop policy if exists leitura on louvor.indisponibilidades;
create policy leitura on louvor.indisponibilidades for select to authenticated
  using (louvor.eh_lider() or exists (select 1 from louvor.membros m where m.id = membro_id and m.user_id = auth.uid()));

-- Funções e níveis (iniciante/avançado...): líder vê todos; membro vê os próprios
drop policy if exists leitura on louvor.membro_funcoes;
create policy leitura on louvor.membro_funcoes for select to authenticated
  using (louvor.eh_lider() or exists (select 1 from louvor.membros m where m.id = membro_id and m.user_id = auth.uid()));

-- Regras de escala (pares proibidos etc.): só líder
drop policy if exists leitura on louvor.regras_escala;
create policy leitura on louvor.regras_escala for select to authenticated using (louvor.eh_lider());

notify pgrst, 'reload schema';
