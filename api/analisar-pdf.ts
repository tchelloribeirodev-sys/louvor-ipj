import type { VercelRequest, VercelResponse } from '@vercel/node'
import { ErroHttp, exigirLider } from './_lib.js'
import { pdfParaCifra } from './_pdf.js'

// Baixa o PDF do link (Google Drive ou direto), monta a cifra no formato [acorde]sílaba e estima o tom.
// Body: { url }
function urlDeDownload(bruto: string) {
  let u: URL
  try { u = new URL(bruto.trim()) } catch { throw new ErroHttp(400, 'Link inválido.') }
  if (u.protocol !== 'https:') throw new ErroHttp(400, 'Use um link https.')
  if (/^(localhost|127\.|10\.|192\.168\.|169\.254\.|\[)/i.test(u.hostname) || !u.hostname.includes('.')) throw new ErroHttp(400, 'Link não permitido.')
  const id = u.pathname.match(/\/file\/d\/([\w-]+)/)?.[1] ?? u.searchParams.get('id')
  if (/(^|\.)google\.com$/.test(u.hostname) && id) {
    const chave = process.env.GOOGLE_API_KEY
    return chave
      ? `https://www.googleapis.com/drive/v3/files/${id}?alt=media&supportsAllDrives=true&key=${chave}`
      : `https://drive.google.com/uc?export=download&id=${id}`
  }
  return u.toString()
}

export default async function handler(req: VercelRequest, res: VercelResponse) {
  if (req.method !== 'POST') return res.status(405).json({ erro: 'Método não permitido.' })
  try {
    await exigirLider(req)
    const alvo = urlDeDownload(String(req.body?.url ?? ''))
    const r = await fetch(alvo, { redirect: 'follow' })
    if (!r.ok) throw new ErroHttp(400, `Não consegui baixar o PDF (HTTP ${r.status}). Confira se o link está liberado para "qualquer pessoa com o link".`)
    const buf = new Uint8Array(await r.arrayBuffer())
    if (buf.length > 15 * 1024 * 1024) throw new ErroHttp(400, 'PDF grande demais (máx. 15 MB).')
    if (String.fromCharCode(...buf.slice(0, 5)) !== '%PDF-')
      throw new ErroHttp(400, 'O link não devolveu um PDF. Se for do Drive, libere para "qualquer pessoa com o link".')
    const o = await pdfParaCifra(buf)
    if (o.caracteres < 20) throw new ErroHttp(422, 'Este PDF não tem texto (parece ser imagem escaneada), então não dá para ler a cifra.')
    res.json({
      cifra: o.cifra,
      tom: o.tom?.tom ?? null,
      alternativa: o.tom?.alternativa ?? null,
      confiavel: !!o.tom && o.tom.total >= 4 && o.tom.folga >= 1.5,
      acordes: o.acordes.length,
      colunas: o.colunas > 0,
    })
  } catch (e) {
    const err = e as ErroHttp
    res.status(err.status ?? 500).json({ erro: err.message })
  }
}
