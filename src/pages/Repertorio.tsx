import { useCallback, useEffect, useRef, useState } from 'react'
import Esqueleto from '../components/Esqueleto'
import Icone from '../components/Icone'
import SeletorMes, { filtrarMes, useFiltroMes } from '../components/SeletorMes'
import { supabase } from '../lib/supabase'
import { opcoesTom } from '../lib/transpor'
import { diasEntre, fmtData, hoje } from '../lib/datas'
import type { Culto, Musica, RepertorioItem } from '../types'

interface Uso { musica_id: string; data: string }

export default function Repertorio({ lider, membroId, onAbrirCifra }: { lider: boolean; membroId: string | null; onAbrirCifra: (id: string, tom: string, sequencia?: { id: string; tom: string }[], rotulo?: string) => void }) {
  const [cultos, setCultos] = useState<Culto[]>([])
  const [musicas, setMusicas] = useState<Musica[]>([])
  const [usos, setUsos] = useState<Uso[]>([])
  const [cultoId, setCultoId] = useState<string | null>(null)
  const [itens, setItens] = useState<RepertorioItem[]>([])
  const [novaId, setNovaId] = useState('')
  const [erro, setErro] = useState('')
  const [carregando, setCarregando] = useState(true)
  const [meus, setMeus] = useState<Set<string> | null>(null) // cultos em que a pessoa está escalada
  const filtro = useFiltroMes()
  const mesIniciado = useRef(false)

  useEffect(() => {
    if (lider || !membroId) return
    supabase.from('escala').select('culto_id').eq('membro_id', membroId)
      .then(({ data }) => setMeus(new Set((data ?? []).map(e => e.culto_id as string))))
  }, [lider, membroId])

  // líder vê tudo; os demais só os cultos em que estão escalados
  const acessiveis = cultos.filter(c => lider || (meus !== null && meus.has(c.id)))
  const lista = filtrarMes(acessiveis, filtro.mes)

  // seleção inicial: próximo culto acessível, com o calendário no mês dele
  useEffect(() => {
    if (mesIniciado.current || carregando || acessiveis.length === 0) return
    mesIniciado.current = true
    const alvo = acessiveis.find(c => c.data >= hoje()) ?? acessiveis[acessiveis.length - 1]
    setCultoId(alvo.id)
    filtro.setMes(alvo.data.slice(0, 7))
  })

  const carregarUsos = useCallback(async () => {
    const { data } = await supabase.from('repertorio').select('musica_id, cultos(data)')
    const lista: Uso[] = []
    for (const r of (data ?? []) as any[]) {
      const c = Array.isArray(r.cultos) ? r.cultos[0] : r.cultos
      if (c?.data) lista.push({ musica_id: r.musica_id, data: c.data })
    }
    setUsos(lista)
  }, [])

  const carregarItens = useCallback(async (id: string | null) => {
    if (!id) return setItens([])
    const { data, error } = await supabase.from('repertorio').select('*').eq('culto_id', id).order('ordem')
    if (error) return setErro(error.message)
    setItens((data ?? []) as RepertorioItem[])
  }, [])

  useEffect(() => {
    (async () => {
      const [c, m] = await Promise.all([
        supabase.from('cultos').select('*').order('data'),
        supabase.from('musicas').select('*').order('titulo'),
      ])
      if (c.error || m.error) setErro((c.error ?? m.error)!.message)
      const lista = (c.data ?? []) as Culto[]
      setCultos(lista)
      setMusicas((m.data ?? []) as Musica[])
      await carregarUsos()
      setCarregando(false)
    })()
  }, [carregarUsos])

  useEffect(() => { carregarItens(cultoId) }, [cultoId, carregarItens])

  const culto = acessiveis.find(c => c.id === cultoId)
  const musica = (id: string) => musicas.find(m => m.id === id)
  const usadas = new Set(itens.map(i => i.musica_id))
  const disponiveis = musicas.filter(m => !usadas.has(m.id))

  /** Última vez (até hoje e antes deste culto) em que a música foi tocada. */
  function ultimaVez(musicaId: string) {
    if (!culto) return null
    const h = hoje()
    let r: string | null = null
    for (const u of usos) {
      if (u.musica_id === musicaId && u.data <= h && u.data < culto.data && (!r || u.data > r)) r = u.data
    }
    return r
  }

  async function atualizar() {
    await Promise.all([carregarItens(cultoId), carregarUsos()])
  }

  async function adicionar() {
    const m = musica(novaId || disponiveis[0]?.id || '')
    if (!m || !cultoId) return
    const ordem = itens.reduce((mx, i) => Math.max(mx, i.ordem), 0) + 1
    const { error } = await supabase.from('repertorio').insert({ culto_id: cultoId, musica_id: m.id, ordem, tom: m.tom })
    setErro(error?.message ?? '')
    setNovaId('')
    await atualizar()
  }

  async function remover(id: string) {
    const { error } = await supabase.from('repertorio').delete().eq('id', id)
    setErro(error?.message ?? '')
    await atualizar()
  }

  async function mudarTom(id: string, tom: string) {
    setItens(l => l.map(i => (i.id === id ? { ...i, tom } : i)))
    const { error } = await supabase.from('repertorio').update({ tom }).eq('id', id)
    if (error) { setErro(error.message); await carregarItens(cultoId) }
  }

  async function mover(i: number, dir: -1 | 1) {
    const j = i + dir
    if (j < 0 || j >= itens.length) return
    const nova = [...itens]
    ;[nova[i], nova[j]] = [nova[j], nova[i]]
    setItens(nova.map((it, k) => ({ ...it, ordem: k + 1 })))
    const resp = await Promise.all(
      nova.map((it, k) => (it.ordem === k + 1 ? null : supabase.from('repertorio').update({ ordem: k + 1 }).eq('id', it.id))),
    )
    const falha = resp.find(r => r?.error)
    if (falha?.error) setErro(falha.error.message)
    await carregarItens(cultoId)
  }

  return (
    <>
      {erro && <p className="erro" role="alert">{erro}</p>}

      <section>
        <h2>Repertório</h2>
        {carregando ? (
          <Esqueleto linhas={4} />
        ) : acessiveis.length === 0 ? (
          <p className="empty">{lider ? 'Crie um culto na aba Escala para montar o repertório.' : 'Você ainda não foi escalado para nenhum culto.'}</p>
        ) : (
          <div className="com-mes">
            <SeletorMes datas={acessiveis.map(c => c.data)} mes={filtro.mes} onMes={filtro.setMes} />
            <div className="pills" role="tablist" aria-label="Culto">
              {lista.length === 0 && <p className="empty">Nenhum culto neste período.</p>}
              {lista.map(c => (
                <button key={c.id} role="tab" aria-selected={c.id === cultoId}
                  className={'pill' + (c.id === cultoId ? ' on' : '')} onClick={() => setCultoId(c.id)}>
                  <b>{fmtData(c.data)}</b>
                  <small>{c.titulo}</small>
                </button>
              ))}
            </div>
          </div>
        )}
      </section>

      {culto && (
        <section>
          <div className="head-line">
            <h2>{culto.titulo} · {fmtData(culto.data)}</h2>
            <small>{itens.length} {itens.length === 1 ? 'música' : 'músicas'}</small>
          </div>

          {itens.length === 0 && (
            <p className="empty">Repertório vazio.{lider ? ' Escolha uma música abaixo.' : ''}</p>
          )}

          <ol className="set">
            {itens.map((it, i) => {
              const m = musica(it.musica_id)
              if (!m) return null
              const ult = ultimaVez(m.id)
              return (
                <li key={it.id}>
                  <span className="num">{i + 1}</span>
                  <div className="info">
                    <b>{m.titulo}</b>
                    <small className={ult ? '' : 'never'}>
                      {ult ? `Última vez: ${fmtData(ult)}, ${diasEntre(ult, culto.data)} dias antes` : 'Ainda não tocada'}
                    </small>
                  </div>
                  <select value={it.tom} onChange={e => mudarTom(it.id, e.target.value)} disabled={!lider} aria-label={`Tom de ${m.titulo}`}>
                    {opcoesTom(m.tom).includes(it.tom) ? null : <option>{it.tom}</option>}
                    {opcoesTom(m.tom).map(t => <option key={t}>{t}</option>)}
                  </select>
                  <div className="ctl">
                    <button className="g" onClick={() => onAbrirCifra(m.id, it.tom, itens.map(x => ({ id: x.musica_id, tom: x.tom })), culto ? `${culto.titulo} · ${fmtData(culto.data)}` : undefined)}><Icone nome="nota" />Cifra</button>
                    {m.pdf_url && <a className="g" href={m.pdf_url} target="_blank" rel="noopener noreferrer"><Icone nome="pdf" />PDF</a>}
                    {lider && <>
                      <button className="g" onClick={() => mover(i, -1)} disabled={i === 0} aria-label="Subir"><Icone nome="cima" /></button>
                      <button className="g" onClick={() => mover(i, 1)} disabled={i === itens.length - 1} aria-label="Descer"><Icone nome="baixo" /></button>
                      <button className="g d" onClick={() => remover(it.id)}><Icone nome="lixeira" />Remover</button>
                    </>}
                  </div>
                </li>
              )
            })}
          </ol>

          {lider && (disponiveis.length > 0 ? (
            <div className="add">
              <select value={novaId || disponiveis[0].id} onChange={e => setNovaId(e.target.value)} aria-label="Música">
                {disponiveis.map(m => {
                  const u = ultimaVez(m.id)
                  return <option key={m.id} value={m.id}>{m.titulo}{u ? ` (última vez ${fmtData(u)})` : ''}</option>
                })}
              </select>
              <button className="p" onClick={adicionar}><Icone nome="mais" />Adicionar ao repertório</button>
            </div>
          ) : (
            <p className="empty">{musicas.length === 0 ? 'Cadastre músicas na aba Cifras.' : 'Todas as músicas já estão neste repertório.'}</p>
          ))}
        </section>
      )}
    </>
  )
}
