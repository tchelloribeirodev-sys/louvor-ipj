-- Louvor: schema próprio no Postgres do Supabase (mesmo padrão do schema f1)
create schema if not exists louvor;

create table louvor.membros (
  id uuid primary key default gen_random_uuid(),
  user_id uuid unique references auth.users(id) on delete set null,
  nome text not null,
  lider boolean not null default false,
  ativo boolean not null default true,
  criado_em timestamptz not null default now()
);

create table louvor.cultos (
  id uuid primary key default gen_random_uuid(),
  data date not null,
  titulo text not null default 'Culto',
  tipo text not null default 'culto' check (tipo in ('culto','ensaio'))
);

-- Uma linha por pessoa escalada: Vocal pode ter 1, 2, 5... pessoas no mesmo culto
create table louvor.escala (
  id uuid primary key default gen_random_uuid(),
  culto_id uuid not null references louvor.cultos(id) on delete cascade,
  funcao text not null check (funcao in ('Vocal','Violão','Guitarra','Baixo','Teclado','Bateria')),
  membro_id uuid not null references louvor.membros(id) on delete cascade,
  unique (culto_id, funcao, membro_id)
);

create table louvor.musicas (
  id uuid primary key default gen_random_uuid(),
  titulo text not null,
  artista text not null default '',
  tom text not null default 'C',
  cifra text not null default '',
  pdf_url text
);

create table louvor.repertorio (
  id uuid primary key default gen_random_uuid(),
  culto_id uuid not null references louvor.cultos(id) on delete cascade,
  musica_id uuid not null references louvor.musicas(id) on delete cascade,
  ordem int not null,
  tom text not null,
  unique (culto_id, musica_id)
);

-- Histórico (somente cultos até hoje, horário de Brasília)
create view louvor.v_historico_musicas with (security_invoker = true) as
select m.id, m.titulo,
  count(distinct c.id) filter (where c.data <= (now() at time zone 'America/Sao_Paulo')::date) as vezes,
  max(c.data) filter (where c.data <= (now() at time zone 'America/Sao_Paulo')::date) as ultima_vez
from louvor.musicas m
left join louvor.repertorio r on r.musica_id = m.id
left join louvor.cultos c on c.id = r.culto_id
group by m.id, m.titulo;

create view louvor.v_historico_membros with (security_invoker = true) as
select p.id, p.nome,
  count(distinct c.id) filter (where c.data <= (now() at time zone 'America/Sao_Paulo')::date) as escalas
from louvor.membros p
left join louvor.escala e on e.membro_id = p.id
left join louvor.cultos c on c.id = e.culto_id
where p.ativo
group by p.id, p.nome;

-- Segurança: todo usuário logado lê; só líder grava
create function louvor.eh_lider() returns boolean
language sql stable security definer set search_path = '' as $$
  select exists (select 1 from louvor.membros where user_id = auth.uid() and lider)
$$;

do $$
declare t text;
begin
  foreach t in array array['membros','cultos','escala','musicas','repertorio'] loop
    execute format('alter table louvor.%I enable row level security', t);
    execute format('create policy leitura on louvor.%I for select to authenticated using (true)', t);
    execute format('create policy escrita_lider on louvor.%I for all to authenticated using (louvor.eh_lider()) with check (louvor.eh_lider())', t);
  end loop;
end $$;

grant usage on schema louvor to authenticated;
grant select, insert, update, delete on all tables in schema louvor to authenticated;

-- Primeiro líder (rode uma vez no SQL Editor, trocando nome e e-mail):
-- insert into louvor.membros (nome, lider, user_id)
-- select 'Marcelo Ribeiro', true, id from auth.users where email = 'tchello.ribeiro@gmail.com';
