-- Link de referência (YouTube/Drive/Spotify) de cada música. Rode no SQL Editor do Supabase.
alter table louvor.musicas add column if not exists link_url text;
notify pgrst, 'reload schema';
