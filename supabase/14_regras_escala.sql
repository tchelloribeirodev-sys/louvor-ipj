-- Regras de escala (estruturadas + diretrizes em texto para a IA)
create table if not exists louvor.regras_escala (
  id uuid primary key default gen_random_uuid(),
  tipo text not null check (tipo in ('nao_mesmo_dia', 'mesmo_dia', 'intervalo_domingos', 'texto')),
  membro_a_id uuid references louvor.membros(id) on delete cascade,
  membro_b_id uuid references louvor.membros(id) on delete cascade,
  domingos_sem_repetir smallint not null default 1 check (domingos_sem_repetir between 1 and 8),
  descricao text not null default '',
  ativo boolean not null default true,
  criado_em timestamptz not null default now(),
  constraint regras_pares_distintos check (
    tipo not in ('nao_mesmo_dia', 'mesmo_dia')
    or (membro_a_id is not null and membro_b_id is not null and membro_a_id <> membro_b_id)
  )
);

alter table louvor.regras_escala enable row level security;
drop policy if exists leitura on louvor.regras_escala;
drop policy if exists escrita_lider on louvor.regras_escala;
create policy leitura on louvor.regras_escala for select to authenticated using (true);
create policy escrita_lider on louvor.regras_escala for all to authenticated using (louvor.eh_lider()) with check (louvor.eh_lider());

grant select, insert, update, delete on louvor.regras_escala to authenticated;