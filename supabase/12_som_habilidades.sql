-- Som (não entra na escala, mas vê todas) + o que cada membro toca/canta e em que nível
alter table louvor.membros add column if not exists som boolean not null default false;

create table if not exists louvor.membro_funcoes (
  membro_id uuid not null references louvor.membros(id) on delete cascade,
  funcao text not null check (funcao in ('Vocal','Violão','Guitarra','Baixo','Teclado','Bateria')),
  nivel smallint not null default 2 check (nivel between 1 and 3), -- 1 iniciante · 2 intermediário · 3 avançado
  primary key (membro_id, funcao)
);
alter table louvor.membro_funcoes enable row level security;
drop policy if exists leitura on louvor.membro_funcoes;
drop policy if exists escrita_lider on louvor.membro_funcoes;
create policy leitura on louvor.membro_funcoes for select to authenticated using (true);
create policy escrita_lider on louvor.membro_funcoes for all to authenticated using (louvor.eh_lider()) with check (louvor.eh_lider());
grant select, insert, update, delete on louvor.membro_funcoes to authenticated;

-- Quem já estava escalado e hoje é "som" não deve ficar na escala: nada é apagado automaticamente.
