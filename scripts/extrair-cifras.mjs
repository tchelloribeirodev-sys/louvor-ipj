/**
 * Extrai o texto das cifras em PDF (acordes alinhados sobre a letra), grava no campo "cifra"
 * e estima o tom da música. Só funciona com PDF que tenha texto (não com foto/scan).
 *
 *   node --env-file=.env scripts/extrair-cifras.mjs --limite=5            (teste: só confere, nada é gravado)
 *   node --env-file=.env scripts/extrair-cifras.mjs --gravar              (grava no banco)
 *
 * Opções: --categoria=Hinário  --pasta=C:\caminho\dos\pdfs  --refazer  --limite=N
 *   --pasta  usa PDFs baixados no computador (o nome do arquivo deve ser o do Drive)
 *            em vez de baixar do Drive.
 *   --refazer também processa músicas que já têm cifra (sobrescreve!).
 */
import { createClient } from '@supabase/supabase-js'
import { getDocument } from 'pdfjs-dist/legacy/build/pdf.mjs'
import { existsSync, mkdirSync, readdirSync, readFileSync, writeFileSync } from 'node:fs'
import { join } from 'node:path'

/* ---------- reconstrução do texto ---------- */
const mediana = v => { const s = [...v].sort((a, b) => a - b); return s.length ? s[Math.floor(s.length / 2)] : 0 }

export function montarTexto(paginas) {
  const todos = paginas.flat()
  const largs = todos.filter(i => i.s.trim().length >= 4 && !ehLinhaDeAcordes(i.s)).map(i => i.w / i.s.length).filter(n => n > 0)
  const cw = mediana(largs) || 5 // largura média de um caractere da letra
  const alturas = mediana(todos.map(i => i.h)) || 10

  const textos = paginas.map(itens => {
    if (!itens.length) return ''
    const xmin = Math.min(...itens.map(i => i.x))
    const ord = [...itens].sort((a, b) => b.y - a.y || a.x - b.x)
    const linhas = []
    for (const it of ord) {
      const ult = linhas[linhas.length - 1]
      if (ult && Math.abs(ult.y - it.y) <= alturas * 0.5) ult.itens.push(it)
      else linhas.push({ y: it.y, itens: [it] })
    }
    const gaps = linhas.slice(1).map((l, i) => linhas[i].y - l.y)
    const tipico = mediana(gaps) || alturas * 1.3
    const saida = []
    linhas.forEach((l, idx) => {
      if (idx > 0 && linhas[idx - 1].y - l.y > tipico * 1.6) saida.push('')
      let out = '', fim = null
      for (const it of l.itens.sort((a, b) => a.x - b.x)) {
        const alvo = Math.round((it.x - xmin) / cw)
        const colado = fim !== null && it.x - fim < cw * 0.3
        const col = colado ? out.length : Math.max(alvo, out.length ? out.length + 1 : 0)
        out = out.padEnd(col) + it.s.replace(/\s+$/, '')
        fim = it.x + it.w
      }
      saida.push(out.replace(/\s+$/, ''))
    })
    return saida.join('\n')
  })
  return textos.filter(Boolean).join('\n\n').replace(/\n{3,}/g, '\n\n').trim()
}

export async function textoDoPdf(dados) {
  const pdf = await getDocument({ data: new Uint8Array(dados), useSystemFonts: true, verbosity: 0 }).promise
  const paginas = []
  for (let p = 1; p <= pdf.numPages; p++) {
    const { items } = await (await pdf.getPage(p)).getTextContent()
    paginas.push(items.filter(i => typeof i.str === 'string' && i.str.trim() !== '')
      .map(i => ({ s: i.str, x: i.transform[4], y: i.transform[5], w: i.width, h: Math.abs(i.transform[3]) || i.height || 10 })))
  }
  return montarTexto(paginas)
}

