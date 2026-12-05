-- Lembretes de escala por notificação push (PWA). Rode no SQL Editor do Supabase.
create table if not exists louvor.push_inscricoes (
  id uuid primary key default gen_random_uuid(),
  membro_id uuid not null references louvor.membros(id) on delete cascade,
  endpoint text not null unique,
  p256dh text not null,
  auth text not null,
  criado_em timestamptz not null default now()
);

-- Evita mandar o mesmo lembrete duas vezes
create table if not exists louvor.lembretes_enviados (
  culto_id uuid not null references louvor.cultos(id) on delete cascade,
  membro_id uuid not null references louvor.membros(id) on delete cascade,
  enviado_em timestamptz not null default now(),
  primary key (culto_id, membro_id)
);

alter table louvor.push_inscricoes enable row level security;
alter table louvor.lembretes_enviados enable row level security;

-- Cada pessoa vê, cria e apaga apenas as próprias inscrições (aparelhos)
drop policy if exists propria on louvor.push_inscricoes;
create policy propria on louvor.push_inscricoes for all to authenticated
  using (exists (select 1 from louvor.membros m where m.id = membro_id and m.user_id = auth.uid()))
  with check (exists (select 1 from louvor.membros m where m.id = membro_id and m.user_id = auth.uid()));
grant select, insert, update, delete on louvor.push_inscricoes to authenticated;

-- lembretes_enviados: só o servidor (service_role)
grant all on all tables in schema louvor to service_role;
notify pgrst, 'reload schema';
