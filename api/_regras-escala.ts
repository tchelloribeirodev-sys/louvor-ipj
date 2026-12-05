// Regras obrigatórias aplicadas DEPOIS da resposta da IA (a IA é só uma sugestão; aqui está a garantia).
export type Item = { funcao: string; membro_id: string; motivo?: string }
export interface MembroR { id: string; nome: string; genero: string | null; tipo_vocal: string | null }
export interface Contexto {
  membros: MembroR[]
  nivel: (membroId: string, funcao: string) => number | null // null = não cadastrado nessa função
  indisponivel: (membroId: string, data: string) => boolean
  carga: Map<string, number> // quantas vezes já foi escalado neste resultado (desempate)
}
const INSTRUMENTOS = ['Violão', 'Guitarra', 'Baixo', 'Teclado', 'Bateria']

export function aplicarRegras(entrada: Item[], data: string, ctx: Contexto) {
  let it = [...entrada]
  const avisos: string[] = []
  const nome = (id: string) => ctx.membros.find(m => m.id === id)?.nome ?? id
  const tem = (f: string) => it.find(e => e.funcao === f)

  // 1) Ninguém em dois instrumentos no mesmo dia (vale o primeiro)
  const comInstrumento = new Set<string>()
  it = it.filter(e => {
    if (!INSTRUMENTOS.includes(e.funcao)) return true
    if (comInstrumento.has(e.membro_id)) { avisos.push(`${nome(e.membro_id)} estava em dois instrumentos; mantido só o primeiro.`); return false }
    comInstrumento.add(e.membro_id); return true
  })

  // 2) Violão ou guitarra, nunca os dois (vale o violão)
  if (tem('Violão') && tem('Guitarra')) {
    const g = tem('Guitarra')!
    it = it.filter(e => e !== g)
    avisos.push(`Violão e guitarra juntos: ${nome(g.membro_id)} saiu da guitarra.`)
  }

  // 3) Quem está na bateria não canta no mesmo dia
  const baterista = tem('Bateria')?.membro_id
  if (baterista && it.some(e => e.funcao === 'Vocal' && e.membro_id === baterista)) {
    it = it.filter(e => !(e.funcao === 'Vocal' && e.membro_id === baterista))
    avisos.push(`${nome(baterista)} toca bateria e não canta no mesmo dia; saiu do vocal.`)
  }

  // 4) Tecladista iniciante exige violão avançado; se não houver, troca o tecladista
  const tec = tem('Teclado')
  if (tec && ctx.nivel(tec.membro_id, 'Teclado') === 1) {
    const vio = tem('Violão')
    if (!(vio && ctx.nivel(vio.membro_id, 'Violão') === 3)) {
      const usados = new Set(it.map(e => e.membro_id))
      const cand = ctx.membros
        .filter(m => m.id !== tec.membro_id && !ctx.indisponivel(m.id, data) && !comInstrumento.has(m.id))
        .filter(m => (ctx.nivel(m.id, 'Teclado') ?? 0) >= 2)
        .sort((a, b) => (ctx.carga.get(a.id) ?? 0) - (ctx.carga.get(b.id) ?? 0) || (ctx.nivel(b.id, 'Teclado') ?? 0) - (ctx.nivel(a.id, 'Teclado') ?? 0))
        // quem já canta no dia tem a vantagem de não aumentar o time
        .sort((a, b) => Number(usados.has(b.id)) - Number(usados.has(a.id)) || 0)[0]
      if (cand) {
        it = it.map(e => (e === tec ? { funcao: 'Teclado', membro_id: cand.id, motivo: `Trocado automaticamente: o tecladista sugerido era iniciante e não havia violão avançado (${nome(tec.membro_id)}).` } : e))
        if (baterista === cand.id) it = it.filter(e => !(e.funcao === 'Vocal' && e.membro_id === cand.id))
        avisos.push(`${nome(tec.membro_id)} (teclado iniciante) sem violão avançado: trocado por ${cand.nome}.`)
      } else {
        avisos.push(`⚠ Teclado iniciante (${nome(tec.membro_id)}) sem violão avançado e sem outro tecladista disponível. Revise.`)
      }
    }
  }

  // Preferências: apenas avisam (não alteram a escala)
  if (!tem('Violão') && !tem('Guitarra')) avisos.push('Sem violão nem guitarra neste culto.')
  const vozes = it.filter(e => e.funcao === 'Vocal').map(e => ctx.membros.find(m => m.id === e.membro_id)).filter(Boolean) as MembroR[]
  if (vozes.length !== 4) avisos.push(`${vozes.length} voz(es) escalada(s) (meta: 4).`)
  const homens = vozes.filter(v => v.genero === 'M').length
  const mulheres = vozes.filter(v => v.genero === 'F')
  if (vozes.length === 4 && (homens !== 2 || mulheres.length !== 2)) avisos.push(`Vozes: ${homens} homem(ns) e ${mulheres.length} mulher(es) (meta: 2 e 2).`)
  const tipos = mulheres.map(m => m.tipo_vocal)
  if (mulheres.length === 2 && tipos[0] && tipos[1] && tipos[0] === tipos[1]) avisos.push(`As duas mulheres são ${tipos[0]}; ideal 1 soprano e 1 contralto.`)

  it.forEach(e => ctx.carga.set(e.membro_id, (ctx.carga.get(e.membro_id) ?? 0) + 1))
  return { escalados: it, avisos }
}
