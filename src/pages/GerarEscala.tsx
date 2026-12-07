import { useCallback, useEffect, useMemo, useRef, useState, type FormEvent } from 'react'
import { supabase } from '../lib/supabase'
import { api } from '../lib/api'
import {
  FUNCOES,
  NIVEIS,
  type Culto,
  type EscalaItem,
  type Funcao,
  type Habilidade,
  type Indisponibilidade,
  type Membro,
  type RegraEscala,
} from '../types'
import SeletorMes, { filtrarMes, useFiltroMes } from '../components/SeletorMes'
import GerenciadorRegras from '../components/GerenciadorRegras'
import Icone from '../components/Icone'
import Avatar from '../components/Avatar'
import { avisar } from '../components/Avisos'
import { confirmar } from '../components/Confirmar'
import { validarDisponibilidadeEGenero, validarEscalaContraRegras } from '../lib/validarRegras'

const hoje = () => new Date().toLocaleDateString('en-CA', { timeZone: 'America/Sao_Paulo' })
const fmtData = (d: string) =>
  new Date(d + 'T12:00').toLocaleDateString('pt-BR', { weekday: 'short', day: '2-digit', month: '2-digit' })

interface CultoProposto {
  culto_id: string
  justificativa: string
  avisos?: string[]
  escalados: { funcao: Funcao; membro_id: string; motivo?: string }[]
}

