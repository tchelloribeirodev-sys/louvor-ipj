-- Substituições na escala + relatórios. Rode no SQL Editor do Supabase.
create table if not exists louvor.substituicoes (
  id uuid primary key default gen_random_uuid(),
  culto_id uuid not null references louvor.cultos(id) on delete cascade,
  funcao text not null,
  saiu_membro_id uuid not null references louvor.membros(id) on delete cascade,
  entrou_membro_id uuid not null references louvor.membros(id) on delete cascade,
  motivo text,
  criado_em timestamptz not null default now(),
  check (saiu_membro_id <> entrou_membro_id)
);
create index if not exists substituicoes_saiu_idx on louvor.substituicoes (saiu_membro_id);
create index if not exists substituicoes_entrou_idx on louvor.substituicoes (entrou_membro_id);

alter table louvor.substituicoes enable row level security;
drop policy if exists leitura on louvor.substituicoes;
drop policy if exists escrita_lider on louvor.substituicoes;
create policy leitura on louvor.substituicoes for select to authenticated using (louvor.eh_lider() or louvor.eh_som());
create policy escrita_lider on louvor.substituicoes for all to authenticated using (louvor.eh_lider()) with check (louvor.eh_lider());
grant select, insert, update, delete on louvor.substituicoes to authenticated;

-- Ranking por pessoa: quantas vezes foi substituída e quantas vezes substituiu alguém
create or replace view louvor.v_substituicoes_membros with (security_invoker = true) as
select * from (
  select m.id, m.nome,
    (select count(*) from louvor.substituicoes s where s.saiu_membro_id = m.id)::int as substituido,
    (select count(*) from louvor.substituicoes s where s.entrou_membro_id = m.id)::int as substituiu
  from louvor.membros m
) t where substituido > 0 or substituiu > 0;

-- Registro de cada substituição
create or replace view louvor.v_substituicoes_log with (security_invoker = true) as
select s.id, s.funcao, s.motivo, s.criado_em, c.data, c.titulo,
  ms.nome as saiu_nome, me.nome as entrou_nome
from louvor.substituicoes s
join louvor.cultos c on c.id = s.culto_id
join louvor.membros ms on ms.id = s.saiu_membro_id
join louvor.membros me on me.id = s.entrou_membro_id;

grant select on louvor.v_substituicoes_membros, louvor.v_substituicoes_log to authenticated;
grant all on all tables in schema louvor to service_role;
notify pgrst, 'reload schema';
