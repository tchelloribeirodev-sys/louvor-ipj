// Gera a(s) imagem(ns) da escala + repertório: um culto por coluna, lado a lado (como nas planilhas da equipe).
export interface CultoImg {
  data: string // AAAA-MM-DD
  titulo: string
  instrumentos: Partial<Record<'Bateria' | 'Baixo' | 'Violão' | 'Teclado' | 'Guitarra', string[]>>
  vozes: string[]
  musicas: string[]
}

const AZUL = '#14246B', LARANJA = '#F29100', TEXTO = '#1b1f2a', LINHA = '#d7dbe8', FAIXA = '#eef0f8'
const POR_IMAGEM = 4 // colunas por imagem (um mês normal tem 4 domingos)
const L_ROT = 128, L_COL = 272, ALT = 50, TOPO = 178, MARGEM = 24
const INSTR = ['Bateria', 'Baixo', 'Violão', 'Teclado', 'Guitarra'] as const

const dia = (d: string) => new Date(d + 'T12:00').toLocaleDateString('pt-BR', { day: '2-digit', month: '2-digit' })
const semana = (d: string) => new Date(d + 'T12:00').toLocaleDateString('pt-BR', { weekday: 'long' })

function carregarLogo(): Promise<HTMLImageElement | null> {
  return new Promise(res => {
    const img = new Image()
    img.onload = () => res(img)
    img.onerror = () => res(null)
    img.src = '/logo-ipj-128.png'
  })
}

/** Escreve o texto reduzindo a fonte até caber; se ainda não couber, corta com reticências. */
function textoAjustado(ctx: CanvasRenderingContext2D, t: string, x: number, y: number, larg: number, peso = '', base = 24, alinhar: CanvasTextAlign = 'center') {
  let tam = base
  ctx.font = `${peso} ${tam}px system-ui, -apple-system, Segoe UI, Roboto, sans-serif`.trim()
  while (ctx.measureText(t).width > larg && tam > 15) { tam--; ctx.font = `${peso} ${tam}px system-ui, -apple-system, Segoe UI, Roboto, sans-serif`.trim() }
  let s = t
  while (ctx.measureText(s).width > larg && s.length > 1) s = s.slice(0, -1)
  if (s !== t) s = s.slice(0, -1) + '…'
  ctx.textAlign = alinhar
  ctx.fillText(s, x, y)
}

