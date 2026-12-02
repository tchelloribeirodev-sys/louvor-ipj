import { useCallback, useEffect, useState } from 'react'
import { supabase } from '../lib/supabase'
import { FUNCOES, type Culto, type EscalaItem, type Funcao, type Membro } from '../types'

const hoje = () => new Date().toLocaleDateString('en-CA', { timeZone: 'America/Sao_Paulo' })
const fmt = (d: string) =>
  new Date(d + 'T12:00').toLocaleDateString('pt-BR', { weekday: 'short', day: '2-digit', month: '2-digit' })

type Resp = PromiseLike<{ error: { message: string } | null }>

export default function Escala() {
  const [cultos, setCultos] = useState<Culto[]>([])
  const [membros, setMembros] = useState<Membro[]>([])
  const [cultoId, setCultoId] = useState<string | null>(null)
  const [escala, setEscala] = useState<EscalaItem[]>([])
  const [erro, setErro] = useState('')
  const [nova, setNova] = useState({ data: hoje(), titulo: '' })

  const carregarCultos = useCallback(async () => {
    const { data, error } = await supabase.from('cultos').select('*').order('data')
    if (error) return setErro(error.message)
    const lista = (data ?? []) as Culto[]
    setCultos(lista)
    setCultoId(atual => atual ?? (lista.find(c => c.data >= hoje()) ?? lista[lista.length - 1])?.id ?? null)
  }, [])

  const carregarEscala = useCallback(async () => {
    if (!cultoId) return setEscala([])
    const { data, error } = await supabase.from('escala').select('*').eq('culto_id', cultoId)
    if (error) return setErro(error.message)
    setEscala((data ?? []) as EscalaItem[])
  }, [cultoId])

  useEffect(() => {
    carregarCultos()
    supabase.from('membros').select('*').eq('ativo', true).order('nome')
      .then(({ data }) => setMembros((data ?? []) as Membro[]))
  }, [carregarCultos])

  useEffect(() => { carregarEscala() }, [carregarEscala])

  async function executar(fn: () => Resp) {
    const { error } = await fn()
    setErro(error?.message ?? '')
    await carregarEscala()
  }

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
    if (!cultoId || !confirm('Excluir este culto e a escala dele?')) return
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
              <b>{fmt(c.data)}</b>
              <span>{c.titulo}</span>
            </button>
          ))}
        </div>
        <div className="add">
          <input type="date" aria-label="Data" value={nova.data} onChange={e => setNova({ ...nova, data: e.target.value })} />
          <input placeholder="Título (ex.: Ensaio de sábado)" aria-label="Título" value={nova.titulo}
            onChange={e => setNova({ ...nova, titulo: e.target.value })} />
          <button className="p" onClick={criarCulto}>Adicionar culto</button>
        </div>
      </section>

      {culto && (
        <section>
          <h2>Escala de {fmt(culto.data)}</h2>
          <div className="grid">
            {FUNCOES.map(({ nome, multi }) =>
              multi ? (
                <div key={nome} className="multi">
                  <span className="lbl">{nome}</span>
                  <div className="chips">
                    {membros.length === 0 && <span className="empty">Cadastre membros para escalar.</span>}
                    {membros.map(m => (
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
                    {membros.map(m => <option key={m.id} value={m.id}>{m.nome}</option>)}
                  </select>
                </label>
              ),
            )}
          </div>
          <button className="g d" onClick={excluirCulto}>Excluir este culto</button>
        </section>
      )}
    </>
  )
}
