-- Tipo vocal das mulheres (usado para variar soprano/contralto na geração de escala)
alter table louvor.membros add column if not exists tipo_vocal text check (tipo_vocal in ('soprano', 'contralto'));
notify pgrst, 'reload schema';
