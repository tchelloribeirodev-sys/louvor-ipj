/**
 * Lê os PDFs de uma pasta pública do Google Drive, estima o tom de cada cifra
 * e (com --gravar) inclui as músicas no Supabase com o link do PDF.
 *
 *   npm run musicas:analisar   -> só gera scripts/saida/musicas.csv para conferir
 *   npm run musicas:importar   -> grava em louvor.musicas (não sobrescreve o que já existe)
 */
import { createClient } from '@supabase/supabase-js'
import { getDocument } from 'pdfjs-dist/legacy/build/pdf.mjs'
import { mkdirSync, writeFileSync } from 'node:fs'

const API = process.env.GOOGLE_API_KEY
const PASTA = process.env.DRIVE_FOLDER_ID ?? '193qtbI1b1ZUN9q1gkFNO7vV5eWmw19K7'
const ARTISTA = process.env.ARTISTA_PADRAO ?? 'Hinário'
const GRAVAR = process.argv.includes('--gravar')
if (!API) { console.error('Defina GOOGLE_API_KEY no .env'); process.exit(1) }

interface Arq { id: string; name: string; mimeType: string }

async function pedir(url: string) {
  const r = await fetch(url)
  if (!r.ok) throw new Error(`${r.status} ${(await r.text()).slice(0, 200)}`)
  return r
}

async function listar(pasta: string, achados: Arq[] = []): Promise<Arq[]> {
  let token = ''
  do {
    const q = encodeURIComponent(`'${pasta}' in parents and trashed = false`)
    const url =
      `https://www.googleapis.com/drive/v3/files?q=${q}&pageSize=1000` +
      `&fields=nextPageToken,files(id,name,mimeType)&supportsAllDrives=true&includeItemsFromAllDrives=true` +
      `&key=${API}${token ? `&pageToken=${token}` : ''}`
    const j: any = await (await pedir(url)).json()
    for (const f of j.files as Arq[]) {
      if (f.mimeType === 'application/vnd.google-apps.folder') await listar(f.id, achados)
      else if (f.mimeType === 'application/pdf') achados.push(f)
    }
    token = j.nextPageToken ?? ''
  } while (token)
  return achados
}

