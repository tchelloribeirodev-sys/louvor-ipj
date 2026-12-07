import { getDocument } from 'pdfjs-dist/legacy/build/pdf.mjs'
// @ts-ignore — sem tipos; importar o worker explicitamente faz a Vercel incluí-lo no pacote da função
import * as pdfWorker from 'pdfjs-dist/legacy/build/pdf.worker.mjs'
;(globalThis as any).pdfjsWorker = pdfWorker // o pdf.js usa este worker em vez de procurar o arquivo em disco

/* ---------- acordes e tom (mesma lógica do scripts/importar-drive.ts) ---------- */
const ACORDE = /^[A-G][#b]?(?:m|maj|min|dim|aug|sus|add|M|\d|[#b+()\-°])*(?:\/[A-G][#b]?\d*)?$/
const PC: Record<string, number> = { C: 0, 'C#': 1, Db: 1, D: 2, 'D#': 3, Eb: 3, E: 4, F: 5, 'F#': 6, Gb: 6, G: 7, 'G#': 8, Ab: 8, A: 9, 'A#': 10, Bb: 10, B: 11 }
const MAIORES = ['C', 'Db', 'D', 'Eb', 'E', 'F', 'F#', 'G', 'Ab', 'A', 'Bb', 'B']
const MENORES = MAIORES.map(k => k + 'm')
type Qual = 'maj' | 'min' | 'dim'

function analisar(t: string): { pc: number; q: Qual } | null {
  const m = t.split('/')[0].match(/^([A-G][#b]?)(.*)$/)
  if (!m || PC[m[1]] === undefined) return null
  const r = m[2]
  return { pc: PC[m[1]], q: /dim|°/.test(r) ? 'dim' : /^(m|min)(?!aj)/.test(r) ? 'min' : 'maj' }
}
const GRAUS_MAIOR: Record<number, Qual[]> = { 0: ['maj'], 2: ['min'], 4: ['min'], 5: ['maj'], 7: ['maj'], 9: ['min'], 11: ['dim'] }
const GRAUS_MENOR: Record<number, Qual[]> = { 0: ['min'], 2: ['dim'], 3: ['maj'], 5: ['min'], 7: ['min', 'maj'], 8: ['maj'], 10: ['maj'] }

export function estimarTom(acordes: string[]) {
  const cs = acordes.map(analisar).filter((x): x is { pc: number; q: Qual } => !!x)
  if (cs.length === 0) return null
  const cand: { tom: string; pontos: number }[] = []
  for (let t = 0; t < 12; t++) for (const menor of [false, true]) {
    const graus = menor ? GRAUS_MENOR : GRAUS_MAIOR
    const qT: Qual = menor ? 'min' : 'maj'
    let pontos = 0
    for (const c of cs) {
      const rel = (c.pc - t + 12) % 12
      pontos += graus[rel]?.includes(c.q) ? 1 : -0.6
      if (rel === 0 && c.q === qT) pontos += 0.15
    }
    const ton = (c: { pc: number; q: Qual }) => (c.pc - t + 12) % 12 === 0 && c.q === qT
    if (ton(cs[0])) pontos += 2
    if (ton(cs[cs.length - 1])) pontos += 3
    cand.push({ tom: (menor ? MENORES : MAIORES)[t], pontos })
  }
  cand.sort((a, b) => b.pontos - a.pontos)
  return { tom: cand[0].tom, folga: cand[0].pontos - cand[1].pontos, alternativa: cand[1].tom, total: cs.length }
}

/* ---------- PDF -> cifra no formato [acorde]sílaba ---------- */
interface Letra { ch: string; x: number }

/** Reconstrói a linha como caracteres com posição horizontal (itens do PDF espaçam as letras de forma uniforme). */
function montarLinha(itens: { x: number; w: number; s: string }[]): Letra[] {
  const out: Letra[] = []
  let fimAnterior = -Infinity
  for (const it of itens.sort((a, b) => a.x - b.x)) {
    const larg = it.s.length ? it.w / it.s.length : 0
    if (out.length && it.x - fimAnterior > Math.max(larg, 1) * 0.6 && out[out.length - 1].ch !== ' ') out.push({ ch: ' ', x: fimAnterior })
    for (let i = 0; i < it.s.length; i++) out.push({ ch: it.s[i], x: it.x + i * larg })
    fimAnterior = it.x + it.w
  }
  return out
}
const texto = (l: Letra[]) => l.map(c => c.ch).join('')
const tokens = (l: Letra[]) => [...texto(l).matchAll(/\S+/g)].map(m => ({ t: m[0], x: l[m.index!].x }))
const ehLinhaAcordes = (l: Letra[]) => {
  const tk = tokens(l)
  if (!tk.length) return false
  if (tk.length === 1 && /^[AE]$/.test(tk[0].t)) return false // "A"/"E" soltos costumam ser letra
  return tk.every(x => ACORDE.test(x.t))
}

type ItemPdf = { x: number; y: number; w: number; s: string }

/** Procura a "calha" entre duas colunas: faixa vertical sem texto no meio da página.
 *  Itens que atravessam a calha só são aceitos no topo (título). Retorna a posição x da calha ou null. */
export function acharCalha(itens: ItemPdf[], larg: number, alt: number): number | null {
  if (itens.length < 12) return null
  const topo = alt * 0.88
  const corpo = itens.filter(i => i.y < topo)
  let melhor: { x: number; folga: number } | null = null
  for (let x = larg * 0.3; x <= larg * 0.7; x += 2) {
    if (corpo.some(i => i.x < x && i.x + i.w > x)) continue // alguém atravessa: não é calha
    const esq = corpo.filter(i => i.x + i.w <= x), dir = corpo.filter(i => i.x >= x)
    if (esq.length < 6 || dir.length < 6) continue
    const folga = Math.min(...dir.map(i => i.x)) - Math.max(...esq.map(i => i.x + i.w))
    if (folga >= 10 && (!melhor || folga > melhor.folga)) melhor = { x: x, folga }
  }
  if (!melhor) return null
  // posição central da folga
  const esq = corpo.filter(i => i.x + i.w <= melhor!.x), dir = corpo.filter(i => i.x >= melhor!.x)
  return (Math.max(...esq.map(i => i.x + i.w)) + Math.min(...dir.map(i => i.x))) / 2
}

/** Agrupa itens em linhas (mesma altura), de cima para baixo. */
function emLinhas(itens: ItemPdf[]): Letra[][] {
  const porY: { y: number; itens: { x: number; w: number; s: string }[] }[] = []
  for (const it of itens) {
    const g = porY.find(l => Math.abs(l.y - it.y) <= 2.5)
    const item = { x: it.x, w: it.w, s: it.s }
    if (g) g.itens.push(item); else porY.push({ y: it.y, itens: [item] })
  }
  porY.sort((a, b) => b.y - a.y)
  // PDF não guarda linhas vazias: um espaço bem maior que o normal entre linhas indica quebra de estrofe
  const gaps = porY.slice(1).map((l, i) => porY[i].y - l.y).sort((x, y) => x - y)
  const tipico = gaps.length ? gaps[Math.floor(gaps.length / 2)] : 0
  const saida: Letra[][] = []
  porY.forEach((l, i) => {
    if (i > 0 && tipico > 0 && porY[i - 1].y - l.y > tipico * 1.7) saida.push([])
    saida.push(montarLinha(l.itens))
  })
  return saida
}

export async function pdfParaCifra(dados: Uint8Array) {
  const pdf = await getDocument({ data: dados, useSystemFonts: true, verbosity: 0 }).promise
  const linhas: Letra[][] = []
  let caracteres = 0
  let colunasDetectadas = 0
  for (let p = 1; p <= pdf.numPages; p++) {
    const pagina = await pdf.getPage(p)
    const [, , larg, alt] = pagina.view
    const { items } = await pagina.getTextContent()
    const todos: ItemPdf[] = []
    for (const it of items as any[]) {
      const s: string = it.str ?? ''
      if (!s.trim()) continue
      caracteres += s.length
      todos.push({ x: it.transform[4], y: it.transform[5], w: it.width ?? s.length * 5, s })
    }
    const calha = acharCalha(todos, larg, alt)
    if (calha === null) {
      emLinhas(todos).forEach(l => linhas.push(l))
    } else {
      colunasDetectadas++
      // título (itens que atravessam a calha no topo) -> coluna da esquerda -> coluna da direita
      const cabecalho = todos.filter(i => i.x < calha && i.x + i.w > calha)
      const esq = todos.filter(i => !cabecalho.includes(i) && i.x + i.w / 2 < calha)
      const dir = todos.filter(i => !cabecalho.includes(i) && i.x + i.w / 2 >= calha)
      emLinhas(cabecalho).forEach(l => linhas.push(l))
      const sep = () => { const v: Letra[] & { suave?: boolean } = []; v.suave = true; linhas.push(v) } // separa sem abrir linha em branco
      sep(); emLinhas(esq).forEach(l => linhas.push(l)); sep(); emLinhas(dir).forEach(l => linhas.push(l))
    }
    linhas.push([]) // quebra entre páginas
  }

  const out: string[] = []
  const acordes: string[] = []
  for (let i = 0; i < linhas.length; i++) {
    const l = linhas[i]
    if (!l.length) { if (!(l as any).suave && out.length && out[out.length - 1] !== '') out.push(''); continue }
    if (!ehLinhaAcordes(l)) { out.push(texto(l).trim()); continue }
    const tk = tokens(l)
    acordes.push(...tk.map(x => x.t))
    const prox = linhas[i + 1]
    if (!prox || !prox.length || ehLinhaAcordes(prox)) { out.push(tk.map(x => `[${x.t}]`).join(' ')); continue }
    // acorde vai antes do caractere da letra mais próximo da sua posição
    const pos = new Map<number, string>()
    for (const { t, x } of tk) {
      let melhor = 0, dist = Infinity
      prox.forEach((c, k) => { const d = Math.abs(c.x - x); if (d < dist) { dist = d; melhor = k } })
      if (x > prox[prox.length - 1].x + 3) melhor = prox.length // depois do fim da letra
      pos.set(melhor, (pos.get(melhor) ?? '') + `[${t}]`)
    }
    let r = ''
    for (let k = 0; k <= prox.length; k++) r += (pos.get(k) ?? '') + (prox[k]?.ch ?? '')
    out.push(r.replace(/\s+$/, ''))
    i++
  }
  const cifra = out.join('\n').replace(/\n{3,}/g, '\n\n').trim()
  return { cifra, acordes, caracteres, colunas: colunasDetectadas, tom: estimarTom(acordes) }
}
