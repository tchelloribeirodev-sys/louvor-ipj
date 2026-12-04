-- Configuração da IA (Gemini) para geração equilibrada de escalas.
-- Sem policies e sem grants para anon/authenticated: apenas o servidor (service_role) lê e grava.
create table if not exists louvor.config_ia (
  id int primary key default 1 check (id = 1),
  provedor text not null default 'gemini',
  modelo text not null default 'gemini-3.5-flash-lite',
  api_key_cripto text not null,
  ativo boolean not null default true,
  atualizado_em timestamptz not null default now()
);

alter table louvor.config_ia enable row level security;
revoke all on louvor.config_ia from anon, authenticated;

grant usage on schema louvor to service_role;
grant all on all tables in schema louvor to service_role;
-- gemini-2.5-flash foi descontinuado: troca o padrão e corrige quem ainda o tem salvo
alter table louvor.config_ia alter column modelo set default 'gemini-3.5-flash-lite';
update louvor.config_ia set modelo = 'gemini-3.5-flash-lite' where modelo = 'gemini-2.5-flash';