/* ---------- acordes ---------- */
const ACORDE = /^[A-G][#b]?(?:m|maj|min|dim|aug|sus|add|M|\d|[#b+()\-°])*(?:\/[A-G][#b]?)?$/
const PC: Record<string, number> = { C: 0, 'C#': 1, Db: 1, D: 2, 'D#': 3, Eb: 3, E: 4, F: 5, 'F#': 6, Gb: 6, G: 7, 'G#': 8, Ab: 8, A: 9, 'A#': 10, Bb: 10, B: 11 }
const MAIORES = ['C', 'Db', 'D', 'Eb', 'E', 'F', 'F#', 'G', 'Ab', 'A', 'Bb', 'B']
const MENORES = MAIORES.map(k => k + 'm')

async function acordesDoPdf(id: string) {
  const dados = new Uint8Array(await (await pedir(`https://www.googleapis.com/drive/v3/files/${id}?alt=media&key=${API}`)).arrayBuffer())
  const pdf = await getDocument({ data: dados, useSystemFonts: true, verbosity: 0 }).promise
  const acordes: string[] = []
  let caracteres = 0
  for (let p = 1; p <= pdf.numPages; p++) {
    const { items } = await (await pdf.getPage(p)).getTextContent()
    const linhas = new Map<number, { x: number; s: string }[]>()
    for (const it of items as any[]) {
      const s: string = it.str ?? ''
      if (!s.trim()) continue
      caracteres += s.length
      const y = Math.round(it.transform[5] / 3)
      if (!linhas.has(y)) linhas.set(y, [])
      linhas.get(y)!.push({ x: it.transform[4], s })
    }
    for (const l of linhas.values()) {
      const tokens = l.sort((a, b) => a.x - b.x).map(i => i.s).join(' ').trim().split(/\s+/)
      const soAE = tokens.length === 1 && /^[AE]$/.test(tokens[0]) // "A" e "E" soltos costumam ser letra
      if (tokens.every(t => ACORDE.test(t)) && !soAE) acordes.push(...tokens)
    }
  }
  return { acordes, caracteres }
}

type Qual = 'maj' | 'min' | 'dim'
function analisar(t: string): { pc: number; q: Qual } | null {
  const m = t.split('/')[0].match(/^([A-G][#b]?)(.*)$/)
  if (!m || PC[m[1]] === undefined) return null
  const r = m[2]
  const q: Qual = /dim|°/.test(r) ? 'dim' : /^(m|min)(?!aj)/.test(r) ? 'min' : 'maj'
  return { pc: PC[m[1]], q }
}

const GRAUS_MAIOR: Record<number, Qual[]> = { 0: ['maj'], 2: ['min'], 4: ['min'], 5: ['maj'], 7: ['maj'], 9: ['min'], 11: ['dim'] }
const GRAUS_MENOR: Record<number, Qual[]> = { 0: ['min'], 2: ['dim'], 3: ['maj'], 5: ['min'], 7: ['min', 'maj'], 8: ['maj'], 10: ['maj'] }

function estimarTom(acordes: string[]) {
  const cs = acordes.map(analisar).filter((x): x is { pc: number; q: Qual } => !!x)
  if (cs.length === 0) return null
  const cand: { tom: string; pontos: number }[] = []
  for (let t = 0; t < 12; t++) {
    for (const menor of [false, true]) {
      const graus = menor ? GRAUS_MENOR : GRAUS_MAIOR
      const qTonica: Qual = menor ? 'min' : 'maj'
      let pontos = 0
      for (const c of cs) {
        const rel = (c.pc - t + 12) % 12
        pontos += graus[rel]?.includes(c.q) ? 1 : -0.6
        if (rel === 0 && c.q === qTonica) pontos += 0.15
      }
      const ehTonica = (c: { pc: number; q: Qual }) => (c.pc - t + 12) % 12 === 0 && c.q === qTonica
      if (ehTonica(cs[0])) pontos += 2
      if (ehTonica(cs[cs.length - 1])) pontos += 3
      cand.push({ tom: (menor ? MENORES : MAIORES)[t], pontos })
    }
  }
  cand.sort((a, b) => b.pontos - a.pontos)
  return { tom: cand[0].tom, folga: cand[0].pontos - cand[1].pontos, alt: cand[1].tom, total: cs.length }
}

/* ---------- execução ---------- */
const csv = (v: unknown) => `"${String(v ?? '').replace(/"/g, '""')}"`

async function main() {
  console.log('Listando PDFs na pasta do Drive...')
  const arquivos = (await listar(PASTA)).sort((a, b) => a.name.localeCompare(b.name, 'pt-BR'))
  console.log(`${arquivos.length} PDFs encontrados.`)

  const linhas: any[] = []
  let feitos = 0
  const fila = [...arquivos]
  await Promise.all(Array.from({ length: 4 }, async () => {
    while (fila.length) {
      const f = fila.shift()!
      const titulo = f.name.replace(/\.pdf$/i, '').trim()
      const base = { titulo, drive_file_id: f.id, pdf_url: `https://drive.google.com/file/d/${f.id}/view` }
      try {
        const { acordes, caracteres } = await acordesDoPdf(f.id)
        const r = estimarTom(acordes)
        if (!r) {
          linhas.push({ ...base, tom: 'C', revisar: true, obs: caracteres < 20 ? 'PDF sem texto (imagem?)' : 'nenhum acorde reconhecido', acordes: 0, alt: '' })
        } else {
          const revisar = r.total < 4 || r.folga < 1.5
          linhas.push({ ...base, tom: r.tom, revisar, obs: revisar ? 'baixa confiança' : '', acordes: r.total, alt: r.alt })
        }
      } catch (e) {
        linhas.push({ ...base, tom: 'C', revisar: true, obs: `erro: ${(e as Error).message}`, acordes: 0, alt: '' })
      }
      if (++feitos % 20 === 0) console.log(`  ${feitos}/${arquivos.length}`)
    }
  }))
  linhas.sort((a, b) => a.titulo.localeCompare(b.titulo, 'pt-BR'))

  mkdirSync('scripts/saida', { recursive: true })
  const cab = ['titulo', 'tom', 'revisar', 'observacao', 'acordes_lidos', 'segunda_opcao', 'link']
  writeFileSync(
    'scripts/saida/musicas.csv',
    '\uFEFF' + [cab.join(';'), ...linhas.map(l => [l.titulo, l.tom, l.revisar ? 'sim' : '', l.obs, l.acordes, l.alt, l.pdf_url].map(csv).join(';'))].join('\n'),
  )
  const rev = linhas.filter(l => l.revisar).length
  console.log(`Análise pronta: scripts/saida/musicas.csv (${rev} para revisar de ${linhas.length}).`)

  if (!GRAVAR) return console.log('Nada foi gravado. Use "npm run musicas:importar" para gravar.')

  const supabase = createClient<any, 'louvor'>(process.env.SUPABASE_URL!, process.env.SUPABASE_SECRET_KEY!, {
    db: { schema: 'louvor' }, auth: { persistSession: false },
  })
  const registros = linhas.map(l => ({
    titulo: l.titulo, artista: ARTISTA, tom: l.tom, cifra: '', pdf_url: l.pdf_url,
    drive_file_id: l.drive_file_id, tom_revisar: l.revisar,
  }))
  for (let i = 0; i < registros.length; i += 100) {
    const { error } = await supabase.from('musicas').upsert(registros.slice(i, i + 100), { onConflict: 'drive_file_id', ignoreDuplicates: true })
    if (error) throw new Error(error.message)
  }
  console.log(`Gravado em louvor.musicas (músicas que já existiam foram mantidas).`)
}

main().catch(e => { console.error(e.message); process.exit(1) })
