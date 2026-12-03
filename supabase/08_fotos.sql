-- Foto de perfil dos membros. Rode no SQL Editor do Supabase (pode rodar mais de uma vez).
alter table louvor.membros add column if not exists foto_url text;

-- Bucket público para as fotos (leitura aberta; gravação controlada abaixo)
insert into storage.buckets (id, name, public) values ('fotos', 'fotos', true)
on conflict (id) do update set public = true;

drop policy if exists fotos_leitura on storage.objects;
drop policy if exists fotos_insert on storage.objects;
drop policy if exists fotos_update on storage.objects;
drop policy if exists fotos_delete on storage.objects;

-- Cada pessoa grava só o arquivo <id-do-membro>.jpg dela; o líder grava de qualquer um
create policy fotos_leitura on storage.objects for select to authenticated using (bucket_id = 'fotos');
create policy fotos_insert on storage.objects for insert to authenticated with check (
  bucket_id = 'fotos' and (louvor.eh_lider() or name = (select m.id::text || '.jpg' from louvor.membros m where m.user_id = auth.uid()))
);
create policy fotos_update on storage.objects for update to authenticated using (
  bucket_id = 'fotos' and (louvor.eh_lider() or name = (select m.id::text || '.jpg' from louvor.membros m where m.user_id = auth.uid()))
);
create policy fotos_delete on storage.objects for delete to authenticated using (
  bucket_id = 'fotos' and (louvor.eh_lider() or name = (select m.id::text || '.jpg' from louvor.membros m where m.user_id = auth.uid()))
);

-- Define a foto (url) de um membro: o próprio membro ou um líder
create or replace function louvor.definir_foto(p_membro uuid, p_url text) returns void
language plpgsql security definer set search_path = '' as $$
begin
  if not (louvor.eh_lider() or exists (select 1 from louvor.membros where id = p_membro and user_id = auth.uid())) then
    raise exception 'Sem permissão para alterar esta foto.';
  end if;
  update louvor.membros set foto_url = p_url where id = p_membro;
end $$;
revoke all on function louvor.definir_foto(uuid, text) from public, anon;
grant execute on function louvor.definir_foto(uuid, text) to authenticated;

notify pgrst, 'reload schema';
