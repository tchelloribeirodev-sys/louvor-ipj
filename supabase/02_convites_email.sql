-- Rode depois do schema.sql. Convites por e-mail + configuração de envio (SMTP).
alter table louvor.membros add column if not exists email text;
create unique index if not exists membros_email_uk on louvor.membros (lower(email));

-- Config de e-mail: sem policies e sem grants para usuários logados.
-- Só o servidor (Vercel Functions, com a secret key) lê e grava.
create table if not exists louvor.config_email (
  id int primary key default 1 check (id = 1),
  host text not null,
  porta int not null default 587,
  seguro boolean not null default false,
  usuario text not null,
  senha_cripto text not null,
  remetente_nome text not null default 'Equipe de louvor',
  remetente_email text not null,
  url_app text not null default '',
  atualizado_em timestamptz not null default now()
);
alter table louvor.config_email enable row level security;
revoke all on louvor.config_email from anon, authenticated;

-- O servidor acessa o schema com a secret key (role service_role)
grant usage on schema louvor to service_role;
grant all on all tables in schema louvor to service_role;
