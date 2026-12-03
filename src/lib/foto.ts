import { supabase } from './supabase'

/** Recorta o centro em quadrado e reduz para 256px (JPEG), para a foto ficar leve. */
async function reduzir(arquivo: File, lado = 256): Promise<Blob> {
  const img = await createImageBitmap(arquivo)
  const t = Math.min(img.width, img.height)
  const c = document.createElement('canvas')
  c.width = c.height = lado
  c.getContext('2d')!.drawImage(img, (img.width - t) / 2, (img.height - t) / 2, t, t, 0, 0, lado, lado)
  return new Promise((ok, erro) => c.toBlob(b => (b ? ok(b) : erro(new Error('Não foi possível ler a imagem.'))), 'image/jpeg', 0.85))
}

export async function enviarFoto(membroId: string, arquivo: File): Promise<string> {
  if (!arquivo.type.startsWith('image/')) throw new Error('Escolha um arquivo de imagem.')
  const blob = await reduzir(arquivo)
  const caminho = `${membroId}.jpg`
  const up = await supabase.storage.from('fotos').upload(caminho, blob, { upsert: true, contentType: 'image/jpeg' })
  if (up.error) throw new Error(up.error.message)
  const url = `${supabase.storage.from('fotos').getPublicUrl(caminho).data.publicUrl}?v=${Date.now()}`
  const r = await supabase.rpc('definir_foto', { p_membro: membroId, p_url: url })
  if (r.error) throw new Error(r.error.message)
  return url
}

export async function removerFoto(membroId: string) {
  await supabase.storage.from('fotos').remove([`${membroId}.jpg`])
  const r = await supabase.rpc('definir_foto', { p_membro: membroId, p_url: null })
  if (r.error) throw new Error(r.error.message)
}
