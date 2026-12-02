-- Importação de músicas do Google Drive
alter table louvor.musicas add column if not exists drive_file_id text unique;
alter table louvor.musicas add column if not exists tom_revisar boolean not null default false;