export default function GerarEscala({ onIrParaEscala }: { onIrParaEscala: () => void }) {
  const [cultos, setCultos] = useState<Culto[]>([])
  const [membros, setMembros] = useState<Membro[]>([])
  const [habs, setHabs] = useState<Habilidade[]>([])
  const [regras, setRegras] = useState<RegraEscala[]>([])
  const [indisponibilidades, setIndisponibilidades] = useState<Indisponibilidade[]>([])
  const [escalaAtual, setEscalaAtual] = useState<EscalaItem[]>([])

  const filtro = useFiltroMes()
  const mesAtual = filtro.mes
  const setMes = filtro.setMes
  const mesIniciado = useRef(false)

  const [selecionados, setSelecionados] = useState<Record<string, boolean>>({})
  const [qtdVocal, setQtdVocal] = useState(2)
  const [alvoHomens, setAlvoHomens] = useState(2)
  const [alvoMulheres, setAlvoMulheres] = useState(2)
  const [homemAvancadoSozinho, setHomemAvancadoSozinho] = useState(true)

  // Regra livre (geral/permanente no banco)
  const [usarRegraLivre, setUsarRegraLivre] = useState(false)
  const [textoRegraLivre, setTextoRegraLivre] = useState('')
  const [salvandoRegraLivre, setSalvandoRegraLivre] = useState(false)
  const [chaveRegras, setChaveRegras] = useState(0)

  // Regra específica apenas para o mês em geração
  const [instrucaoExtra, setInstrucaoExtra] = useState('')

  const [gerando, setGerando] = useState(false)
  const [aplicando, setAplicando] = useState(false)

  const [obsGerais, setObsGerais] = useState('')
  const [proposta, setProposta] = useState<CultoProposto[] | null>(null)
  const [aba, setAba] = useState<'regras' | 'geracao' | 'previa' | 'justificativa'>('geracao')

  const carregar = useCallback(async () => {
    const [c, m, h, e, i] = await Promise.all([
      supabase.from('cultos').select('*').order('data'),
      supabase.from('membros').select('*').order('nome'),
      supabase.from('membro_funcoes').select('*'),
      supabase.from('escala').select('*'),
      supabase.from('indisponibilidades').select('*'),
    ])
    setCultos((c.data ?? []) as Culto[])
    setMembros((m.data ?? []) as Membro[])
    setHabs((h.data ?? []) as Habilidade[])
    setEscalaAtual((e.data ?? []) as EscalaItem[])
    setIndisponibilidades((i.data ?? []) as Indisponibilidade[])
  }, [])

  useEffect(() => {
    carregar()
  }, [carregar])

  // Define o mês inicial apenas uma vez quando os cultos carregam
  useEffect(() => {
    if (mesIniciado.current || cultos.length === 0) return
    mesIniciado.current = true
    const alvo = cultos.find(c => c.data >= hoje()) ?? cultos[cultos.length - 1]
    setMes(alvo.data.slice(0, 7))
  }, [cultos, setMes])

  const cultosDoMes = useMemo(() => filtrarMes(cultos, mesAtual), [cultos, mesAtual])

  // Ao trocar de mês, limpa a regra específica do mês anterior e pré-marca cultos ainda sem escala
  useEffect(() => {
    setInstrucaoExtra('')
    const mapa: Record<string, boolean> = {}
    for (const c of cultosDoMes) {
      const jaTemEscala = escalaAtual.some(e => e.culto_id === c.id)
      mapa[c.id] = !jaTemEscala
    }
    setSelecionados(mapa)
    setProposta(null)
    setAba(a => (a === 'previa' || a === 'justificativa' ? 'geracao' : a))
    setObsGerais('')
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [mesAtual, cultosDoMes])

  const ativos = useMemo(() => membros.filter(m => m.ativo && !m.som), [membros])

  const nivelDe = (membroId: string, funcao: Funcao) => {
    const h = habs.find(x => x.membro_id === membroId && x.funcao === funcao)
    return h ? NIVEIS[h.nivel - 1] : null
  }

  const habilitadosPara = (funcao: Funcao) =>
    ativos.filter(m => habs.some(h => h.membro_id === m.id && h.funcao === funcao))

  async function salvarRegraLivre(e: FormEvent) {
    e.preventDefault()
    const texto = textoRegraLivre.trim()
    if (!texto) return avisar('Digite a regra livre antes de salvar.', false)

    setSalvandoRegraLivre(true)
    const { error } = await supabase.from('regras_escala').insert({
      tipo: 'texto',
      membro_a_id: null,
      membro_b_id: null,
      domingos_sem_repetir: 1,
      descricao: texto,
      ativo: true,
    })
    setSalvandoRegraLivre(false)

    if (error) return avisar(error.message, false)

    setTextoRegraLivre('')
    setChaveRegras(k => k + 1)
    avisar('Regra livre adicionada às regras gerais da escala.')
  }

  async function gerar() {
    const ids = cultosDoMes.filter(c => selecionados[c.id]).map(c => c.id)
    if (ids.length === 0) return avisar('Selecione ao menos um culto do mês.', false)

    // Se o usuário digitou uma regra livre e esqueceu de clicar em incluir, inclui na hora como regra geral
    const pendenteLivre = usarRegraLivre ? textoRegraLivre.trim() : ''
    if (pendenteLivre) {
      const { error } = await supabase.from('regras_escala').insert({
        tipo: 'texto',
        membro_a_id: null,
        membro_b_id: null,
        domingos_sem_repetir: 1,
        descricao: pendenteLivre,
        ativo: true,
      })
      if (!error) {
        setTextoRegraLivre('')
        setChaveRegras(k => k + 1)
      }
    }

    setGerando(true)
    try {
      const resp = await api<{
        observacoes_gerais: string
        cultos: CultoProposto[]
      }>('gerar-escala', 'POST', {
        culto_ids: ids,
        qtd_vocal: qtdVocal,
        alvo_homens: alvoHomens,
        alvo_mulheres: alvoMulheres,
        homem_avancado_sozinho: homemAvancadoSozinho,
        instrucao_extra: instrucaoExtra,
      })
      setObsGerais(resp.observacoes_gerais)
      setProposta(resp.cultos)
      setAba('previa')
      avisar('Sugestão de escala gerada. Revise antes de aplicar.')
    } catch (e) {
      avisar((e as Error).message, false)
    }
    setGerando(false)
  }

  function trocarUnicoProposta(cultoId: string, funcao: Funcao, membroId: string) {
    setProposta(prev =>
      prev
        ? prev.map(c =>
            c.culto_id !== cultoId
              ? c
              : {
                  ...c,
                  escalados: [
                    ...c.escalados.filter(e => e.funcao !== funcao),
                    ...(membroId ? [{ funcao, membro_id: membroId }] : []),
                  ],
                },
          )
        : prev,
    )
  }

  function alternarVocalProposta(cultoId: string, membroId: string) {
    setProposta(prev =>
      prev
        ? prev.map(c => {
            if (c.culto_id !== cultoId) return c
            const existe = c.escalados.some(e => e.funcao === 'Vocal' && e.membro_id === membroId)
            return {
              ...c,
              escalados: existe
                ? c.escalados.filter(e => !(e.funcao === 'Vocal' && e.membro_id === membroId))
                : [...c.escalados, { funcao: 'Vocal', membro_id: membroId }],
            }
          })
        : prev,
    )
  }

  const conflitos = useMemo(() => {
    if (!proposta) return []
    const cultosAlvo = cultosDoMes.filter(c => proposta.some(p => p.culto_id === c.id))
    const itens = proposta.flatMap(p =>
      p.escalados.map(e => ({ culto_id: p.culto_id, funcao: e.funcao, membro_id: e.membro_id })),
    )

    const mensagensRegras = validarEscalaContraRegras(cultosAlvo, itens, regras, membros).map(
      c => c.mensagem,
    )

    const mensagensDispGenero = proposta.flatMap(p => {
      const culto = cultosAlvo.find(c => c.id === p.culto_id)
      if (!culto) return []
      const idsUnicos = [...new Set(p.escalados.map(e => e.membro_id))]
      return validarDisponibilidadeEGenero(culto, idsUnicos, membros, habs, indisponibilidades, {
        alvoHomens,
        alvoMulheres,
        homemAvancadoPodeFicarSozinho: homemAvancadoSozinho,
      })
    })

    return [...mensagensRegras, ...mensagensDispGenero]
  }, [
    proposta,
    cultosDoMes,
    regras,
    membros,
    habs,
    indisponibilidades,
    alvoHomens,
    alvoMulheres,
    homemAvancadoSozinho,
  ])

  async function aplicarEscala() {
    if (!proposta || proposta.length === 0) return

    const temSobrescrita = proposta.some(p => escalaAtual.some(e => e.culto_id === p.culto_id))
    if (
      temSobrescrita &&
      !(await confirmar(
        'Alguns cultos selecionados já possuem escala cadastrada e serão substituídos pela nova sugestão.',
        'Substituir escala existente?',
        'Substituir',
      ))
    ) {
      return
    }

    if (conflitos.some(c => /indisponibilidade/.test(c)) &&
      !(await confirmar('Há pessoas escaladas em datas em que marcaram indisponibilidade (veja os avisos). Aplicar mesmo assim?', 'Aplicar com indisponíveis?', 'Aplicar mesmo assim'))) {
      return
    }

    setAplicando(true)
    try {
      const idsCultos = proposta.map(p => p.culto_id)
      const del = await supabase.from('escala').delete().in('culto_id', idsCultos)
      if (del.error) throw new Error(del.error.message)

      const linhas = proposta.flatMap(p =>
        p.escalados.map(e => ({
          culto_id: p.culto_id,
          funcao: e.funcao,
          membro_id: e.membro_id,
        })),
      )

      if (linhas.length > 0) {
        const ins = await supabase.from('escala').insert(linhas)
        if (ins.error) throw new Error(ins.error.message)
      }

      avisar('Escala aplicada e salva com sucesso!')
      await carregar()
      onIrParaEscala()
    } catch (e) {
      avisar((e as Error).message, false)
    }
    setAplicando(false)
  }

  return (
    <>
      <div className="chips" role="tablist" aria-label="Etapas da geração" style={{ marginBottom: '1rem' }}>
        {([
          ['regras', 'Regras'],
          ['geracao', 'Geração'],
          ...(proposta ? [['previa', 'Prévia'], ['justificativa', 'Justificativa da IA']] : []),
        ] as [typeof aba, string][]).map(([id, rotulo]) => (
          <button key={id} type="button" role="tab" aria-selected={aba === id} className={'chip' + (aba === id ? ' on' : '')} onClick={() => setAba(id)}>
            {rotulo}
          </button>
        ))}
      </div>

      {/* sempre montado (só escondido) para manter as regras carregadas e sincronizadas com a validação */}
      <div style={{ display: aba === 'regras' ? undefined : 'none' }}>
        <GerenciadorRegras key={chaveRegras} membros={membros} aoAlterar={setRegras} />
      </div>

      {aba === 'geracao' && (
      <section>
        <h2>Gerar escala do mês</h2>
        <p className="empty">
          Escolha o período, marque os cultos que deseja preencher e gere uma proposta equilibrada considerando os níveis, disponibilidades e regras.
        </p>

        <div style={{ marginBottom: '1rem' }}>
          <SeletorMes datas={cultos.map(c => c.data)} mes={mesAtual} onMes={setMes} />
        </div>

        {cultosDoMes.length === 0 ? (
          <p className="empty">Nenhum culto cadastrado neste mês. Cadastre os cultos primeiro na aba Escala.</p>
        ) : (
          <div className="f">
            <div>
              <span className="lbl">Cultos incluídos na geração</span>
              <div className="chips">
                {cultosDoMes.map(c => {
                  const jaTem = escalaAtual.some(e => e.culto_id === c.id)
                  return (
                    <label key={c.id} className={'chip' + (selecionados[c.id] ? ' on' : '')}>
                      <input
                        type="checkbox"
                        checked={!!selecionados[c.id]}
                        onChange={e => setSelecionados(s => ({ ...s, [c.id]: e.target.checked }))}
                      />
                      {fmtData(c.data)} · {c.titulo}
                      {jaTem && <small> (já escalado)</small>}
                    </label>
                  )
                })}
              </div>
            </div>

            <div className="grid">
              <label className="fld">
                Quantidade de vocais por culto
                <select value={qtdVocal} onChange={e => setQtdVocal(Number(e.target.value))}>
                  {[1, 2, 3, 4, 5].map(n => (
                    <option key={n} value={n}>{n} {n === 1 ? 'vocal' : 'vocais'}</option>
                  ))}
                </select>
              </label>

              <label className="fld">
                Alvo de homens por culto
                <select value={alvoHomens} onChange={e => setAlvoHomens(Number(e.target.value))}>
                  {[1, 2, 3].map(n => (
                    <option key={n} value={n}>{n} {n === 1 ? 'homem' : 'homens'}</option>
                  ))}
                </select>
              </label>

              <label className="fld">
                Alvo de mulheres por culto
                <select value={alvoMulheres} onChange={e => setAlvoMulheres(Number(e.target.value))}>
                  {[1, 2, 3].map(n => (
                    <option key={n} value={n}>{n} {n === 1 ? 'mulher' : 'mulheres'}</option>
                  ))}
                </select>
              </label>
            </div>

            <div className="chips">
              <label className="chip">
                <input
                  type="checkbox"
                  checked={homemAvancadoSozinho}
                  onChange={e => setHomemAvancadoSozinho(e.target.checked)}
                />
                Homem com nível Avançado pode ficar sozinho na escala masculina
              </label>

              <label className={'chip' + (usarRegraLivre ? ' on' : '')}>
                <input
                  type="checkbox"
                  checked={usarRegraLivre}
                  onChange={e => setUsarRegraLivre(e.target.checked)}
                />
                Regra livre (geral / permanente)
              </label>
            </div>

            {usarRegraLivre && (
              <div
                style={{
                  border: '1px solid var(--ln)',
                  borderRadius: '10px',
                  padding: '.8rem',
                  background: 'var(--bg)',
                }}
              >
                <label className="fld">
                  Regra livre (vale para todas as gerações futuras)
                  <textarea
                    rows={2}
                    value={textoRegraLivre}
                    onChange={e => setTextoRegraLivre(e.target.value)}
                    placeholder="Ex.: Quando o tecladista for iniciante, priorizar violão avançado e bateria intermediária."
                  />
                </label>
                <div className="add" style={{ marginTop: '.5rem' }}>
                  <button
                    type="button"
                    className="g"
                    disabled={salvandoRegraLivre || !textoRegraLivre.trim()}
                    onClick={salvarRegraLivre}
                  >
                    <Icone nome="mais" />
                    {salvandoRegraLivre ? 'Incluindo...' : 'Incluir regra livre'}
                  </button>
                </div>
              </div>
            )}

            <label className="fld">
              Regra específica para este mês (vale apenas para {mesAtual})
              <textarea
                rows={2}
                value={instrucaoExtra}
                onChange={e => setInstrucaoExtra(e.target.value)}
                placeholder="Ex.: Dia 15 será Santa Ceia, priorizar equipe mais experiente; fulano estará viajando no dia 22."
              />
            </label>

            <div className="add">
              <button type="button" className="p" onClick={gerar} disabled={gerando || aplicando}>
                <Icone nome="Escala" />
                {gerando ? 'Gerando escala com IA...' : 'Gerar sugestão de escala'}
              </button>
            </div>
          </div>
        )}
      </section>
      )}

      {proposta && aba === 'previa' && (
        <section>
          <div className="head-line">
            <h2>Prévia da escala sugerida</h2>
            <div className="acoes">
              <button type="button" className="g" onClick={gerar} disabled={gerando || aplicando}>
                <Icone nome="desfazer" />
                Gerar novamente
              </button>
              <button type="button" className="p" onClick={aplicarEscala} disabled={aplicando || gerando}>
                <Icone nome="salvar" />
                {aplicando ? 'Aplicando...' : 'Aplicar escala gerada'}
              </button>
            </div>
          </div>

          {obsGerais && <p className="empty">{obsGerais}</p>}

          {conflitos.length > 0 && (
            <div
              className="erro"
              role="alert"
              style={{ padding: '.7rem', border: '1px solid var(--wr)', borderRadius: '10px', marginBottom: '.9rem' }}
            >
              <b>Atenção — pontos que merecem revisão:</b>
              <ul style={{ margin: '.4rem 0 0', paddingLeft: '1.2rem' }}>
                {conflitos.map((msg, idx) => (
                  <li key={idx}>{msg}</li>
                ))}
              </ul>
            </div>
          )}

          <div className="sanfona">
            {proposta.map(item => {
              const culto = cultos.find(c => c.id === item.culto_id)
              if (!culto) return null

              return (
                <div key={item.culto_id} className="culto-card aberto">
                  <div className="culto-topo" style={{ cursor: 'default' }}>
                    <span className="culto-info">
                      <b>{culto.titulo} · {fmtData(culto.data)}</b>
                      {item.justificativa && <small className="nc">{item.justificativa}</small>}
                    </span>
                  </div>

                  <div className="culto-corpo" style={{ padding: '1rem' }}>
                    <div className="grid">
                      {FUNCOES.map(({ nome, multi }) => {
                        const candidatos = habilitadosPara(nome)
                        const lista = candidatos.length > 0 ? candidatos : ativos

                        if (multi) {
                          return (
                            <div key={nome} className="multi">
                              <span className="lbl">{nome}</span>
                              <div className="chips">
                                {lista.map(m => {
                                  const marcado = item.escalados.some(
                                    e => e.funcao === nome && e.membro_id === m.id,
                                  )
                                  const niv = nivelDe(m.id, nome)
                                  const indisp = indisponibilidades.some(
                                    i => i.membro_id === m.id && i.data === culto.data,
                                  )
                                  return (
                                    <label key={m.id} className={'chip' + (marcado ? ' on' : '')}>
                                      <input
                                        type="checkbox"
                                        checked={marcado}
                                        onChange={() => alternarVocalProposta(item.culto_id, m.id)}
                                      />
                                      {m.nome}
                                      {niv && <small>({niv})</small>}
                                      {indisp && <small style={{ color: 'var(--wr)' }}> · Indisponível</small>}
                                    </label>
                                  )
                                })}
                              </div>
                            </div>
                          )
                        }

                        const atualId =
                          item.escalados.find(e => e.funcao === nome)?.membro_id ?? ''
                        const membroAtual = membros.find(m => m.id === atualId)

                        return (
                          <label key={nome} className="fld">
                            <span style={{ display: 'flex', alignItems: 'center', gap: '.4rem' }}>
                              {membroAtual && <Avatar nome={membroAtual.nome} foto={membroAtual.foto_url} tam={20} />}
                              {nome}
                            </span>
                            <select
                              value={atualId}
                              onChange={e => trocarUnicoProposta(item.culto_id, nome, e.target.value)}
                            >
                              <option value="">Vaga em aberto</option>
                              {lista.map(m => {
                                const niv = nivelDe(m.id, nome)
                                const indisp = indisponibilidades.some(
                                  i => i.membro_id === m.id && i.data === culto.data,
                                )
                                return (
                                  <option key={m.id} value={m.id}>
                                    {m.nome}
                                    {niv ? ` (${niv})` : ''}
                                    {indisp ? ' [Indisponível]' : ''}
                                  </option>
                                )
                              })}
                            </select>
                          </label>
                        )
                      })}
                    </div>
                  </div>
                </div>
              )
            })}
          </div>
        </section>
      )}

      {proposta && aba === 'justificativa' && (
        <section>
          <div className="head-line"><h2>Justificativa da IA</h2></div>
          <div className="justificativa-ia">
            <p className="empty">Por que a IA escolheu cada pessoa. Itens sem texto foram alterados por você depois da sugestão.</p>
            {obsGerais && <p><b>Visão geral:</b> {obsGerais}</p>}
            {proposta.map(item => {
              const culto = cultos.find(c => c.id === item.culto_id)
              if (!culto) return null
              const ordem = (f: string) => FUNCOES.findIndex(x => x.nome === f)
              return (
                <article key={item.culto_id} className="just-culto">
                  <h3>{culto.titulo} · {fmtData(culto.data)}</h3>
                  {item.justificativa && <p className="nc">{item.justificativa}</p>}
                  <ul>
                    {[...item.escalados].sort((a, b) => ordem(a.funcao) - ordem(b.funcao)).map(e => {
                      const m = membros.find(x => x.id === e.membro_id)
                      const niv = nivelDe(e.membro_id, e.funcao)
                      return (
                        <li key={e.funcao + e.membro_id}>
                          <b>{m?.nome ?? 'Membro'}</b> — {e.funcao}{niv ? ` (${niv})` : ''}
                          <small>{e.motivo || 'Alterado manualmente (sem justificativa da IA).'}</small>
                        </li>
                      )
                    })}
                  </ul>
                </article>
              )
            })}
          </div>
        </section>
      )}
    </>
  )
}