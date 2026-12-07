import { useEffect, useState } from 'react'
import { supabase } from '../lib/supabase'
import { diasEntre, fmtData, hoje, plural } from '../lib/datas'
import Icone from '../components/Icone'

interface HMusica { id: string; titulo: string; vezes: number; ultima_vez: string | null }
interface HMembro { id: string; nome: string; escalas: number }

const POR_PAGINA = 10

function Paginacao({ pagina, total, onPagina }: { pagina: number; total: number; onPagina: (p: number) => void }) {
  const paginas = Math.max(1, Math.ceil(total / POR_PAGINA))
  if (total <= POR_PAGINA) return null
  return (
    <div className="add" style={{ justifyContent: 'center', alignItems: 'center', marginTop: '.6rem' }}>
      <button className="g" onClick={() => onPagina(pagina - 1)} disabled={pagina === 0}><Icone nome="voltar" />Anterior</button>
      <small>Página {pagina + 1} de {paginas}</small>
      <button className="g" onClick={() => onPagina(pagina + 1)} disabled={pagina + 1 >= paginas}>Próxima<Icone nome="direita" /></button>
    </div>
  )
}

export default function Historico() {
  const [musicas, setMusicas] = useState<HMusica[]>([])
  const [membros, setMembros] = useState<HMembro[]>([])
  const [totais, setTotais] = useState({ musicas: 0, nunca: 0, membros: 0, maxVezes: 1, maxEscalas: 1 })
  const [pagM, setPagM] = useState(0)
  const [pagP, setPagP] = useState(0)
  const [ordem, setOrdem] = useState<'parado' | 'tocadas'>('parado')
  const [erro, setErro] = useState('')
  const [carregando, setCarregando] = useState(true)

  // Totais e maiores valores (para as barras), uma vez
  useEffect(() => {
    (async () => {
      const [t, n, p, mv, me] = await Promise.all([
        supabase.from('v_historico_musicas').select('id', { count: 'exact', head: true }),
        supabase.from('v_historico_musicas').select('id', { count: 'exact', head: true }).eq('vezes', 0),
        supabase.from('v_historico_membros').select('id', { count: 'exact', head: true }),
        supabase.from('v_historico_musicas').select('vezes').order('vezes', { ascending: false }).limit(1),
        supabase.from('v_historico_membros').select('escalas').order('escalas', { ascending: false }).limit(1),
      ])
      const e = [t, n, p, mv, me].find(r => r.error)?.error
      if (e) setErro(e.message)
      setTotais({
        musicas: t.count ?? 0, nunca: n.count ?? 0, membros: p.count ?? 0,
        maxVezes: Math.max(1, Number((mv.data as any)?.[0]?.vezes ?? 1)),
        maxEscalas: Math.max(1, Number((me.data as any)?.[0]?.escalas ?? 1)),
      })
    })()
  }, [])

  // Músicas: uma página por vez, ordenada no banco
  useEffect(() => {
    (async () => {
      let q = supabase.from('v_historico_musicas').select('*')
      q = ordem === 'tocadas'
        ? q.order('vezes', { ascending: false }).order('titulo')
        // nunca tocadas primeiro, depois a que está há mais tempo sem tocar
        : q.order('ultima_vez', { ascending: true, nullsFirst: true }).order('titulo')
      const de = pagM * POR_PAGINA
      const { data, error } = await q.range(de, de + POR_PAGINA - 1)
      if (error) setErro(error.message)
      setMusicas(((data ?? []) as any[]).map(x => ({ ...x, vezes: Number(x.vezes) })))
      setCarregando(false)
    })()
  }, [pagM, ordem])

  // Equipe: quem tocou menos primeiro, uma página por vez
  useEffect(() => {
    (async () => {
      const de = pagP * POR_PAGINA
      const { data, error } = await supabase.from('v_historico_membros').select('*')
        .order('escalas', { ascending: true }).order('nome').range(de, de + POR_PAGINA - 1)
      if (error) setErro(error.message)
      setMembros(((data ?? []) as any[]).map(x => ({ ...x, escalas: Number(x.escalas) })))
    })()
  }, [pagP])

  // Substituições (ranking e registro), paginado no banco
  type SubAba = 'saiu' | 'entrou' | 'registro'
  const [subAba, setSubAba] = useState<SubAba>('saiu')
  const [pagS, setPagS] = useState(0)
  const [totalS, setTotalS] = useState(0)
  const [subs, setSubs] = useState<any[]>([])
  useEffect(() => {
    (async () => {
      const de = pagS * POR_PAGINA
      const base = subAba === 'registro'
        ? supabase.from('v_substituicoes_log').select('*', { count: 'exact' }).order('data', { ascending: false }).order('criado_em', { ascending: false })
        : supabase.from('v_substituicoes_membros').select('*', { count: 'exact' })
            .gt(subAba === 'saiu' ? 'substituido' : 'substituiu', 0)
            .order(subAba === 'saiu' ? 'substituido' : 'substituiu', { ascending: false }).order('nome')
      const { data, count, error } = await base.range(de, de + POR_PAGINA - 1)
      if (error) setErro(error.message)
      setSubs(data ?? []); setTotalS(count ?? 0)
    })()
  }, [subAba, pagS])
  const trocarSubAba = (a: SubAba) => { setSubAba(a); setPagS(0) }

  const trocarOrdem = (o: 'parado' | 'tocadas') => { setOrdem(o); setPagM(0) }

  const h = hoje()
  const listaMusicas = musicas
  const listaMembros = membros
  const maxVezes = totais.maxVezes
  const maxEscalas = totais.maxEscalas

  return (
    <>
      {erro && <p className="erro" role="alert">{erro}</p>}

      <div className="stats">
        <div className="stat"><strong>{carregando ? '–' : totais.musicas}</strong><span>músicas</span></div>
        <div className="stat"><strong>{carregando ? '–' : totais.nunca}</strong><span>nunca tocadas</span></div>
        <div className="stat"><strong>{carregando ? '–' : totais.membros}</strong><span>membros ativos</span></div>
      </div>

      <div className="duas">
        <section>
          <div className="head-line">
            <h2>Músicas</h2>
            <div className="seg" role="group" aria-label="Ordenar músicas">
              <button className={ordem === 'parado' ? 'on' : ''} onClick={() => trocarOrdem('parado')}>Mais tempo parada</button>
              <button className={ordem === 'tocadas' ? 'on' : ''} onClick={() => trocarOrdem('tocadas')}>Mais tocadas</button>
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
          <Paginacao pagina={pagM} total={totais.musicas} onPagina={setPagM} />
        </section>

        <section>
          <div className="head-line"><h2>Equipe</h2><small>quem tocou menos primeiro · só quem está marcado como voz ou instrumento</small></div>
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
          <Paginacao pagina={pagP} total={totais.membros} onPagina={setPagP} />
        </section>

        <section>
          <div className="head-line"><h2>Substituições</h2><small>trocas feitas na escala</small></div>
          <div className="chips" role="tablist" aria-label="Relatório de substituições" style={{ marginBottom: '.7rem' }}>
            {([['saiu', 'Mais substituídos'], ['entrou', 'Mais substituíram'], ['registro', 'Registro']] as [SubAba, string][]).map(([id, r]) => (
              <button key={id} type="button" role="tab" aria-selected={subAba === id} className={'chip' + (subAba === id ? ' on' : '')} onClick={() => trocarSubAba(id)}>{r}</button>
            ))}
          </div>
          {subs.length === 0 && <p className="empty">Nenhuma substituição registrada ainda.</p>}
          {subAba !== 'registro' && subs.map(s => (
            <div key={s.id} className="hist">
              <div className="info"><b>{s.nome}</b><small>substituído {plural(s.substituido, 'vez', 'vezes')} · substituiu {plural(s.substituiu, 'vez', 'vezes')}</small></div>
              <div className="qtd">{plural(subAba === 'saiu' ? s.substituido : s.substituiu, 'vez', 'vezes')}</div>
            </div>
          ))}
          {subAba === 'registro' && subs.map(s => (
            <div key={s.id} className="hist">
              <div className="info">
                <b>{s.saiu_nome} → {s.entrou_nome}</b>
                <small>{s.funcao} · {fmtData(s.data)}{s.motivo ? ` · ${s.motivo}` : ''}</small>
              </div>
            </div>
          ))}
          <Paginacao pagina={pagS} total={totalS} onPagina={setPagS} />
        </section>
      </div>
    </>
  )
}
