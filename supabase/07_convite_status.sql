-- Rode depois do 02_convites_email.sql. Marca quando o convite (senha por e-mail) foi enviado.
alter table louvor.membros add column if not exists convite_enviado_em timestamptz;

-- Quem já tem acesso recebeu convite antes desta coluna existir
update louvor.membros set convite_enviado_em = criado_em
where user_id is not null and convite_enviado_em is null;
