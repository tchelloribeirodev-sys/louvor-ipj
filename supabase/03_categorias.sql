-- Categoria das músicas (Cânticos, Hinário...). Sem "check" de propósito:
-- para criar outra categoria, basta incluí-la na lista CATEGORIAS em src/types.ts.
alter table louvor.musicas add column if not exists categoria text not null default 'Cânticos';
notify pgrst, 'reload schema';
