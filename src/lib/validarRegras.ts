import type { Culto, Membro, RegraEscala, Habilidade, Indisponibilidade } from '../types'

export interface ItemSugerido {
  culto_id: string
  funcao: string
  membro_id: string
}

export interface ConflitoRegra {
  culto_id: string
  culto_titulo: string
  data: string
  mensagem: string
}

export function validarEscalaContraRegras(
  cultosOrdenados: Culto[],
  itens: ItemSugerido[],
  regras: RegraEscala[],
  membros: Membro[],
): ConflitoRegra[] {
  const conflitos: ConflitoRegra[] = []
  const ativas = regras.filter(r => r.ativo)
  const nome = (id: string) => membros.find(m => m.id === id)?.nome ?? 'Membro'

  const membrosPorCulto = new Map<string, Set<string>>()
  for (const c of cultosOrdenados) {
    membrosPorCulto.set(
      c.id,
      new Set(itens.filter(i => i.culto_id === c.id).map(i => i.membro_id)),
    )
  }

  for (const c of cultosOrdenados) {
    const presentes = membrosPorCulto.get(c.id) ?? new Set<string>()

    for (const r of ativas) {
      if (r.tipo === 'nao_mesmo_dia' && r.membro_a_id && r.membro_b_id) {
        if (presentes.has(r.membro_a_id) && presentes.has(r.membro_b_id)) {
          conflitos.push({
            culto_id: c.id,
            culto_titulo: c.titulo,
            data: c.data,
            mensagem: `${nome(r.membro_a_id)} e ${nome(r.membro_b_id)} estão escalados no mesmo dia (${c.data}).`,
          })
        }
      }

      if (r.tipo === 'mesmo_dia' && r.membro_a_id && r.membro_b_id) {
        const temA = presentes.has(r.membro_a_id)
        const temB = presentes.has(r.membro_b_id)
        if (temA !== temB) {
          conflitos.push({
            culto_id: c.id,
            culto_titulo: c.titulo,
            data: c.data,
            mensagem: `${nome(r.membro_a_id)} e ${nome(r.membro_b_id)} precisam estar juntos no mesmo dia (${c.data}).`,
          })
        }
      }
    }
  }

  // Verifica domingos consecutivos (cultos do tipo 'culto' em domingo)
  const domingos = cultosOrdenados.filter(c => {
    const diaSemana = new Date(c.data + 'T12:00').getDay()
    return c.tipo === 'culto' && diaSemana === 0
  })

  const regrasDomingos = ativas.filter(r => r.tipo === 'intervalo_domingos')
  for (const r of regrasDomingos) {
    const janela = Math.max(1, r.domingos_sem_repetir)
    for (let i = 0; i < domingos.length; i++) {
      const atual = domingos[i]
      const presentesAtual = membrosPorCulto.get(atual.id) ?? new Set<string>()
      for (const mId of presentesAtual) {
        // Olha até `janela` domingos anteriores consecutivos
        let repetiuEmSeguidos = false
        for (let passo = 1; passo <= janela; passo++) {
          const prev = domingos[i - passo]
          if (!prev) break
          const presentesPrev = membrosPorCulto.get(prev.id) ?? new Set<string>()
          if (presentesPrev.has(mId)) {
            repetiuEmSeguidos = true
          } else {
            break
          }
        }
        if (repetiuEmSeguidos) {
          conflitos.push({
            culto_id: atual.id,
            culto_titulo: atual.titulo,
            data: atual.data,
            mensagem: `${nome(mId)} aparece em domingos consecutivos além do limite configurado em ${atual.data}.`,
          })
        }
      }
    }
  }

  return conflitos
}

export function validarDisponibilidadeEGenero(
  culto: Culto,
  membroIdsEscalados: string[],
  membros: Membro[],
  habs: Habilidade[],
  indisponibilidades: Indisponibilidade[],
  opcoes: {
    alvoHomens: number
    alvoMulheres: number
    homemAvancadoPodeFicarSozinho: boolean
  },
): string[] {
  const avisos: string[] = []
  const nome = (id: string) => membros.find(m => m.id === id)?.nome ?? 'Membro'

  // 1. Checa quem marcou indisponibilidade na data do culto
  for (const mId of membroIdsEscalados) {
    const indisp = indisponibilidades.find(i => i.membro_id === mId && i.data === culto.data)
    if (indisp) {
      avisos.push(
        `${nome(mId)} marcou indisponibilidade em ${culto.data}${indisp.motivo ? ` (${indisp.motivo})` : ''}.`,
      )
    }
  }

  // 2. Checa equilíbrio de homens (M) e mulheres (F)
  const escaladosObj = membroIdsEscalados
    .map(id => membros.find(m => m.id === id))
    .filter((m): m is Membro => !!m)

  const homens = escaladosObj.filter(m => m.genero === 'M')
  const mulheres = escaladosObj.filter(m => m.genero === 'F')

  const temHomemAvancado = homens.some(h =>
    habs.some(hb => hb.membro_id === h.id && hb.nivel === 3),
  )

  const homemSozinhoPermitido =
    homens.length === 1 && opcoes.homemAvancadoPodeFicarSozinho && temHomemAvancado

  if (homens.length < opcoes.alvoHomens && !homemSozinhoPermitido && homens.length !== 1) {
    avisos.push(
      `Culto ${culto.data}: ${homens.length} homem(ns) escalado(s) (alvo: ${opcoes.alvoHomens}).`,
    )
  }

  if (mulheres.length < opcoes.alvoMulheres && mulheres.length !== 1) {
    avisos.push(
      `Culto ${culto.data}: ${mulheres.length} mulher(es) escalada(s) (alvo: ${opcoes.alvoMulheres}).`,
    )
  }

  return avisos
}