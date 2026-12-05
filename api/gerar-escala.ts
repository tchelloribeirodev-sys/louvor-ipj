import type { VercelRequest, VercelResponse } from '@vercel/node'
import { admin, decifrar, ErroHttp, exigirLider } from './_lib.js'
import { aplicarRegras } from './_regras-escala.js'

const NIVEIS_TXT: Record<number, string> = {
  1: 'Iniciante',
  2: 'Intermediário',
  3: 'Avançado',
}

const GENERO_TXT: Record<string, string> = {
  M: 'Masculino (Homem)',
  F: 'Feminino (Mulher)',
}

const MODELOS_VALIDOS = new Set([
  'gemini-3.5-flash-lite',
  'gemini-3.5-flash',
  'gemini-2.5-flash-lite',
  'gemini-2.5-pro',
])

const SCHEMA_RESPOSTA = {
  type: 'OBJECT',
  properties: {
    observacoes_gerais: { type: 'STRING' },
    cultos: {
      type: 'ARRAY',
      items: {
        type: 'OBJECT',
        properties: {
          culto_id: { type: 'STRING' },
          justificativa: { type: 'STRING' },
          escalados: {
            type: 'ARRAY',
            items: {
              type: 'OBJECT',
              properties: {
                funcao: {
                  type: 'STRING',
                  enum: ['Vocal', 'Violão', 'Guitarra', 'Baixo', 'Teclado', 'Bateria'],
                },
                membro_id: { type: 'STRING' },
                motivo: { type: 'STRING' },
              },
              required: ['funcao', 'membro_id', 'motivo'],
            },
          },
        },
        required: ['culto_id', 'justificativa', 'escalados'],
      },
    },
  },
  required: ['observacoes_gerais', 'cultos'],
}