/* ---------- acordes e tom ---------- */
const ACORDE = /^[A-G][#b]?(?:m|maj|min|dim|aug|sus|add|M|\d|[#b+()\-°])*(?:\/[A-G][#b]?)?$/
const PC = { C: 0, 'C#': 1, Db: 1, D: 2, 'D#': 3, Eb: 3, E: 4, F: 5, 'F#': 6, Gb: 6, G: 7, 'G#': 8, Ab: 8, A: 9, 'A#': 10, Bb: 10, B: 11 }
const MAIORES = ['C', 'Db', 'D', 'Eb', 'E', 'F', 'F#', 'G', 'Ab', 'A', 'Bb', 'B']
const MENORES = MAIORES.map(k => k + 'm')

export function ehLinhaDeAcordes(l) {
  const t = l.trim().split(/\s+/)
  return l.trim() !== '' && t.every(x => ACORDE.test(x)) && !(t.length === 1 && /^[AE]$/.test(t[0]))
}
export const acordesDoTexto = texto => texto.split('\n').filter(ehLinhaDeAcordes).flatMap(l => l.trim().split(/\s+/))

function analisar(t) {
  const m = t.split('/')[0].match(/^([A-G][#b]?)(.*)$/)
  if (!m || PC[m[1]] === undefined) return null
  const r = m[2]
  return { pc: PC[m[1]], q: /dim|°/.test(r) ? 'dim' : /^(m|min)(?!aj)/.test(r) ? 'min' : 'maj' }
}
const GRAUS_MAIOR = { 0: ['maj'], 2: ['min'], 4: ['min'], 5: ['maj'], 7: ['maj'], 9: ['min'], 11: ['dim'] }
const GRAUS_MENOR = { 0: ['min'], 2: ['dim'], 3: ['maj'], 5: ['min'], 7: ['min', 'maj'], 8: ['maj'], 10: ['maj'] }

export function estimarTom(acordes) {
  const cs = acordes.map(analisar).filter(Boolean)
  if (!cs.length) return null
  const cand = []
  for (let t = 0; t < 12; t++) for (const menor of [false, true]) {
    const graus = menor ? GRAUS_MENOR : GRAUS_MAIOR, qT = menor ? 'min' : 'maj'
    let pontos = 0
    for (const c of cs) {
      const rel = (c.pc - t + 12) % 12
      pontos += graus[rel]?.includes(c.q) ? 1 : -0.6
      if (rel === 0 && c.q === qT) pontos += 0.15
    }
    const ton = c => (c.pc - t + 12) % 12 === 0 && c.q === qT
    if (ton(cs[0])) pontos += 2
    if (ton(cs[cs.length - 1])) pontos += 3
    cand.push({ tom: (menor ? MENORES : MAIORES)[t], pontos })
  }
  cand.sort((a, b) => b.pontos - a.pontos)
  return { tom: cand[0].tom, folga: cand[0].pontos - cand[1].pontos, total: cs.length }
}

// "86 Espírito do Eterno Deus.pdf" -> "086 - Espírito do Eterno Deus" (igual ao gerar-sql-drive.mjs)
export function normalizarTitulo(nome) {
  const base = nome.replace(/\.(pdf|docx?|png|jpe?g)$/i, '').trim()
  const m = base.match(/^(\d{1,4})(-?[A-Za-z])?(?=[\s-]|$)\s*[-–]?\s*(.*)$/)
  return !m || !m[3] ? base : `${m[1].padStart(3, '0')}${m[2] ?? ''} - ${m[3].trim()}`
}

/* ---------- execução ---------- */
async function baixar(id) {
  const r = await fetch(`https://drive.google.com/uc?export=download&id=${id}`, {
    headers: { 'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 Chrome/120 Safari/537.36' },
  })
  if (!r.ok) throw new Error(`Drive respondeu ${r.status}`)
  const buf = Buffer.from(await r.arrayBuffer())
  if (buf.subarray(0, 5).toString() !== '%PDF-') throw new Error('o Drive não entregou o PDF direto (baixe os arquivos e use --pasta)')
  return buf
}

async function main() {
  const args = process.argv.slice(2)
  const valor = n => args.find(a => a.startsWith(`--${n}=`))?.split('=').slice(1).join('=')
  const GRAVAR = args.includes('--gravar'), REFAZER = args.includes('--refazer')
  const LIMITE = Number(valor('limite')) || Infinity, PASTA = valor('pasta'), CATEGORIA = valor('categoria')

  const supabase = createClient(process.env.SUPABASE_URL, process.env.SUPABASE_SECRET_KEY, {
    db: { schema: 'louvor' }, auth: { persistSession: false },
  })
  let q = supabase.from('musicas').select('id, titulo, tom, tom_revisar, cifra, drive_file_id').order('titulo')
  if (!REFAZER) q = q.eq('cifra', '')
  if (CATEGORIA) q = q.eq('categoria', CATEGORIA)
  const { data, error } = await q
  if (error) throw new Error(error.message)

  const locais = new Map()
  if (PASTA) for (const f of readdirSync(PASTA)) if (/\.pdf$/i.test(f)) locais.set(normalizarTitulo(f), join(PASTA, f))
  const lista = data.filter(m => PASTA || m.drive_file_id).slice(0, LIMITE)
  console.log(`${lista.length} músicas para processar${GRAVAR ? '' : ' (teste: nada será gravado)'}.`)

  mkdirSync('scripts/saida/cifras', { recursive: true })
  const resumo = []
  const fila = [...lista]
  await Promise.all(Array.from({ length: PASTA ? 4 : 2 }, async () => {
    while (fila.length) {
      const m = fila.shift()
      const linha = { titulo: m.titulo, tom: '', confianca: '', acordes: 0, situacao: '' }
      try {
        let bytes
        if (PASTA) {
          const arq = locais.get(m.titulo)
          if (!arq) throw new Error('PDF não encontrado na pasta')
          bytes = readFileSync(arq)
        } else bytes = await baixar(m.drive_file_id)
        const texto = await textoDoPdf(bytes)
        writeFileSync(`scripts/saida/cifras/${m.titulo.replace(/[^\p{L}\p{N} _.-]/gu, '').trim() || m.id}.txt`, texto)
        const acordes = acordesDoTexto(texto)
        const est = estimarTom(acordes)
        linha.acordes = acordes.length
        if (texto.length < 30) linha.situacao = 'PDF sem texto (imagem?)'
        else if (acordes.length < 4 || !est) linha.situacao = 'poucos acordes reconhecidos: não gravado'
        else {
          const seguro = est.folga >= 1.5 && est.total >= 6
          Object.assign(linha, { tom: est.tom, confianca: seguro ? 'boa' : 'baixa', situacao: GRAVAR ? 'gravado' : 'ok (teste)' })
          if (GRAVAR) {
            // tom só muda se ainda não foi conferido à mão; a cifra sempre fica no tom estimado
            const campos = { cifra: texto }
            if (m.tom_revisar || REFAZER) Object.assign(campos, { tom: est.tom, tom_revisar: !seguro })
            const { error: e } = await supabase.from('musicas').update(campos).eq('id', m.id)
            if (e) throw new Error(e.message)
          }
        }
      } catch (e) { linha.situacao = `erro: ${e.message}` }
      resumo.push(linha)
      console.log(`${m.titulo}: ${linha.situacao}${linha.tom ? ` (tom ${linha.tom}, ${linha.confianca})` : ''}`)
      await new Promise(r => setTimeout(r, 300))
    }
  }))
  resumo.sort((a, b) => a.titulo.localeCompare(b.titulo, 'pt-BR', { numeric: true }))
  writeFileSync('scripts/saida/cifras.csv', '\uFEFF' + ['titulo;tom;confianca;acordes;situacao', ...resumo.map(r => [r.titulo, r.tom, r.confianca, r.acordes, r.situacao].join(';'))].join('\n'))
  console.log('\nResumo em scripts/saida/cifras.csv; textos extraídos em scripts/saida/cifras/.')
}

if (process.argv[1] && import.meta.url.endsWith(process.argv[1].replace(/\\/g, '/').split('/').pop())) {
  main().catch(e => { console.error(e.message); process.exit(1) })
}