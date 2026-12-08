import { useCallback, useEffect, useMemo, useRef, useState } from 'react'
import Botao from '../components/Botao'
import { confirmar } from '../components/Confirmar'
import Esqueleto from '../components/Esqueleto'
import Icone from '../components/Icone'
import { supabase } from '../lib/supabase'
import { api } from '../lib/api'
import { avisar } from '../components/Avisos'
import { lerOffline, type PacoteOffline } from '../lib/offline'
import { TONS, duasLinhasParaInline, ehLinhaDeAcordes, opcoesTom, transporCifra } from '../lib/transpor'
import { CATEGORIAS, type Musica } from '../types'

export interface SequenciaItem { id: string; tom: string }
export interface CifraInicial { id: string; tom: string | null; sequencia?: SequenciaItem[]; rotulo?: string }

interface Edicao { id: string | null; categoria: string; titulo: string; artista: string; tom: string; pdf_url: string; link_url: string; cifra: string }

const TONS_EDICAO = [...TONS, ...TONS.map(t => t + 'm')]
const ehSecao = (l: string) => /^\s*\[.*\]\s*$/.test(l)

export default function Cifras({ lider, inicial }: { lider: boolean; inicial: CifraInicial | null }) {
  const [musicas, setMusicas] = useState<Musica[]>([])
  const [carregando, setCarregando] = useState(true)
  const [selId, setSelId] = useState<string | null>(inicial?.id ?? null)
  const [tom, setTom] = useState<string | null>(inicial?.tom ?? null)
  const [offline, setOffline] = useState(false)
  const [pacote, setPacote] = useState<PacoteOffline | null>(lerOffline)
  const [seqLocal, setSeqLocal] = useState<{ itens: SequenciaItem[]; rotulo: string } | null>(null)
  const seq = inicial?.sequencia && inicial.sequencia.length > 1 ? inicial.sequencia : seqLocal && seqLocal.itens.length > 1 ? seqLocal.itens : null // músicas do culto, em ordem
  const rotuloSeq = inicial?.sequencia && inicial.sequencia.length > 1 ? inicial.rotulo : seqLocal?.rotulo
  const [busca, setBusca] = useState('')
  const [filtro, setFiltro] = useState<string>('Todas')
  const [fonte, setFonte] = useState(0.95)
  const [ed, setEd] = useState<Edicao | null>(null)
  const [prevAberta, setPrevAberta] = useState(false)
  const [salvando, setSalvando] = useState(false)
  const [erro, setErro] = useState('')
  const [vel, setVel] = useState(0) // rolagem automática: 0 desligada, 1 lenta, 2 média, 3 rápida
  const painel = useRef<HTMLElement>(null)
  const [cheia, setCheia] = useState(false) // leitor em tela cheia
  const [palco, setPalco] = useState(() => { try { return localStorage.getItem('cifra-palco') === '1' } catch { return false } })
  const alternarPalco = () => setPalco(p => { try { localStorage.setItem('cifra-palco', p ? '0' : '1') } catch { /* ignora */ } return !p })

  useEffect(() => {
    if (!cheia) return
    const f = (e: KeyboardEvent) => { if (e.key === 'Escape') setCheia(false) }
    document.addEventListener('keydown', f)
    document.body.style.overflow = 'hidden'
    return () => { document.removeEventListener('keydown', f); document.body.style.overflow = '' }
  }, [cheia])

  // mantém a tela acesa enquanto uma cifra está aberta (celular/tablet no culto)
  useEffect(() => {
    if (!selId) return
    let trava: { release: () => Promise<void> } | null = null
    const pedir = async () => {
      try { trava = await (navigator as any).wakeLock?.request('screen') } catch { /* sem suporte ou negado */ }
    }
    const voltou = () => { if (document.visibilityState === 'visible') pedir() }
    pedir()
    document.addEventListener('visibilitychange', voltou)
    return () => { document.removeEventListener('visibilitychange', voltou); trava?.release().catch(() => {}) }
  }, [selId])

  useEffect(() => {
    if (!vel) return
    const pxSeg = [0, 14, 28, 56][vel]
    let acc = 0, ant = performance.now(), raf = 0
    const passo = (t: number) => {
      acc += ((t - ant) / 1000) * pxSeg
      ant = t
      const n = Math.floor(acc)
      if (n >= 1) {
        acc -= n
        const alvo = cheia ? painel.current : null
        const antes = alvo ? alvo.scrollTop : window.scrollY
        if (alvo) alvo.scrollBy(0, n); else window.scrollBy(0, n)
        const depois = alvo ? alvo.scrollTop : window.scrollY
        if (depois === antes) return setVel(0) // chegou ao fim
      }
      raf = requestAnimationFrame(passo)
    }
    raf = requestAnimationFrame(passo)
    return () => cancelAnimationFrame(raf)
  }, [vel, cheia, selId])

  // sem internet (ou falha de rede): usa a cópia salva no aparelho (só músicas dos próximos cultos)
  const usarCopia = useCallback(() => {
    const p = lerOffline()
    setPacote(p)
    setMusicas(p?.musicas ?? [])
    setOffline(true)
    setCarregando(false)
  }, [])
  const carregar = useCallback(async () => {
    if (!navigator.onLine) return usarCopia()
    const { data, error } = await supabase.from('musicas').select('*').order('titulo')
    if (error) {
      if (lerOffline()) return usarCopia()
      setErro(error.message)
    }
    setOffline(false)
    setPacote(lerOffline())
    setMusicas((data ?? []) as Musica[])
    setCarregando(false)
  }, [usarCopia])
  useEffect(() => { carregar() }, [carregar])
  useEffect(() => {
    window.addEventListener('online', carregar)
    window.addEventListener('offline', usarCopia)
    return () => { window.removeEventListener('online', carregar); window.removeEventListener('offline', usarCopia) }
  }, [carregar, usarCopia])

  const abrirCulto = (c: PacoteOffline['cultos'][number]) => {
    if (!c.itens.length) return avisar('Este culto ainda não tem repertório.', false)
    const dia = new Date(c.data + 'T12:00').toLocaleDateString('pt-BR', { day: '2-digit', month: '2-digit' })
    setSeqLocal({ itens: c.itens.map(i => ({ id: i.musica_id, tom: i.tom })), rotulo: `${c.titulo} · ${dia}` })
    setSelId(c.itens[0].musica_id); setTom(c.itens[0].tom); setEd(null); setErro('')
  }

  const lista = useMemo(() => {
    const q = busca.trim().toLowerCase()
    return musicas.filter(m =>
      (filtro === 'Todas' || m.categoria === filtro) && `${m.titulo} ${m.artista}`.toLowerCase().includes(q))
  }, [musicas, busca, filtro])

  // categorias da lista fixa + qualquer outra que já exista no banco
  const categorias = useMemo(
    () => [...new Set<string>([...CATEGORIAS, ...musicas.map(m => m.categoria).filter(Boolean)])],
    [musicas],
  )

  const sel = musicas.find(m => m.id === selId) ?? null
  const tomAtual = tom ?? sel?.tom ?? 'C'
  const temSelecao = !!sel || !!ed

  const idx = seq && selId ? seq.findIndex(x => x.id === selId) : -1
  const tituloDe = (id: string) => musicas.find(m => m.id === id)?.titulo ?? '…'
  const irSeq = (i: number) => {
    if (!seq || i < 0 || i >= seq.length) return
    setSelId(seq[i].id); setTom(seq[i].tom); setEd(null); setErro('')
    window.scrollTo(0, 0)
    painel.current?.scrollTo(0, 0)
  }
  const abrir = (id: string) => { setSelId(id); setTom(null); setEd(null); setErro('') }
  const voltar = () => { setSelId(null); setTom(null); setEd(null) }

  const novo = () => {
    setSelId(null)
    setErro('')
    setEd({ id: null, categoria: filtro !== 'Todas' ? filtro : CATEGORIAS[0], titulo: '', artista: '', tom: 'C', pdf_url: '', link_url: '', cifra: '' })
  }
  const editar = () => {
    if (!sel) return
    setEd({ id: sel.id, categoria: sel.categoria || CATEGORIAS[0], titulo: sel.titulo, artista: sel.artista, tom: sel.tom, pdf_url: sel.pdf_url ?? '', link_url: sel.link_url ?? '', cifra: duasLinhasParaInline(sel.cifra) })
  }

  const [analisando, setAnalisando] = useState(false)
  async function analisarPdf() {
    if (!ed) return
    if (ed.cifra.trim() && !(await confirmar('A cifra atual será substituída pelo resultado da análise (ainda dá para cancelar sem salvar).', 'Substituir a cifra?', 'Substituir'))) return
    setAnalisando(true)
    try {
      const r = await api<{ cifra: string; tom: string | null; alternativa: string | null; confiavel: boolean; acordes: number }>('analisar-pdf', 'POST', { url: ed.pdf_url.trim() })
      setEd(e => e && ({ ...e, cifra: r.cifra, tom: r.tom && TONS_EDICAO.includes(r.tom) ? r.tom : e.tom }))
      avisar(r.tom
        ? `Cifra gerada. Tom estimado: ${r.tom}${r.confiavel ? '' : ` (baixa confiança; 2ª opção: ${r.alternativa}) — confira`}.`
        : 'Cifra gerada, mas não consegui estimar o tom. Escolha manualmente.', r.confiavel)
    } catch (err) {
      avisar((err as Error).message, false)
    }
    setAnalisando(false)
  }

  async function salvar() {
    if (!ed) return
    if (!ed.titulo.trim()) return setErro('Informe o título da música.')
    const url = ed.pdf_url.trim()
    if (url && !/^https?:\/\//i.test(url)) return setErro('O link do PDF deve começar com http:// ou https://')
    const link = ed.link_url.trim()
    if (link && !/^https?:\/\//i.test(link)) return setErro('O link de referência deve começar com http:// ou https://')
    setSalvando(true)
    setErro('')
    const campos: Record<string, unknown> = { categoria: ed.categoria, titulo: ed.titulo.trim(), artista: ed.artista.trim(), tom: ed.tom, cifra: ed.cifra, pdf_url: url || null }
    if (link || sel?.link_url) campos.link_url = link || null // só envia se a coluna link_url existir/for usada
    const r = ed.id
      ? await supabase.from('musicas').update(campos).eq('id', ed.id).select().single()
      : await supabase.from('musicas').insert(campos).select().single()
    setSalvando(false)
    if (r.error) return setErro(r.error.message)
    await carregar()
    setSelId(r.data.id)
    setTom(null)
    setEd(null)
  }

  async function excluir() {
    if (!sel || !(await confirmar(`Ela também sai dos repertórios. Não dá para desfazer.`, `Excluir "${sel.titulo}"?`))) return
    const { error } = await supabase.from('musicas').delete().eq('id', sel.id)
    if (error) return setErro(error.message)
    voltar()
    carregar()
  }

  return (
    <div className={'split' + (temSelecao ? ' tem-sel' : '')}>
      <section className="pane-lista">
        <div className="head-line">
          <h2>Músicas</h2>
          {lider && !offline && <button className="p" onClick={novo}><Icone nome="mais" />Nova</button>}
        </div>
        {offline && <p className="empty" role="status">Sem conexão: mostrando as cifras salvas neste aparelho (próximos cultos).</p>}
        {pacote && pacote.cultos.length > 0 && (
          <div style={{ marginBottom: '.7rem' }}>
            <span className="lbl">Próximos cultos (funcionam offline)</span>
            <div className="chips">
              {pacote.cultos.map(c => (
                <button key={c.id} type="button" className="chip" onClick={() => abrirCulto(c)}>
                  {new Date(c.data + 'T12:00').toLocaleDateString('pt-BR', { day: '2-digit', month: '2-digit' })} · {c.titulo}
                </button>
              ))}
            </div>
          </div>
        )}
        <input
          className="busca" type="search" placeholder="Buscar por título ou artista" aria-label="Buscar"
          value={busca} onChange={e => setBusca(e.target.value)}
        />
        <div className="cats" role="tablist" aria-label="Categoria">
          {['Todas', ...categorias].map(c => (
            <button key={c} role="tab" aria-selected={filtro === c} className={'cat' + (filtro === c ? ' on' : '')} onClick={() => setFiltro(c)}>
              {c}<small>{c === 'Todas' ? musicas.length : musicas.filter(m => m.categoria === c).length}</small>
            </button>
          ))}
        </div>
        <div className="list songs">
          {carregando && <Esqueleto linhas={5} />}
          {!carregando && lista.length === 0 && (
            <p className="empty">{musicas.length === 0 ? 'Nenhuma música cadastrada ainda.' : 'Nenhuma música encontrada.'}</p>
          )}
          {lista.map(m => (
            <button key={m.id} className={'row' + (m.id === selId ? ' on' : '')} onClick={() => abrir(m.id)}>
              <span><b>{m.titulo}</b><small>{filtro === 'Todas' ? `${m.categoria} · ` : ''}{m.artista || 'Sem artista'}</small></span>
              <i className="tom">{m.tom}</i>
            </button>
          ))}
        </div>
      </section>

      <section ref={painel} className={'pane-det' + (cheia ? ' cheia' : '') + (palco ? ' palco' : '')}>
        <button className="g voltar" onClick={voltar}><Icone nome="voltar" />Músicas</button>
        {erro && <p className="erro" role="alert">{erro}</p>}

        {ed ? (
          <>
            <h2>{ed.id ? 'Editar música' : 'Nova música'}</h2>
            <div className={'ed-grid' + (prevAberta && ed.cifra.trim() ? ' dois' : '')}>
            <div className="f">
              <label className="fld">Categoria
                <select value={ed.categoria} onChange={e => setEd({ ...ed, categoria: e.target.value })}>
                  {categorias.map(c => <option key={c}>{c}</option>)}
                </select>
              </label>
              <label className="fld">Título
                <input value={ed.titulo} onChange={e => setEd({ ...ed, titulo: e.target.value })} />
              </label>
              <label className="fld">Artista ou compositor
                <input value={ed.artista} onChange={e => setEd({ ...ed, artista: e.target.value })} />
              </label>
              <label className="fld">Tom original
                <select value={ed.tom} onChange={e => setEd({ ...ed, tom: e.target.value })}>
                  {TONS_EDICAO.map(t => <option key={t}>{t}</option>)}
                </select>
              </label>
              <label className="fld">Link do PDF (opcional)
                <input type="url" inputMode="url" placeholder="https://drive.google.com/..." value={ed.pdf_url}
                  onChange={e => setEd({ ...ed, pdf_url: e.target.value })} />
              </label>
              <div className="analisar-pdf">
                <button className="g" type="button" onClick={analisarPdf} disabled={analisando || !ed.pdf_url.trim()}>
                  <Icone nome="pdf" />{analisando ? 'Analisando o PDF...' : 'Analisar PDF e gerar cifra'}
                </button>
                <small>Lê o PDF do link, monta a cifra com os acordes sobre as sílabas e sugere o tom. Revise antes de salvar.</small>
              </div>
              <label className="fld">Link de referência — áudio/vídeo (opcional)
                <input type="url" inputMode="url" placeholder="https://youtu.be/..." value={ed.link_url}
                  onChange={e => setEd({ ...ed, link_url: e.target.value })} />
              </label>
              <label className="fld">Cifra
                <textarea className="cifra-ed" spellCheck={false} value={ed.cifra}
                  placeholder={'[Primeira Parte]\n[G]Adorad[D]or, é tudo que eu s[Em7]ou'}
                  onChange={e => setEd({ ...ed, cifra: e.target.value })} />
              </label>
              <p className="dica">Escreva o acorde entre colchetes, logo antes da sílaba: <code>Adorad[D]or</code>. Ao salvar, o acorde aparece alinhado em cima da sílaba. Títulos de parte ficam assim: <code>[Refrão]</code>.</p>
            </div>
        {ed.cifra.trim() && (
          <details className="previa" open={prevAberta} onToggle={e => setPrevAberta((e.target as HTMLDetailsElement).open)}>
            <summary>Pré-visualizar como vai aparecer</summary>
            <pre className="chart">
              {transporCifra(ed.cifra, ed.tom, ed.tom).split('\n').map((l, i) => (
                <span key={i} className={ehSecao(l) ? 'sec' : ehLinhaDeAcordes(l) ? 'c' : undefined}>{l + '\n'}</span>
              ))}
            </pre>
          </details>
        )}
            </div>
            <div className="add">
              <button className="p" onClick={salvar} disabled={salvando}><Icone nome="salvar" />{salvando ? 'Salvando...' : 'Salvar'}</button>
              <button className="g" onClick={() => (ed.id ? setEd(null) : voltar())}><Icone nome="fechar" />Cancelar</button>
            </div>
          </>
        ) : sel ? (
          <>
            <div className="song-head">
              <div>
                <h2>{sel.titulo} <span className="tom-pill">{tomAtual}</span></h2>
                <small>{sel.categoria} · {sel.artista || 'Sem artista'} · tom original {sel.tom}</small>
              </div>
            </div>
            {seq && idx >= 0 && (
              <div className="seq-chips" role="group" aria-label="Músicas do culto">
                {seq.map((x, i) => (
                  <button key={x.id + i} className={i === idx ? 'on' : ''} onClick={() => irSeq(i)} aria-current={i === idx}>
                    <b>{i + 1}</b>{tituloDe(x.id)}
                  </button>
                ))}
              </div>
            )}
            <div className="toolbar">
              <label className="inline">Tom
                <select value={tomAtual} onChange={e => setTom(e.target.value)} aria-label="Tom">
                  {opcoesTom(sel.tom).map(t => <option key={t}>{t}</option>)}
                </select>
              </label>
              {tomAtual !== sel.tom && <button className="g" onClick={() => setTom(null)}><Icone nome="desfazer" />Tom original</button>}
              <span className="sp" />
              <button className="g" onClick={() => setFonte(f => Math.max(0.7, +(f - 0.1).toFixed(2)))} aria-label="Diminuir fonte">A−</button>
              <button className="g" onClick={() => setFonte(f => Math.min(1.8, +(f + 0.1).toFixed(2)))} aria-label="Aumentar fonte">A+</button>
              <button className={'g' + (vel ? ' ativo' : '')} onClick={() => setVel(v => (v + 1) % 4)} title="Rolagem automática"><Icone nome="play" tam={15} />{vel ? `Rolar: ${['', 'lento', 'médio', 'rápido'][vel]}` : 'Rolar'}</button>
              <button className={'g' + (palco ? ' ativo' : '')} onClick={alternarPalco} aria-pressed={palco} title="Fundo escuro para o palco"><Icone nome="lua" />Palco</button>
              <button className="g" onClick={() => setCheia(c => !c)} aria-pressed={cheia}><Icone nome={cheia ? 'reduzir' : 'expandir'} />{cheia ? 'Sair da tela cheia' : 'Tela cheia'}</button>
              {sel.link_url && <a className="g" href={sel.link_url} target="_blank" rel="noopener noreferrer"><Icone nome="play" />Link</a>}
              {sel.pdf_url && <a className="g" href={sel.pdf_url} target="_blank" rel="noopener noreferrer"><Icone nome="pdf" />PDF</a>}
              {lider && <button className="g" onClick={editar}><Icone nome="editar" />Alterar</button>}
              {lider && <Botao className="g d" ocupado="Excluindo..." onClick={excluir}><Icone nome="lixeira" />Excluir</Botao>}
            </div>
            {sel.cifra.trim() ? (
              <pre className="chart" style={{ fontSize: `${fonte}rem` }}>
                {transporCifra(sel.cifra, sel.tom, tomAtual).split('\n').map((l, i) => (
                  <span key={i} className={ehSecao(l) ? 'sec' : ehLinhaDeAcordes(l) ? 'c' : undefined}>{l + '\n'}</span>
                ))}
              </pre>
            ) : (
              <p className="empty">Esta música ainda não tem cifra.{lider ? ' Toque em Alterar para colar a cifra.' : ''}</p>
            )}
            {seq && idx >= 0 && (
              <div className="seq-barra">
                <button className="g" disabled={idx === 0} onClick={() => irSeq(idx - 1)}>
                  <Icone nome="voltar" />
                  <span><small>Anterior</small><b>{idx > 0 ? tituloDe(seq[idx - 1].id) : '—'}</b></span>
                </button>
                <span className="seq-meio"><small>{rotuloSeq ?? 'Repertório'}</small><b>{idx + 1} de {seq.length}</b></span>
                <button className="p" disabled={idx === seq.length - 1} onClick={() => irSeq(idx + 1)}>
                  <span><small>Próxima</small><b>{idx < seq.length - 1 ? `${tituloDe(seq[idx + 1].id)} · ${seq[idx + 1].tom}` : 'Fim do repertório'}</b></span>
                  <Icone nome="direita" />
                </button>
              </div>
            )}
          </>
        ) : (
          <div className="vazio-det">
            <b>Escolha uma música</b>
            <p className="empty">A cifra aparece aqui, e você pode trocar o tom na hora.</p>
          </div>
        )}
      </section>
    </div>
  )
}