export default async function handler(req: VercelRequest, res: VercelResponse) {
  if (req.method !== 'POST') return res.status(405).json({ erro: 'Método não permitido.' })

  try {
    await exigirLider(req)

    const b = req.body ?? {}
    const cultoIds = Array.isArray(b.culto_ids) ? b.culto_ids.map(String) : []
    const qtdVocal = Math.max(1, Math.min(6, Number(b.qtd_vocal) || 2))
    const alvoHomens = Math.max(1, Math.min(5, Number(b.alvo_homens) || 2))
    const alvoMulheres = Math.max(1, Math.min(5, Number(b.alvo_mulheres) || 2))
    const homemAvancadoSozinho = b.homem_avancado_sozinho !== false
    const instrucaoExtra = String(b.instrucao_extra ?? '').trim()

    if (cultoIds.length === 0) {
      throw new ErroHttp(400, 'Selecione pelo menos um culto para gerar a escala.')
    }

    // 1. Configuração da IA
    const { data: cfg } = await admin
      .from('config_ia')
      .select('modelo, api_key_cripto, ativo')
      .eq('id', 1)
      .maybeSingle()

    if (!cfg?.api_key_cripto) {
      throw new ErroHttp(400, 'Configure a API Key do Gemini em Configurações > IA antes de gerar.')
    }
    if (!cfg.ativo) {
      throw new ErroHttp(400, 'A geração com IA está desativada em Configurações > IA.')
    }

    const apiKey = decifrar(cfg.api_key_cripto)
    const modeloBruto = String(cfg.modelo ?? '').trim().replace(/^models\//, '')
    const modelo = MODELOS_VALIDOS.has(modeloBruto) ? modeloBruto : 'gemini-3.5-flash-lite'

    // 2. Dados do banco: cultos alvo, membros ativos (não-som), habilidades, regras e indisponibilidades
    const [cultosRes, membrosRes, habsRes, regrasRes, indispRes] = await Promise.all([
      admin.from('cultos').select('id, data, titulo, tipo').in('id', cultoIds).order('data'),
      admin.from('membros').select('id, nome, genero, tipo_vocal, ativo, som').eq('ativo', true).eq('som', false).order('nome'),
      admin.from('membro_funcoes').select('membro_id, funcao, nivel'),
      admin.from('regras_escala').select('*').eq('ativo', true),
      admin.from('indisponibilidades').select('membro_id, data, motivo'),
    ])

    // Falha alta: antes um erro de permissão virava "lista vazia" e a IA nunca via as indisponibilidades.
    const falha = [cultosRes, membrosRes, habsRes, regrasRes, indispRes].find(r => r.error)
    if (falha?.error) {
      throw new ErroHttp(500, `Erro ao ler dados do banco: ${falha.error.message}. Se falar de "permission denied", rode supabase/16_correcoes_permissoes.sql.`)
    }

    const cultos = cultosRes.data ?? []
    const membros = membrosRes.data ?? []
    const habs = habsRes.data ?? []
    const regras = regrasRes.data ?? []
    const indisponibilidades = indispRes.data ?? []

    if (cultos.length === 0) throw new ErroHttp(404, 'Nenhum culto encontrado para os IDs informados.')
    if (membros.length === 0) throw new ErroHttp(400, 'Nenhum membro ativo disponível para escala.')

    const primeiraData = cultos[0].data

    // Busca cultos anteriores à primeira data do período para evitar repetição na virada do mês
    const { data: cultosAnteriores } = await admin
      .from('cultos')
      .select('id, data, titulo, tipo')
      .lt('data', primeiraData)
      .order('data', { ascending: false })
      .limit(4)

    const idsAnteriores = (cultosAnteriores ?? []).map(c => c.id)
    const { data: escalaAnterior } = idsAnteriores.length
      ? await admin.from('escala').select('culto_id, funcao, membro_id').in('culto_id', idsAnteriores)
      : { data: [] }

    const nomeMembro = (id: string) => membros.find(m => m.id === id)?.nome ?? id

    // Perfil estruturado da equipe com gênero, habilidades e datas indisponíveis
    const equipeEstruturada = membros.map(m => {
      const funcoes = habs
        .filter(h => h.membro_id === m.id)
        .map(h => ({
          funcao: h.funcao,
          nivel: h.nivel,
          nivel_descricao: NIVEIS_TXT[h.nivel] ?? 'Intermediário',
        }))

      const temNivelAvancado = funcoes.some(f => f.nivel === 3)
      const datasIndisponiveis = indisponibilidades
        .filter(i => i.membro_id === m.id)
        .map(i => ({ data: i.data, motivo: i.motivo || undefined }))

      return {
        membro_id: m.id,
        nome: m.nome,
        genero: m.genero ?? null,
        genero_descricao: m.genero ? GENERO_TXT[m.genero] : 'Não informado',
        tipo_vocal: m.tipo_vocal ?? null,
        possui_nivel_avancado: temNivelAvancado,
        funcoes,
        datas_indisponiveis: datasIndisponiveis,
      }
    })

    // Regras gerais e permanentes (estruturadas + regras livres de texto)
    const regrasGeraisPermanentes = regras.map(r => {
      if (r.tipo === 'nao_mesmo_dia') {
        return {
          tipo: 'PROIBIDO_MESMO_DIA',
          regra: `${nomeMembro(r.membro_a_id)} (${r.membro_a_id}) e ${nomeMembro(r.membro_b_id)} (${r.membro_b_id}) NÃO podem ser escalados no mesmo culto.`,
          observacao: r.descricao || undefined,
        }
      }
      if (r.tipo === 'mesmo_dia') {
        return {
          tipo: 'OBRIGATORIO_JUNTOS',
          regra: `${nomeMembro(r.membro_a_id)} (${r.membro_a_id}) e ${nomeMembro(r.membro_b_id)} (${r.membro_b_id}) DEVEM estar escalados no mesmo culto sempre que um deles for escalado.`,
          observacao: r.descricao || undefined,
        }
      }
      if (r.tipo === 'intervalo_domingos') {
        return {
          tipo: 'INTERVALO_DOMINGOS',
          regra: `Evitar que a mesma pessoa toque em mais de ${r.domingos_sem_repetir} domingo(s) consecutivo(s) (se tocou no domingo anterior, dar folga no seguinte).`,
          observacao: r.descricao || undefined,
        }
      }
      return {
        tipo: 'REGRA_LIVRE_GERAL',
        regra: r.descricao,
      }
    })

    const historicoRecente = (cultosAnteriores ?? []).reverse().map(c => ({
      data: c.data,
      titulo: c.titulo,
      escalados: (escalaAnterior ?? [])
        .filter(e => e.culto_id === c.id)
        .map(e => ({ funcao: e.funcao, membro_id: e.membro_id, nome: nomeMembro(e.membro_id) })),
    }))

    const criterioGenero = {
      alvo_homens_por_culto: alvoHomens,
      alvo_mulheres_por_culto: alvoMulheres,
      permitir_um_de_cada_quando_faltar_disponibilidade: true,
      homem_avancado_pode_ficar_sozinho: homemAvancadoSozinho,
      explicacao_homem_avancado: homemAvancadoSozinho
        ? 'Quando a escala tiver apenas 1 homem (genero === "M") e ele tiver nível Avançado (nivel === 3) em sua função, ele pode ficar sozinho sem precisar de outro homem.'
        : 'Priorizar manter a quantidade alvo de homens quando possível.',
    }

    const prompt = [
      'Você é um coordenador de escala de ministério de louvor.',
      'Monte uma escala equilibrada, justa e tecnicamente harmônica para os cultos solicitados.',
      '',
      'REGRAS OBRIGATÓRIAS:',
      '1. NUNCA escale um membro em um culto cuja data conste em "datas_indisponiveis" desse membro.',
      '2. Use APENAS membro_id e funcao válidos presentes na lista de equipe abaixo. Nunca escale alguém em uma função que não está cadastrada para essa pessoa.',
      `3. Para cada culto, escale aproximadamente ${qtdVocal} pessoa(s) em "Vocal" (se houver pessoas disponíveis e habilitadas) e no máximo 1 pessoa por instrumento ("Violão", "Guitarra", "Baixo", "Teclado", "Bateria").`,
      '4. Respeite o equilíbrio de gênero configurado em "criterio_genero": padrão de até/cerca de 2 homens e 2 mulheres por culto, permitindo 1 homem ou 1 mulher quando houver falta de disponibilidade ou quando se aplicar a regra de homem de nível Avançado sozinho.',
      '5. Uma pessoa NUNCA pode estar em dois instrumentos no mesmo culto. Quem toca bateria NUNCA canta no mesmo culto. Violão e guitarra NUNCA no mesmo culto: escale um OU o outro. Os demais instrumentistas podem também cantar.',
      '5b. Se o tecladista (função "Teclado") for nível Iniciante, o violão do culto deve ser nível Avançado; se não for possível, troque o tecladista por outro de nível Intermediário ou Avançado.',
      '5c. PREFERÊNCIAS (nesta ordem, cumpra o que for possível sem quebrar as regras obrigatórias e explique o que ficou de fora): 4 vozes por culto, sendo 2 homens e 2 mulheres; entre as 2 mulheres, uma "soprano" e uma "contralto" (campo tipo_vocal); equilíbrio de carga entre membros.',
      '6. Distribua a carga de forma equilibrada entre todos os membros ativos ao longo do período.',
      '7. Respeite rigorosamente as regras gerais permanentes (pares proibidos/obrigatórios, intervalo entre domingos considerando também o histórico recente e todas as regras livres de equilíbrio técnico por nível).',
      '8. Aplique também a instrução específica do mês (se informada) como diretriz pontual deste período.',
      '8b. Para CADA pessoa escalada, preencha "motivo" com 1 ou 2 frases em português: por que ela foi escolhida para essa função neste culto (nível técnico, equilíbrio com os demais, carga/descanso recente, gênero ou tipo vocal, regra aplicada) e, se relevante, por que preterimos alternativas óbvias. Seja específico e honesto; não invente fatos que não estejam nos dados.',
      '9. No campo "justificativa" de cada culto, explique brevemente em português como o nível técnico, o equilíbrio de homens/mulheres e as regras foram atendidos.',
      '',
      instrucaoExtra
        ? `INSTRUÇÃO ESPECÍFICA APENAS PARA ESTE MÊS:\n${instrucaoExtra}\n`
        : '',
      'DADOS (JSON):',
      JSON.stringify({
        cultos_para_escalar: cultos,
        criterio_genero: criterioGenero,
        regras_gerais_permanentes: regrasGeraisPermanentes,
        instrucao_especifica_do_mes: instrucaoExtra || null,
        historico_cultos_anteriores: historicoRecente,
        equipe_disponivel: equipeEstruturada,
      }),
    ].join('\n')

    const url = `https://generativelanguage.googleapis.com/v1beta/models/${encodeURIComponent(modelo)}:generateContent`
    const resp = await fetch(url, {
      method: 'POST',
      headers: {
        'Content-Type': 'application/json',
        'x-goog-api-key': apiKey,
      },
      body: JSON.stringify({
        contents: [{ parts: [{ text: prompt }] }],
        generationConfig: {
          temperature: 0.35,
          responseMimeType: 'application/json',
          responseSchema: SCHEMA_RESPOSTA,
        },
      }),
    })

    if (!resp.ok) {
      const errBody = await resp.json().catch(() => ({}))
      const msg = errBody?.error?.message || `HTTP ${resp.status}`
      if (resp.status === 429) {
        throw new ErroHttp(429, 'Limite de requisições do Gemini atingido. Aguarde alguns segundos e tente novamente.')
      }
      throw new ErroHttp(502, `Erro na API do Gemini (${modelo}): ${msg}`)
    }

    const json = await resp.json()
    const texto = json?.candidates?.[0]?.content?.parts?.[0]?.text
    if (!texto) {
      throw new ErroHttp(502, 'O Gemini retornou uma resposta vazia.')
    }

    const resultado = JSON.parse(texto) as {
      observacoes_gerais: string
      cultos: {
        culto_id: string
        justificativa: string
        escalados: { funcao: string; membro_id: string; motivo?: string }[]
      }[]
    }

    // Bloqueio final de segurança: impede IDs inválidos e membros indisponíveis na data
    const indisponiveisChaves = new Set(
      indisponibilidades.map(i => `${i.membro_id}|${i.data}`),
    )
    const dataPorCultoId = new Map(cultos.map(c => [c.id, c.data]))

    const idsCultosValidos = new Set(cultos.map(c => c.id))
    const idsMembrosValidos = new Set(membros.map(m => m.id))

    const cultosLimpos = (resultado.cultos ?? [])
      .filter(c => idsCultosValidos.has(c.culto_id))
      .map(c => {
        const dataCulto = dataPorCultoId.get(c.culto_id) ?? ''
        return {
          culto_id: c.culto_id,
          justificativa: c.justificativa ?? '',
          escalados: (c.escalados ?? []).filter(
            (e, i, lista) =>
              idsMembrosValidos.has(e.membro_id) &&
              !indisponiveisChaves.has(`${e.membro_id}|${dataCulto}`) &&
              lista.findIndex(x => x.membro_id === e.membro_id && x.funcao === e.funcao) === i,
          ),
        }
      })

    const removidos = (resultado.cultos ?? []).reduce((n, c) => n + (c.escalados?.length ?? 0), 0) - cultosLimpos.reduce((n, c) => n + c.escalados.length, 0)
    // Regras obrigatórias garantidas no servidor, independente do que a IA respondeu
    const nivelDe = (mid: string, f: string) => habs.find(h => h.membro_id === mid && h.funcao === f)?.nivel ?? null
    const carga = new Map<string, number>()
    const cultosFinais = cultosLimpos.map(c => {
      const r = aplicarRegras(c.escalados, dataPorCultoId.get(c.culto_id) ?? '', {
        membros: membros.map(m => ({ id: m.id, nome: m.nome, genero: m.genero ?? null, tipo_vocal: m.tipo_vocal ?? null })),
        nivel: nivelDe,
        indisponivel: (mid, d) => indisponiveisChaves.has(`${mid}|${d}`),
        carga,
      })
      return {
        ...c,
        escalados: r.escalados,
        avisos: r.avisos,
        justificativa: [c.justificativa, ...r.avisos.map(a => `• ${a}`)].filter(Boolean).join('\n'),
      }
    })
    return res.json({
      aviso_servidor: removidos > 0 ? `${removidos} item(ns) da sugestão foram removidos automaticamente (indisponível na data, duplicado ou inválido).` : '',
      observacoes_gerais: resultado.observacoes_gerais ?? '',
      cultos: cultosFinais,
    })
  } catch (e) {
    const status = e instanceof ErroHttp ? e.status : 500
    return res.status(status).json({ erro: (e as Error).message })
  }
}