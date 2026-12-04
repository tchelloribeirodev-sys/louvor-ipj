-- 1. Gênero do membro para equilíbrio de escala (ex.: 2 mulheres e 2 homens)
alter table louvor.membros
  add column if not exists genero text check (genero in ('M', 'F'));

-- 2. Datas em que o próprio membro informa que NÃO estará disponível
create table if not exists louvor.indisponibilidades (
  id uuid primary key default gen_random_uuid(),
  membro_id uuid not null references louvor.membros(id) on delete cascade,
  data date not null,
  motivo text not null default '',
  criado_em timestamptz not null default now(),
  unique (membro_id, data)
);

alter table louvor.indisponibilidades enable row level security;
drop policy if exists leitura on louvor.indisponibilidades;
drop policy if exists insercao_propria_ou_lider on louvor.indisponibilidades;
drop policy if exists exclusao_propria_ou_lider on louvor.indisponibilidades;

create policy leitura on louvor.indisponibilidades
  for select to authenticated using (true);

-- Permite que o próprio membro cadastre sua indisponibilidade (ou líder cadastre para qualquer um)
create policy insercao_propria_ou_lider on louvor.indisponibilidades
  for insert to authenticated
  with check (
    louvor.eh_lider()
    or exists (
      select 1 from louvor.membros m
      where m.id = membro_id and m.user_id = auth.uid()
    )
  );

create policy exclusao_propria_ou_lider on louvor.indisponibilidades
  for delete to authenticated
  using (
    louvor.eh_lider()
    or exists (
      select 1 from louvor.membros m
      where m.id = membro_id and m.user_id = auth.uid()
    )
  );

grant select, insert, delete on louvor.indisponibilidades to authenticated;