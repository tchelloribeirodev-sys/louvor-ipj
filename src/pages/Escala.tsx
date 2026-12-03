import { useCallback, useEffect, useState } from 'react'
import { supabase } from '../lib/supabase'
import Icone from '../components/Icone'
import { confirmar } from '../components/Confirmar'
import Avatar, { GrupoAvatares } from '../components/Avatar'
import { FUNCOES, type Culto, type EscalaItem, type Funcao, type Membro } from '../types'

const hoje = () => new Date().toLocaleDateString('en-CA', { timeZone: 'America/Sao_Paulo' })
const fmt = (d: string) =>
  new Date(d + 'T12:00').toLocaleDateString('pt-BR', { weekday: 'short', day: '2-digit', month: '2-digit' })

const partes = (d: string) => {
  const dt = new Date(d + 'T12:00')
  return {
    dia: dt.toLocaleDateString('pt-BR', { day: '2-digit' }),
    mes: dt.toLocaleDateString('pt-BR', { month: 'short' }).replace('.', ''),
    sem: dt.toLocaleDateString('pt-BR', { weekday: 'short' }).replace('.', ''),
  }
}

type Resp = PromiseLike<{ error: { message: string } | null }>

export default function Escala({ lider }: { lider: boolean }) {
  const [cultos, setCultos] = useState<Culto[]>([])
  const [membros, setMembros] = useState<Membro[]>([])
  const [cultoId, setCultoId] = useState<string | null>(null)
  const [escala, setEscala] = useState<EscalaItem[]>([])
  const [todas, setTodas] = useState<EscalaItem[]>([]) // escala de todos os cultos (para as fotos nos cards)
  const [erro, setErro] = useState('')
  const [nova, setNova] = useState({ data: hoje(), titulo: '' })

  const carregarCultos = useCallback(async () => {
    const { data, error } = await supabase.from('cultos').select('*').order('data')
    if (error) return setErro(error.message)
    const lista = (data ?? []) as Culto[]
    setCultos(lista)
    setCultoId(atual => atual ?? (lista.find(c => c.data >= hoje()) ?? lista[lista.length - 1])?.id ?? null)
  }, [])

  const carregarTodas = useCallback(async () => {
    const { data } = await supabase.from('escala').select('*')
    setTodas((data ?? []) as EscalaItem[])
  }, [])

  const carregarEscala = useCallback(async () => {
    carregarTodas()
    if (!cultoId) return setEscala([])
    const { data, error } = await supabase.from('escala').select('*').eq('culto_id', cultoId)
    if (error) return setErro(error.message)
    setEscala((data ?? []) as EscalaItem[])
  }, [cultoId, carregarTodas])

  useEffect(() => {
    carregarCultos()
    supabase.from('membros').select('*').order('nome')
      .then(({ data }) => setMembros((data ?? []) as Membro[]))
  }, [carregarCultos])

  useEffect(() => { carregarEscala() }, [carregarEscala])

  async function executar(fn: () => Resp) {
    const { error } = await fn()
    setErro(error?.message ?? '')
    await carregarEscala()
  }

  const ativos = membros.filter(m => m.ativo)
  const estaEscalado = (f: Funcao, m: string) => escala.some(e => e.funcao === f && e.membro_id === m)

  const alternar = (funcao: Funcao, membroId: string) => {
    const atual = escala.find(e => e.funcao === funcao && e.membro_id === membroId)
    return executar(() =>
      atual
        ? supabase.from('escala').delete().eq('id', atual.id)
        : supabase.from('escala').insert({ culto_id: cultoId, funcao, membro_id: membroId }),
    )
  }

  async function definirUnico(funcao: Funcao, membroId: string) {
    const { error } = await supabase.from('escala').delete().eq('culto_id', cultoId).eq('funcao', funcao)
    if (error) return setErro(error.message)
    if (!membroId) return carregarEscala()
    await executar(() => supabase.from('escala').insert({ culto_id: cultoId, funcao, membro_id: membroId }))
  }

  async function criarCulto() {
    const { data, error } = await supabase
      .from('cultos').insert({ data: nova.data, titulo: nova.titulo.trim() || 'Culto' }).select().single()
    if (error) return setErro(error.message)
    setNova({ ...nova, titulo: '' })
    await carregarCultos()
    setCultoId(data.id)
  }

  async function excluirCulto() {
    if (!cultoId || !(await confirmar('Excluir este culto e a escala dele?', 'Excluir culto'))) return
    const { error } = await supabase.from('cultos').delete().eq('id', cultoId)
    if (error) return setErro(error.message)
    setCultoId(null)
    await carregarCultos()
  }

  const culto = cultos.find(c => c.id === cultoId)

  return (
    <>
      {erro && <p className="erro" role="alert">{erro}</p>}

      <section>
        <h2>Cultos e ensaios</h2>
        <div className="list">
          {cultos.length === 0 && <p className="empty">Nenhum culto ainda. Adicione o primeiro abaixo.</p>}
          {cultos.map(c => (
            <button key={c.id} className={'row' + (c.id === cultoId ? ' on' : '')} onClick={() => setCultoId(c.id)}>
              <span className="data-bloco" aria-hidden="true">
                <small>{partes(c.data).mes}</small><b>{partes(c.data).dia}</b>
              </span>
              <span className="culto-info">
                <b>{c.titulo}</b>
                <small>{partes(c.data).sem} · {fmt(c.data)}{c.data === hoje() ? ' · hoje' : ''}</small>
                {(() => {
                  const ids = [...new Set(todas.filter(e => e.culto_id === c.id).map(e => e.membro_id))]
                  const pessoas = ids.map(id => membros.find(m => m.id === id)).filter((m): m is Membro => !!m)
                  return pessoas.length > 0 ? (
                    <span className="culto-linha"><GrupoAvatares pessoas={pessoas} max={4} /><small>{pessoas.length} escalado{pessoas.length === 1 ? '' : 's'}</small></span>
                  ) : <span className="culto-linha"><small>Ninguém escalado</small></span>
                })()}
              </span>
            </button>
          ))}
        </div>
        {lider && <div className="add">
          <input type="date" aria-label="Data" value={nova.data} onChange={e => setNova({ ...nova, data: e.target.value })} />
          <input placeholder="Título (ex.: Ensaio de sábado)" aria-label="Título" value={nova.titulo}
            onChange={e => setNova({ ...nova, titulo: e.target.value })} />
          <button className="p" onClick={criarCulto}><Icone nome="mais" />Adicionar culto</button>
        </div>}
      </section>

      {culto && (
        <section>
          <h2>Escala de {fmt(culto.data)}</h2>
          {escala.length > 0 && (
            <ul className="equipe-escalada" aria-label="Equipe escalada">
              {escala.map(e => {
                const m = membros.find(x => x.id === e.membro_id)
                return m ? (
                  <li key={e.id}>
                    <Avatar nome={m.nome} foto={m.foto_url} tam={32} />
                    <span><b>{m.nome}</b><small>{e.funcao}</small></span>
                  </li>
                ) : null
              })}
            </ul>
          )}
          {!lider && escala.length === 0 && <p className="empty">Ninguém escalado ainda.</p>}
          {lider && <div className="grid">
            {FUNCOES.map(({ nome, multi }) =>
              multi ? (
                <div key={nome} className="multi">
                  <span className="lbl">{nome}</span>
                  <div className="chips">
                    {ativos.length === 0 && <span className="empty">Cadastre membros para escalar.</span>}
                    {ativos.map(m => (
                      <label key={m.id} className={'chip' + (estaEscalado(nome, m.id) ? ' on' : '')}>
                        <input type="checkbox" checked={estaEscalado(nome, m.id)} onChange={() => alternar(nome, m.id)} />
                        {m.nome}
                      </label>
                    ))}
                  </div>
                </div>
              ) : (
                <label key={nome} className="fld">
                  {nome}
                  <select
                    value={escala.find(e => e.funcao === nome)?.membro_id ?? ''}
                    onChange={e => definirUnico(nome, e.target.value)}
                  >
                    <option value="">Vaga em aberto</option>
                    {ativos.map(m => <option key={m.id} value={m.id}>{m.nome}</option>)}
                  </select>
                </label>
              ),
            )}
          </div>}
          {lider && <button className="g d" onClick={excluirCulto}><Icone nome="lixeira" />Excluir este culto</button>}
        </section>
      )}
    </>
  )
}
