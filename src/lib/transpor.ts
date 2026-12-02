const SUSTENIDOS = ['C', 'C#', 'D', 'D#', 'E', 'F', 'F#', 'G', 'G#', 'A', 'A#', 'B']
const BEMOIS = ['C', 'Db', 'D', 'Eb', 'E', 'F', 'Gb', 'G', 'Ab', 'A', 'Bb', 'B']
const INDICE: Record<string, number> = {
  C: 0, 'C#': 1, Db: 1, D: 2, 'D#': 3, Eb: 3, E: 4, F: 5, 'F#': 6, Gb: 6, G: 7, 'G#': 8, Ab: 8, A: 9, 'A#': 10, Bb: 10, B: 11,
}
const TONS_BEMOL = ['F', 'Bb', 'Eb', 'Ab', 'Db', 'Gb', 'Dm', 'Gm', 'Cm', 'Fm', 'Bbm', 'Ebm']
const ACORDE = /^[A-G][#b]?(?:m|maj|min|dim|aug|sus|add|M|\d|[#b+()\-])*(?:\/[A-G][#b]?)?$/

export const TONS = ['C', 'Db', 'D', 'Eb', 'E', 'F', 'F#', 'G', 'Ab', 'A', 'Bb', 'B']

const raiz = (tom: string) => tom.match(/^[A-G][#b]?/)?.[0] ?? 'C'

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
export function transporCifra(cifra: string, tomOriginal: string, tomDestino: string) {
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