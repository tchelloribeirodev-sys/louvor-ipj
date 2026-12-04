import { useCallback, useEffect, useMemo, useRef, useState } from 'react'
import { supabase } from '../lib/supabase'
import { api } from '../lib/api'
import {
  FUNCOES,
  NIVEIS,
  type Culto,
  type EscalaItem,
  type Funcao,
  type Habilidade,
  type Membro,
  type RegraEscala,
} from '../types'
import SeletorMes, { filtrarMes, useFiltroMes } from '../components/SeletorMes'
import GerenciadorRegras from '../components/GerenciadorRegras'
import Icone from '../components/Icone'
import Avatar from '../components/Avatar'
import { avisar } from '../components/Avisos'
import { confirmar } from '../components/Confirmar'
import { validarEscalaContraRegras } from '../lib/validarRegras'

const hoje = () => new Date().toLocaleDateString('en-CA', { timeZone: 'America/Sao_Paulo' })
const fmtData = (d: string) =>
  new Date(d + 'T12:00').toLocaleDateString('pt-BR', { weekday: 'short', day: '2-digit', month: '2-digit' })

interface CultoProposto {
  culto_id: string
  justificativa: string
  escalados: { funcao: Funcao; membro_id: string }[]
}

export default function GerarEscala({ onIrParaEscala }: { onIrParaEscala: () => void }) {
  const [cultos, setCultos] = useState<Culto[]>([])
  const [membros, setMembros] = useState<Membro[]>([])
  const [habs, setHabs] = useState<Habilidade[]>([])
  const [regras, setRegras] = useState<RegraEscala[]>([])
  const [escalaAtual, setEscalaAtual] = useState<EscalaItem[]>([])

  const filtro = useFiltroMes()
  const mesIniciado = useRef(false)

  const [selecionados, setSelecionados] = useState<Record<string, boolean>>({})
  const [qtdVocal, setQtdVocal] = useState(2)
  const [instrucaoExtra, setInstrucaoExtra] = useState('')
  const [gerando, setGerando] = useState(false)
  const [aplicando, setAplicando] = useState(false)

  const [obsGerais, setObsGerais] = useState('')
  const [proposta, setProposta] = useState<CultoProposto[] | null>(null)

  const carregar = useCallback(async () => {
    const [c, m, h, e] = await Promise.all([
      supabase.from('cultos').select('*').order('data'),
      supabase.from('membros').select('*').order('nome'),
      supabase.from('membro_funcoes').select('*'),
      supabase.from('escala').select('*'),
    ])
    setCultos((c.data ?? []) as Culto[])
    setMembros((m.data ?? []) as Membro[])
    setHabs((h.data ?? []) as Habilidade[])
    setEscalaAtual((e.data ?? []) as EscalaItem[])
  }, [])

  useEffect(() => {
    carregar()
  }, [carregar])

  useEffect(() => {
    if (mesIniciado.current || cultos.length === 0) return
    mesIniciado.current = true
    const alvo = cultos.find(c => c.data >= hoje()) ?? cultos[cultos.length - 1]
    filtro.setMes(alvo.data.slice(0, 7))
  }, [cultos, filtro])

  const cultosDoMes = useMemo(() => filtrarMes(cultos, filtro.mes), [cultos, filtro])

  // Marca automaticamente os cultos do mês que ainda estão sem escala
  useEffect(() => {
    const mapa: Record<string, boolean> = {}
    for (const c of cultosDoMes) {
      const jaTemEscala = escalaAtual.some(e => e.culto_id === c.id)
      mapa[c.id] = !jaTemEscala
    }
    setSelecionados(mapa)
    setProposta(null)
    setObsGerais('')
  }, [cultosDoMes, escalaAtual])

  const ativos = useMemo(() => membros.filter(m => m.ativo && !m.som), [membros])

  const nivelDe = (membroId: string, funcao: Funcao) => {
    const h = habs.find(x => x.membro_id === membroId && x.funcao === funcao)
    return h ? NIVEIS[h.nivel - 1] : null
  }

  const habilitadosPara = (funcao: Funcao) =>
    ativos.filter(m => habs.some(h => h.membro_id === m.id && h.funcao === funcao))

  async function gerar() {
    const ids = cultosDoMes.filter(c => selecionados[c.id]).map(c => c.id)
    if (ids.length === 0) return avisar('Selecione ao menos um culto do mês.', false)

    setGerando(true)
    try {
      const resp = await api<{
        observacoes_gerais: string
        cultos: CultoProposto[]
      }>('gerar-escala', 'POST', {
        culto_ids: ids,
        qtd_vocal: qtdVocal,
        alvo_homens: 2,
        alvo_mulheres: 2,
        homem_avancado_sozinho: true,
        instrucao_extra: instrucaoExtra,
      })
      setObsGerais(resp.observacoes_gerais)
      setProposta(resp.cultos)
      avisar('Sugestão de escala gerada. Revise antes de aplicar.')
    } catch (e) {
      avisar((e as Error).message, false)
    }
    setGerando(false)
  }

  // Permite ajustar manualmente a sugestão antes de salvar no banco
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
    return validarEscalaContraRegras(cultosAlvo, itens, regras, membros)
  }, [proposta, cultosDoMes, regras, membros])

  async function aplicarEscala() {
    if (!proposta || proposta.length === 0) return

    const temSobrescrita = proposta.some(p => escalaAtual.some(e => e.culto_id === p.culto_id))
    if (
      temSobrescrita &&
      !(await confirmar(
        'Alguns cultos selecionados já possuem escala cadastrada e serão substituídos pela nova sugestão.',
        'Substituir escala existente?',
      ))
    ) {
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
      <GerenciadorRegras membros={membros} aoAlterar={setRegras} />

      <section>
        <h2>Gerar escala do mês</h2>
        <p className="empty">
          Escolha o período, marque os cultos que deseja preencher e gere uma proposta equilibrada considerando os níveis e as regras ativas.
        </p>

        <div style={{ marginBottom: '1rem' }}>
          <SeletorMes datas={cultos.map(c => c.data)} mes={filtro.mes} onMes={filtro.setMes} />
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
            </div>

            <label className="fld">
              Instrução específica para este mês (opcional)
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

      {proposta && (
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
            <div className="erro" role="alert" style={{ padding: '.7rem', border: '1px solid var(--wr)', borderRadius: '10px' }}>
              <b>Atenção — pontos que merecem revisão:</b>
              <ul style={{ margin: '.4rem 0 0', paddingLeft: '1.2rem' }}>
                {conflitos.map((c, idx) => (
                  <li key={idx}>{c.mensagem}</li>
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
                                  return (
                                    <label key={m.id} className={'chip' + (marcado ? ' on' : '')}>
                                      <input
                                        type="checkbox"
                                        checked={marcado}
                                        onChange={() => alternarVocalProposta(item.culto_id, m.id)}
                                      />
                                      {m.nome}
                                      {niv && <small>({niv})</small>}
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
                                return (
                                  <option key={m.id} value={m.id}>
                                    {m.nome}{niv ? ` (${niv})` : ''}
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
    </>
  )
}