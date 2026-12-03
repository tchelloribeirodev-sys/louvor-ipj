import { useEffect, useState } from 'react'
import { supabase } from '../lib/supabase'
import { diasEntre, hoje } from '../lib/datas'
import { GrupoAvatares } from '../components/Avatar'
import Esqueleto from '../components/Esqueleto'
import type { Culto, EscalaItem, Membro, Musica, RepertorioItem } from '../types'

const dataLonga = (d: string) => {
  const t = new Date(d + 'T12:00').toLocaleDateString('pt-BR', { weekday: 'long', day: 'numeric', month: 'long' })
  return t.charAt(0).toUpperCase() + t.slice(1)
}
const partes = (d: string) => {
  const dt = new Date(d + 'T12:00')
  return {
    dia: dt.toLocaleDateString('pt-BR', { day: '2-digit' }),
    mes: dt.toLocaleDateString('pt-BR', { month: 'short' }).replace('.', ''),
    sem: dt.toLocaleDateString('pt-BR', { weekday: 'short' }).replace('.', '').replace(/^./, c => c.toUpperCase()),
  }
}
const mesAno = (d: string) => {
  const t = new Date(d + 'T12:00').toLocaleDateString('pt-BR', { month: 'long', year: 'numeric' })
  return t.charAt(0).toUpperCase() + t.slice(1)
}
function quando(d: string) {
  const n = diasEntre(hoje(), d)
  return n === 0 ? 'Hoje' : n === 1 ? 'Amanhã' : `Em ${n} dias`
}

export default function Inicio({ userId, onIr }: { userId: string; onIr: (aba: string) => void }) {
  const [cultos, setCultos] = useState<Culto[]>([])
  const [membros, setMembros] = useState<Membro[]>([])
  const [escala, setEscala] = useState<EscalaItem[]>([])
  const [rep, setRep] = useState<RepertorioItem[]>([])
  const [musicas, setMusicas] = useState<Musica[]>([])
  const [pronto, setPronto] = useState(false)

  useEffect(() => {
    (async () => {
      const [c, m, e, r, mu] = await Promise.all([
        supabase.from('cultos').select('*').gte('data', hoje()).order('data'),
        supabase.from('membros').select('*'),
        supabase.from('escala').select('*'),
        supabase.from('repertorio').select('*').order('ordem'),
        supabase.from('musicas').select('id, titulo, tom'),
      ])
      setCultos((c.data ?? []) as Culto[])
      setMembros((m.data ?? []) as Membro[])
      setEscala((e.data ?? []) as EscalaItem[])
      setRep((r.data ?? []) as RepertorioItem[])
      setMusicas((mu.data ?? []) as Musica[])
      setPronto(true)
    })()
  }, [])

  const eu = membros.find(m => m.user_id === userId)
  const pessoasDe = (id: string) => {
    const ids = [...new Set(escala.filter(e => e.culto_id === id).map(e => e.membro_id))]
    return ids.map(i => membros.find(m => m.id === i)).filter((m): m is Membro => !!m)
  }
  const proximo = cultos[0]
  const outros = cultos.slice(1)
  const meses = [...new Set(outros.map(c => mesAno(c.data)))]

  const saudacao = eu ? `Olá, ${eu.nome.split(' ')[0]}` : 'Olá'
  const meuPapel = proximo && eu ? escala.filter(e => e.culto_id === proximo.id && e.membro_id === eu.id).map(e => e.funcao) : []

  if (!pronto) return <Esqueleto linhas={3} />

  return (
    <>
      <h2 className="pagina-titulo">{saudacao}</h2>
      <p className="pagina-sub">{proximo ? 'Veja o que vem por aí na equipe de louvor.' : 'Ainda não há cultos agendados.'}</p>

      {proximo && (
        <article className="hero">
          <span className="hero-tag">Próximo · {quando(proximo.data)}</span>
          <h3>{proximo.titulo}</h3>
          <p className="hero-data">{dataLonga(proximo.data)}</p>
          {meuPapel.length > 0 && <p className="hero-papel">Você está escalado: {meuPapel.join(', ')}</p>}
          <div className="hero-pessoas">
            <GrupoAvatares pessoas={pessoasDe(proximo.id)} max={5} />
            <span>{pessoasDe(proximo.id).length ? `${pessoasDe(proximo.id).length} escalados` : 'Ninguém escalado ainda'}</span>
          </div>
          {(() => {
            const itens = rep.filter(r => r.culto_id === proximo.id)
            return itens.length > 0 && (
              <ol className="hero-rep">
                {itens.map(i => {
                  const mu = musicas.find(x => x.id === i.musica_id)
                  return mu && <li key={i.id}><span>{mu.titulo}</span><i>{i.tom}</i></li>
                })}
              </ol>
            )
          })()}
          <div className="hero-acoes">
            <button onClick={() => onIr('Escala')}>Ver escala</button>
            <button onClick={() => onIr('Repertório')}>Ver repertório</button>
          </div>
        </article>
      )}

      {meses.map(mes => (
        <div key={mes}>
          <h3 className="mes">{mes}</h3>
          <div className="list">
            {outros.filter(c => mesAno(c.data) === mes).map(c => (
              <button key={c.id} className="row" onClick={() => onIr('Escala')}>
                <span className="data-bloco" aria-hidden="true"><small>{partes(c.data).mes}</small><b>{partes(c.data).dia}</b></span>
                <span className="culto-info">
                  <b>{c.titulo}</b>
                  <small className="nc">{partes(c.data).sem} · {quando(c.data)}</small>
                  <span className="culto-linha">
                    {pessoasDe(c.id).length > 0
                      ? <><GrupoAvatares pessoas={pessoasDe(c.id)} max={4} /><small>{pessoasDe(c.id).length} escalados</small></>
                      : <small>Ninguém escalado</small>}
                  </span>
                </span>
              </button>
            ))}
          </div>
        </div>
      ))}
    </>
  )
}
