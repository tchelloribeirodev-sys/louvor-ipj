import { useEffect, useMemo, useState } from 'react'
import { supabase } from '../lib/supabase'
import { diasEntre, fmtData, hoje, plural } from '../lib/datas'

interface HMusica { id: string; titulo: string; vezes: number; ultima_vez: string | null }
interface HMembro { id: string; nome: string; escalas: number }

export default function Historico() {
  const [musicas, setMusicas] = useState<HMusica[]>([])
  const [membros, setMembros] = useState<HMembro[]>([])
  const [ordem, setOrdem] = useState<'parado' | 'tocadas'>('parado')
  const [erro, setErro] = useState('')
  const [carregando, setCarregando] = useState(true)

  useEffect(() => {
    (async () => {
      const [m, p] = await Promise.all([
        supabase.from('v_historico_musicas').select('*'),
        supabase.from('v_historico_membros').select('*'),
      ])
      if (m.error || p.error) setErro((m.error ?? p.error)!.message)
      setMusicas(((m.data ?? []) as any[]).map(x => ({ ...x, vezes: Number(x.vezes) })))
      setMembros(((p.data ?? []) as any[]).map(x => ({ ...x, escalas: Number(x.escalas) })))
      setCarregando(false)
    })()
  }, [])

  const h = hoje()
  const listaMusicas = useMemo(() => {
    const l = [...musicas]
    if (ordem === 'tocadas') return l.sort((a, b) => b.vezes - a.vezes || a.titulo.localeCompare(b.titulo))
    // nunca tocadas primeiro, depois a que está há mais tempo sem tocar
    return l.sort((a, b) => (a.ultima_vez ?? '').localeCompare(b.ultima_vez ?? '') || a.titulo.localeCompare(b.titulo))
  }, [musicas, ordem])
  const listaMembros = useMemo(
    () => [...membros].sort((a, b) => a.escalas - b.escalas || a.nome.localeCompare(b.nome)),
    [membros],
  )

  const maxVezes = Math.max(1, ...musicas.map(m => m.vezes))
  const maxEscalas = Math.max(1, ...membros.map(m => m.escalas))
  const nuncaTocadas = musicas.filter(m => m.vezes === 0).length

  return (
    <>
      {erro && <p className="erro" role="alert">{erro}</p>}

      <div className="stats">
        <div className="stat"><strong>{carregando ? '–' : musicas.length}</strong><span>músicas</span></div>
        <div className="stat"><strong>{carregando ? '–' : nuncaTocadas}</strong><span>nunca tocadas</span></div>
        <div className="stat"><strong>{carregando ? '–' : membros.length}</strong><span>membros ativos</span></div>
      </div>

      <div className="duas">
        <section>
          <div className="head-line">
            <h2>Músicas</h2>
            <div className="seg" role="group" aria-label="Ordenar músicas">
              <button className={ordem === 'parado' ? 'on' : ''} onClick={() => setOrdem('parado')}>Mais tempo parada</button>
              <button className={ordem === 'tocadas' ? 'on' : ''} onClick={() => setOrdem('tocadas')}>Mais tocadas</button>
            </div>
          </div>
          {!carregando && listaMusicas.length === 0 && <p className="empty">Cadastre músicas na aba Cifras.</p>}
          {listaMusicas.map(m => (
            <div key={m.id} className="hist">
              <div className="info">
                <b>{m.titulo}</b>
                <small className={m.ultima_vez ? '' : 'never'}>
                  {m.ultima_vez ? `Última vez em ${fmtData(m.ultima_vez)}, há ${plural(diasEntre(m.ultima_vez, h), 'dia', 'dias')}` : 'Nunca tocada'}
                </small>
                <div className="bar-track"><div className="bar-fill" style={{ width: `${(m.vezes / maxVezes) * 100}%` }} /></div>
              </div>
              <div className="qtd">{plural(m.vezes, 'vez', 'vezes')}</div>
            </div>
          ))}
        </section>

        <section>
          <div className="head-line"><h2>Equipe</h2><small>quem tocou menos primeiro</small></div>
          {!carregando && listaMembros.length === 0 && <p className="empty">Adicione membros na aba Equipe.</p>}
          {listaMembros.map(m => (
            <div key={m.id} className="hist">
              <div className="info">
                <b>{m.nome}</b>
                <div className="bar-track"><div className="bar-fill" style={{ width: `${(m.escalas / maxEscalas) * 100}%` }} /></div>
              </div>
              <div className="qtd">{plural(m.escalas, 'escala', 'escalas')}</div>
            </div>
          ))}
        </section>
      </div>
    </>
  )
}