function desenhar(cultos: CultoImg[], logo: HTMLImageElement | null, parte: number, partes: number): Promise<Blob> {
  const instr = INSTR.filter(f => cultos.some(c => (c.instrumentos[f] ?? []).length))
  const nVoz = Math.max(0, ...cultos.map(c => c.vozes.length))
  const nMus = Math.max(0, ...cultos.map(c => c.musicas.length))
  const linhas = (instr.length ? instr.length + 1 : 0) + (nVoz ? nVoz + 1 : 0) + (nMus ? nMus + 1 : 0)
  const larg = L_ROT + L_COL * cultos.length + MARGEM * 2
  const alt = TOPO + linhas * ALT + 70
  const esc = 2 // nítido em telas de celular
  const cv = document.createElement('canvas')
  cv.width = larg * esc; cv.height = alt * esc
  const ctx = cv.getContext('2d')!
  ctx.scale(esc, esc)
  ctx.textBaseline = 'middle'

  ctx.fillStyle = '#fff'; ctx.fillRect(0, 0, larg, alt)
  // cabeçalho
  ctx.fillStyle = AZUL; ctx.fillRect(0, 0, larg, 100)
  ctx.fillStyle = LARANJA; ctx.fillRect(0, 100, larg, 6)
  if (logo) ctx.drawImage(logo, MARGEM, 14, 72, 72)
  ctx.fillStyle = '#fff'
  textoAjustado(ctx, 'Louvor IPJ', MARGEM + (logo ? 90 : 0), 38, larg / 2, 'bold', 34, 'left')
  ctx.fillStyle = '#c9d0f0'
  textoAjustado(ctx, 'Igreja Presbiteriana do Jabaquara', MARGEM + (logo ? 90 : 0), 72, larg / 2, '', 20, 'left')
  if (partes > 1) { ctx.fillStyle = '#c9d0f0'; textoAjustado(ctx, `${parte}/${partes}`, larg - MARGEM, 50, 100, '', 22, 'right') }

  // datas
  const x0 = MARGEM + L_ROT
  cultos.forEach((c, i) => {
    const cx = x0 + i * L_COL + L_COL / 2
    ctx.fillStyle = AZUL
    textoAjustado(ctx, dia(c.data), cx, 130, L_COL - 20, 'bold', 32)
    ctx.fillStyle = '#5b6285'
    const sub = c.titulo && c.titulo.toLowerCase() !== 'culto' ? `${semana(c.data)} · ${c.titulo}` : semana(c.data)
    textoAjustado(ctx, sub, cx, 160, L_COL - 20, '', 19)
  })

  let y = TOPO + 8
  const faixa = (nome: string) => {
    ctx.fillStyle = AZUL; ctx.fillRect(MARGEM, y, larg - MARGEM * 2, ALT - 6)
    ctx.fillStyle = '#fff'; textoAjustado(ctx, nome, larg / 2, y + (ALT - 6) / 2, larg - 80, 'bold', 26)
    y += ALT
  }
  const linha = (rot: string, vals: string[], i: number) => {
    if (i % 2 === 0) { ctx.fillStyle = FAIXA; ctx.fillRect(MARGEM, y, larg - MARGEM * 2, ALT) }
    ctx.fillStyle = LARANJA; ctx.fillRect(MARGEM, y, 6, ALT)
    ctx.fillStyle = AZUL; textoAjustado(ctx, rot, MARGEM + 18, y + ALT / 2, L_ROT - 24, 'bold', 20, 'left')
    ctx.fillStyle = TEXTO
    vals.forEach((v, k) => v && textoAjustado(ctx, v, x0 + k * L_COL + L_COL / 2, y + ALT / 2, L_COL - 16, '', 22))
    ctx.strokeStyle = LINHA; ctx.beginPath(); ctx.moveTo(MARGEM, y + ALT); ctx.lineTo(larg - MARGEM, y + ALT); ctx.stroke()
    y += ALT
  }

  if (instr.length) {
    faixa('Instrumentos')
    instr.forEach((f, i) => linha(f, cultos.map(c => (c.instrumentos[f] ?? []).join(', ')), i))
  }
  if (nVoz) {
    faixa('Vozes')
    for (let i = 0; i < nVoz; i++) linha('Voz', cultos.map(c => c.vozes[i] ?? ''), i)
  }
  if (nMus) {
    faixa('Músicas')
    for (let i = 0; i < nMus; i++) linha(`Música ${i + 1}`, cultos.map(c => c.musicas[i] ?? ''), i)
  }

  ctx.fillStyle = '#8a90a8'
  textoAjustado(ctx, 'Louvor IPJ', larg / 2, alt - 28, larg - 60, '', 18)
  return new Promise<Blob>((ok, falha) => cv.toBlob(b => (b ? ok(b) : falha(new Error('Não foi possível gerar a imagem.'))), 'image/png'))
}

/** Gera as imagens (3 cultos por imagem, lado a lado). */
export async function gerarImagensEscala(cultos: CultoImg[]): Promise<Blob[]> {
  const ordenados = [...cultos].sort((a, b) => a.data.localeCompare(b.data))
  const logo = await carregarLogo()
  const grupos: CultoImg[][] = []
  const n = ordenados.length, qtd = Math.max(1, Math.ceil(n / POR_IMAGEM)), tam = Math.ceil(n / qtd)
  for (let i = 0; i < n; i += tam) grupos.push(ordenados.slice(i, i + tam))
  return Promise.all(grupos.map((g, i) => desenhar(g, logo, i + 1, grupos.length)))
}

/** Compartilha (WhatsApp etc., no celular) ou baixa as imagens. Retorna 'compartilhado' | 'baixado' | 'cancelado'. */
export async function compartilharImagens(blobs: Blob[], nomeBase: string) {
  const arquivos = blobs.map((b, i) => new File([b], `${nomeBase}${blobs.length > 1 ? `-${i + 1}` : ''}.png`, { type: 'image/png' }))
  const nav = navigator as Navigator & { canShare?: (d: ShareData) => boolean }
  if (nav.share && nav.canShare?.({ files: arquivos })) {
    try { await nav.share({ files: arquivos, title: 'Escala Louvor IPJ' }); return 'compartilhado' as const }
    catch (e) { if ((e as DOMException).name === 'AbortError') return 'cancelado' as const }
  }
  baixarArquivos(arquivos)
  return 'baixado' as const
}

function baixarArquivos(arquivos: File[]) {
  arquivos.forEach((f, i) => setTimeout(() => {
    const a = document.createElement('a')
    a.href = URL.createObjectURL(f); a.download = f.name
    document.body.appendChild(a); a.click(); a.remove()
    setTimeout(() => URL.revokeObjectURL(a.href), 4000)
  }, i * 300)) // pequeno intervalo: o navegador bloqueia vários downloads simultâneos
}

/** Salva as imagens como arquivos PNG (sem abrir o compartilhamento). */
export function baixarImagens(blobs: Blob[], nomeBase: string) {
  baixarArquivos(blobs.map((b, i) => new File([b], `${nomeBase}${blobs.length > 1 ? `-${i + 1}` : ''}.png`, { type: 'image/png' })))
}
