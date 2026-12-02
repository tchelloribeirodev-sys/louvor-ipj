-- Hinário: 44 músicas. Pode rodar mais de uma vez (o que já existe é ignorado).
-- Rode no SQL Editor do Supabase.
alter table louvor.musicas add column if not exists categoria text not null default 'Cânticos';
alter table louvor.musicas add column if not exists drive_file_id text unique;
alter table louvor.musicas add column if not exists tom_revisar boolean not null default false;
notify pgrst, 'reload schema';

-- Tom 'C' é provisório: tom_revisar = true marca o que falta conferir.
insert into louvor.musicas (titulo, artista, tom, cifra, categoria, pdf_url, drive_file_id, tom_revisar)
select v.titulo, '', 'C', '', 'Hinário', 'https://drive.google.com/file/d/' || v.id || '/view', v.id, true
from (values
  ('018 - Deus dos Antigos', '1E3O4u3dqW_Q5KkVBcgVL6KnC6eJuYx9b'),
  ('022 - Os Céus proclamam', '1qQYgF8LHP2FURXm1RMBoImHFTXZIE7kA'),
  ('032 - O Deus fiel', '12pxzgUGgx5O-xB4sUQ41CXywdvYQFrZ1'),
  ('033 - Maravilhas divinas', '1T0EfDPscIjk7FatB3unyXex_Z84YR9Na'),
  ('049 - Sempre vencendo', '1ro4dEoBrhfuy4T4MpbzA4anEQOW6eAE9'),
  ('061 - Ações de graça', '1eNNUqqt-CIlmZ6klkY55ewbLEJA2BVdz'),
  ('067 - Coração Quebrantado', '1HzsSjKKlRRBmoV1XNE0itHlOzQPyMMxX'),
  ('071 - Perdão', '1pn55YVIvdEvHcMnhKZJSGcgFWzNwQpw9'),
  ('074 - Sinceridade', '1vbfa9HuafL91zWagQz0TQSfYFIeHXhkb'),
  ('086 - Espírito do Eterno Deus', '1KDgItGYjiiBsVqHq-iJ1zHyh30MDRDQg'),
  ('088 - Amor Perene', '1v687wsN4QxYT_LnM3JfYe2YeusEMYo7H'),
  ('110-A - Crer e observar', '1isiUGyxVtR0o9HxIzoLqqWbXUz1HGW5A'),
  ('121 - Perfeição', '128dzGPb-d5HoppQ8I6oFfZ1gQ3U-0cpp'),
  ('128 - Comunhão preciosa', '12NPAsvNYEUAGFnFvkhwtUxDagmrJsRX9'),
  ('131 - Vida Santificada', '1X5pC5eq1DNLiZYjLyno2RQLA3G3ekAGy'),
  ('137 - Abrigo no Temporal', '1Vv_S4Q2EWwGShiG0TwQIfGmYNcL_ICxP'),
  ('144 - Segurança e Alegria', '1XiAKB_u07seQ1TXHIw4j1qgYWa8k5Nd4'),
  ('145 - Refúgio Verdadeiro', '100q9Pg5nxoSmjm5Y-VJCWZ3kG-ZXxuhx'),
  ('146 - Segurança do Crente', '1pgnPQ7ppReIR82F4nAQy0S7y_kBEzCiC'),
  ('148 - Oração Noturna', '133dCmXZDH0J_m1wi1BEGeRJ6AIRjPp9h'),
  ('154 - Segurança e Paz', '1FHgRWTbdytx1le_d2watTW3D_U3TRIEn'),
  ('155 - Castelo Forte', '1SPsavA-hMhnYam0oOmM2uuu57fVubWuF'),
  ('178 - A Excelência do Amor', '1S2zbFzqt-6r-aPr0gDokFhZwZwOnAXaL'),
  ('217 - Desprendimento', '1LNNKmNFpJhauOfIr3im8dkcTQywYVXlA'),
  ('230 - Adoração', '1KVrOhPcUZhc1jOYT7MV9ekR9iYsAKB0p'),
  ('232 - Pequena vila de Belém', '1RHVTOdIWVtX-EBMNv7Dldq4H_kGAZxJ2'),
  ('239 - Nasce Jesus', '1BX5CcTV47ndb_ANwLgbVtUVBVXqTdjWG'),
  ('240 - Louvor Angelical', '1WKYBkgrCs2oXL1ztEOIJEysgEpWVnsuf'),
  ('269 - Pureza no sangue', '14Uhq4mB85Gf_zHX6Tys7FSaAo9DvK6y0'),
  ('270 - Desafio', '1Py219L1-YqA9WQGMqo8BsuMlnTlNQviJ'),
  ('272 - Aleluia ao Cristo Redivivo', '1X10uRye05RiMVzlPpxj4e0tDbNSBCrat'),
  ('282 - A Grande Comissão', '1ijxnuyPNg_BoBTFXC21U94idYZb5jUIs'),
  ('287 - Igreja alerta', '1GcpHKfo4w2RG7N-pERFy6IK9vrC0lOd9'),
  ('288 - A Mensagem real', '1Mf5fRRuekLU3uhHNVXdjlQhGCDdj4jbX'),
  ('289 - Quem irá', '1qJSU98z_ZzRonvKt26ZsNM8gloExgRRz'),
  ('299 - Renovação', '1ELnfzFdWHt8TDdALz6Cn-LGm6NpZ6vmv'),
  ('307 - A Santa Peleja', '1bTooSWkEUb2ylI-sjX5RbqTVpJ_A2YY9'),
  ('312 - Há trabalho certo', '1QZEgkDVDbn6sUL6xQx_SSgRgmSXDyyqy'),
  ('313 - Prontidão', '1ghaz6PFZQgKkB5e3OVP3aV05H7QnERhD'),
  ('315 - Serviço do Crente', '1jsIwdS2GN8wD_8XoKH7eSABBbvUtSwD-'),
  ('316 - Os intentos de Deus', '1zUCYGW6-RgWyCPtTwMJnfdXv5kyZXfRp'),
  ('318 - Ceifeiros do Senhor', '14UgHztMIapBTrxrs9R9WItvjaB-ioKHc'),
  ('320 - Brilha no viver', '1rTsSniJIlYSWWRCjY6F_REEP_sNa0z29'),
  ('326 - Homens Presbiterianos', '1Caoc96YSMxPXKdoE7zLYsvG6j5Xmf3Ut')
) as v(titulo, id)
on conflict (drive_file_id) do nothing;

select titulo, tom, tom_revisar, pdf_url from louvor.musicas where categoria = 'Hinário' order by titulo;
