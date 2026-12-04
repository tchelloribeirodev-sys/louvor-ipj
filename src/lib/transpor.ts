const SUSTENIDOS = ['C', 'C#', 'D', 'D#', 'E', 'F', 'F#', 'G', 'G#', 'A', 'A#', 'B']
const BEMOIS = ['C', 'Db', 'D', 'Eb', 'E', 'F', 'Gb', 'G', 'Ab', 'A', 'Bb', 'B']
const INDICE: Record<string, number> = {
  C: 0, 'C#': 1, Db: 1, D: 2, 'D#': 3, Eb: 3, E: 4, F: 5, 'F#': 6, Gb: 6, G: 7, 'G#': 8, Ab: 8, A: 9, 'A#': 10, Bb: 10, B: 11,
}
const TONS_BEMOL = ['F', 'Bb', 'Eb', 'Ab', 'Db', 'Gb', 'Dm', 'Gm', 'Cm', 'Fm', 'Bbm', 'Ebm']
const ACORDE = /^[A-G][#b]?(?:m|maj|min|dim|aug|sus|add|M|\d|[#b+()\-])*(?:\/[A-G][#b]?\d*)?$/

export const TONS = ['C', 'Db', 'D', 'Eb', 'E', 'F', 'F#', 'G', 'Ab', 'A', 'Bb', 'B']

const raiz = (tom: string) => tom.match(/^[A-G][#b]?/)?.[0] ?? 'C'

export const ehAcorde = (t: string) => ACORDE.test(t)

export const ehLinhaDeAcordes = (linha: string) => {
  const t = linha.trim()
  return t !== '' && t.split(/\s+/).every(x => ACORDE.test(x))
}

function transporLinha(linha: string, passos: number, bemol: boolean) {
  const tabela = bemol ? BEMOIS : SUSTENIDOS
  return linha.replace(/(\S+)(\s*)/g, (_m, token: string, espaco: string) => {
    const novo = token.replace(/[A-G][#b]?/g, n => tabela[(((INDICE[n] + passos) % 12) + 12) % 12])
    const largura = espaco.length ? Math.max(1, espaco.length + token.length - novo.length) : 0
    return novo + ' '.repeat(largura)
  })
}

/** Devolve a cifra (texto) transposta do tom original para o tom desejado. */
export function transporCifra(cifraBruta: string, tomOriginal: string, tomDestino: string) {
  const cifra = inlineParaDuasLinhas(cifraBruta)
  const passos = (((INDICE[raiz(tomDestino)] - INDICE[raiz(tomOriginal)]) % 12) + 12) % 12
  if (passos === 0) return cifra // mesmo tom: mantém a grafia original (Bb não vira A#)
  const bemol = TONS_BEMOL.includes(tomDestino)
  return cifra
    .split('\n')
    .map(l => (ehLinhaDeAcordes(l) ? transporLinha(l, passos, bemol) : l))
    .join('\n')
}

/** Opções de tom para os seletores (mantém o "m" se a música original for menor). */
export function opcoesTom(original: string) {
  const sufixo = original.endsWith('m') ? 'm' : ''
  const lista = TONS.map(t => t + sufixo)
  return lista.includes(original) ? lista : [original, ...lista]
}

const COL = /\[([^\]]*)\]/g

/** Linha com acordes entre colchetes ("Adora[G]dor") -> duas linhas: acordes em cima, letra embaixo, alinhados. */
function linhaInline(l: string): string {
  const achou = [...l.matchAll(COL)].some(m => ehAcorde(m[1].trim()))
  if (!achou) return l
  let letra = ''
  let acordes = ''
  let fim = 0
  for (const m of l.matchAll(COL)) {
    const ac = m[1].trim()
    letra += l.slice(fim, m.index)
    fim = m.index! + m[0].length
    if (!ehAcorde(ac)) { letra += m[0]; continue }
    if (acordes.length < letra.length) acordes += ' '.repeat(letra.length - acordes.length)
    else if (acordes.length > 0) acordes += ' ' // acorde colado no anterior: afasta um espaço
    acordes += ac
  }
  letra += l.slice(fim)
  if (letra.trim() === '') {
    // linha só de acordes: mantém o espaçamento digitado (sem os colchetes)
    return l.replace(/\]\[/g, '] [').replace(COL, (m, c) => (ehAcorde(c.trim()) ? c.trim() : m))
  }
  return acordes.trimEnd() + '\n' + letra
}

/** Converte todas as linhas no formato "[acorde]sílaba" para o formato de duas linhas. */
export const inlineParaDuasLinhas = (texto: string) => texto.split('\n').map(linhaInline).join('\n')

const ehSecaoTxt = (l: string) => /^\s*\[.*\]\s*$/.test(l)

/** Faz o caminho inverso (para abrir cifras antigas, de duas linhas, no editor de colchetes). */
export function duasLinhasParaInline(texto: string) {
  const L = texto.split('\n')
  const out: string[] = []
  for (let i = 0; i < L.length; i++) {
    const l = L[i]
    if (!ehLinhaDeAcordes(l)) { out.push(l); continue }
    const prox = L[i + 1]
    const temLetra = prox !== undefined && prox.trim() !== '' && !ehLinhaDeAcordes(prox) && !ehSecaoTxt(prox)
    if (!temLetra) { out.push(l.replace(/\S+/g, '[$&]')); continue }
    let letra = prox
    const pos = [...l.matchAll(/\S+/g)].reverse()
    for (const p of pos) {
      if (letra.length < p.index!) letra = letra.padEnd(p.index!)
      letra = letra.slice(0, p.index) + `[${p[0]}]` + letra.slice(p.index)
    }
    out.push(letra.trimEnd())
    i++
  }
  return out.join('\n')
}
