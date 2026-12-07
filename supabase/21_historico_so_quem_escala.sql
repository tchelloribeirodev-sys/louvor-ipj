-- Histórico (total de escalas): só aparece quem está marcado como voz ou em algum instrumento.
-- Fica de fora quem não tem nenhuma função cadastrada e quem é da equipe de som.
create or replace view louvor.v_historico_membros with (security_invoker = false) as
select p.id, p.nome,
  count(distinct c.id) filter (where c.data <= (now() at time zone 'America/Sao_Paulo')::date) as escalas
from louvor.membros p
left join louvor.escala e on e.membro_id = p.id
left join louvor.cultos c on c.id = e.culto_id
where p.ativo
  and not coalesce(p.som, false)
  and exists (select 1 from louvor.membro_funcoes f where f.membro_id = p.id)
group by p.id, p.nome;

revoke all on louvor.v_historico_membros from anon;
grant select on louvor.v_historico_membros to authenticated;
grant all on louvor.v_historico_membros to service_role;
notify pgrst, 'reload schema';
