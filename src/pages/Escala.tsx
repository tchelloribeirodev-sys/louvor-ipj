import { useCallback, useEffect, useRef, useState } from 'react'
import { baixarIcs, urlGoogleAgenda, urlOutlookAgenda, type EventoAgenda } from '../lib/agenda'
import Botao from '../components/Botao'
import { supabase } from '../lib/supabase'
import Icone from '../components/Icone'
import { baixarImagens, compartilharImagens, gerarImagensEscala, type CultoImg } from '../lib/imagemEscala'
import { confirmar } from '../components/Confirmar'
import { avisar } from '../components/Avisos'
import Avatar, { GrupoAvatares } from '../components/Avatar'
import EscolherMusica from '../components/EscolherMusica'
import SeletorMes, { filtrarMes, useFiltroMes } from '../components/SeletorMes'
import { FUNCOES, type Culto, type EscalaItem, type Funcao, type Membro, type Musica, type RepertorioItem } from '../types'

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

/** Só o primeiro nome (imagem e resumo do WhatsApp). */
const primeiroNome = (n: string) => n.trim().split(/\s+/)[0]

export default function Escala({ lider, verTudo, membroId, onAbrirCifra }: { lider: boolean; verTudo: boolean; membroId: string | null; onAbrirCifra: (id: string, tom: string, sequencia?: { id: string; tom: string }[], rotulo?: string) => void }) {
  const [cultos, setCultos] = useState<Culto[]>([])
  const [membros, setMembros] = useState<Membro[]>([])
  const [cultoId, setCultoId] = useState<string | null>(null)
  const [escala, setEscala] = useState<EscalaItem[]>([])
  const [todas, setTodas] = useState<EscalaItem[]>([]) // escala de todos os cultos (para as fotos nos cards)
  const [rep, setRep] = useState<RepertorioItem[]>([])
  const [musicas, setMusicas] = useState<Musica[]>([])
  const filtro = useFiltroMes()
  const mesIniciado = useRef(false)
  const [editando, setEditando] = useState(false)
  const [rascunho, setRascunho] = useState<{ funcao: Funcao; membro_id: string }[]>([])
  const [repRasc, setRepRasc] = useState<{ musica_id: string; tom: string }[]>([])
  const [vocais, setVocais] = useState<Set<string>>(new Set()) // chaves "membro|função" cadastradas em Equipe
  const [indisp, setIndisp] = useState<{ membro_id: string; data: string }[]>([])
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
    supabase.from('membro_funcoes').select('membro_id, funcao').then(({ data }) => setVocais(new Set((data ?? []).map(x => `${x.membro_id}|${x.funcao}`))))
    supabase.from('indisponibilidades').select('membro_id, data').then(({ data }) => setIndisp((data ?? []) as { membro_id: string; data: string }[]))
    supabase.from('membros').select('*').order('nome')
      .then(({ data }) => setMembros((data ?? []) as Membro[]))
  }, [carregarCultos])

  useEffect(() => { carregarEscala() }, [carregarEscala])
  useEffect(() => { setEditando(false) }, [cultoId])

  // visibilidade: líder vê tudo; os demais só os cultos em que estão escalados
  const meus = new Set(todas.filter(e => e.membro_id === membroId).map(e => e.culto_id))
  const acessiveis = cultos.filter(c => verTudo || (membroId !== null && meus.has(c.id)))

  // abre o calendário no mês do próximo culto
  useEffect(() => {
    if (mesIniciado.current || acessiveis.length === 0) return
    mesIniciado.current = true
    const alvo = acessiveis.find(c => c.data >= hoje()) ?? acessiveis[acessiveis.length - 1]
    filtro.setMes(alvo.data.slice(0, 7))
  })

  const carregarRep = useCallback(async () => {
    const r = await supabase.from('repertorio').select('*').order('ordem')
    setRep((r.data ?? []) as RepertorioItem[])
  }, [])

  useEffect(() => {
    (async () => {
      await carregarRep()
      const cols = 'id, titulo, artista, tom, categoria, pdf_url'
      let m = await supabase.from('musicas').select(cols + ', link_url')
      if (m.error) m = await supabase.from('musicas').select(cols) as typeof m // coluna link_url ainda não criada
      setMusicas((m.data ?? []) as unknown as Musica[])
    })()
  }, [carregarRep])

  const ativos = membros.filter(m => m.ativo && !m.som) // quem é do som não entra na escala

  // edição em rascunho: nada vai ao banco até clicar em Salvar
  const repAtual = () => rep.filter(i => i.culto_id === cultoId).sort((a, b) => a.ordem - b.ordem)
  const abrirEdicao = () => {
    setRascunho(escala.map(e => ({ funcao: e.funcao, membro_id: e.membro_id })))
    setRepRasc(repAtual().map(i => ({ musica_id: i.musica_id, tom: i.tom })))
    setEditando(true)
  }
  const moverRep = (i: number, dir: -1 | 1) => setRepRasc(l => {
    const j = i + dir; if (j < 0 || j >= l.length) return l
    const n = [...l]; [n[i], n[j]] = [n[j], n[i]]; return n
  })
  const estaEscalado = (f: Funcao, m: string) => rascunho.some(e => e.funcao === f && e.membro_id === m)
  // Cada função lista só quem está cadastrado nela (mantém quem já estava escalado, para não sumir da edição)
  const candidatos = (f: Funcao) => ativos.filter(m => vocais.has(`${m.id}|${f}`) || estaEscalado(f, m.id))
  const alternar = (funcao: Funcao, membro_id: string) =>
    setRascunho(l => (l.some(e => e.funcao === funcao && e.membro_id === membro_id)
      ? l.filter(e => !(e.funcao === funcao && e.membro_id === membro_id))
      : [...l, { funcao, membro_id }]))
  const definirUnico = (funcao: Funcao, membro_id: string) =>
    setRascunho(l => [...l.filter(e => e.funcao !== funcao), ...(membro_id ? [{ funcao, membro_id }] : [])])

  const dataDoCulto = cultos.find(c => c.id === cultoId)?.data
  const indisponivel = (membroId: string) => !!dataDoCulto && indisp.some(i => i.membro_id === membroId && i.data === dataDoCulto)

  async function salvarEscala() {
    const ind = [...new Set(rascunho.filter(x => indisponivel(x.membro_id)).map(x => membros.find(m => m.id === x.membro_id)?.nome ?? ''))]
    if (ind.length && !(await confirmar(`${ind.join(', ')} marcou(aram) indisponibilidade nesta data. Salvar mesmo assim?`, 'Escalar indisponível?', 'Salvar mesmo assim'))) return
    const tirar = escala.filter(e => !rascunho.some(r => r.funcao === e.funcao && r.membro_id === e.membro_id))
    const por = rascunho.filter(r => !escala.some(e => e.funcao === r.funcao && e.membro_id === r.membro_id))
    if (tirar.length) {
      const { error } = await supabase.from('escala').delete().in('id', tirar.map(e => e.id))
      if (error) return setErro(error.message)
    }
    if (por.length) {
      const { error } = await supabase.from('escala').insert(por.map(p => ({ culto_id: cultoId, ...p })))
      if (error) return setErro(error.message)
    }
    // repertório: remove o que saiu, grava ordem/tom do que ficou e inclui o novo
    const atuais = repAtual()
    const sairam = atuais.filter(a => !repRasc.some(x => x.musica_id === a.musica_id))
    if (sairam.length) {
      const { error } = await supabase.from('repertorio').delete().in('id', sairam.map(a => a.id))
      if (error) return setErro(error.message)
    }
    for (let k = 0; k < repRasc.length; k++) {
      const x = repRasc[k], ex = atuais.find(a => a.musica_id === x.musica_id)
      const { error } = ex
        ? (ex.ordem === k + 1 && ex.tom === x.tom ? { error: null } : await supabase.from('repertorio').update({ ordem: k + 1, tom: x.tom }).eq('id', ex.id))
        : await supabase.from('repertorio').insert({ culto_id: cultoId, musica_id: x.musica_id, ordem: k + 1, tom: x.tom })
      if (error) return setErro(error.message)
    }
    setErro('')
    await Promise.all([carregarEscala(), carregarRep()])
    setEditando(false)
    avisar('Escala salva.')
  }

  async function criarCulto() {
    const { data, error } = await supabase
      .from('cultos').insert({ data: nova.data, titulo: nova.titulo.trim() || 'Culto' }).select().single()
    if (error) return setErro(error.message)
    setNova({ ...nova, titulo: '' })
    await carregarCultos()
    setCultoId(data.id)
    filtro.setMes(data.data.slice(0, 7))
  }

  async function excluirCulto() {
    if (!cultoId || !(await confirmar('Excluir este culto e a escala dele?', 'Excluir culto'))) return
    const { error } = await supabase.from('cultos').delete().eq('id', cultoId)
    if (error) return setErro(error.message)
    setCultoId(null)
    await carregarCultos()
  }

  const pessoasDe = (id: string) => {
    const ids = [...new Set(todas.filter(e => e.culto_id === id).map(e => e.membro_id))]
    return ids.map(i => membros.find(m => m.id === i)).filter((m): m is Membro => !!m)
  }
  const musicasDe = (id: string) =>
    rep.filter(r => r.culto_id === id).map(r => ({ item: r, m: musicas.find(x => x.id === r.musica_id) })).filter(x => x.m)

  async function copiarResumo(c: Culto) {
    const porFuncao = FUNCOES.map(f => {
      const nomes = todas.filter(e => e.culto_id === c.id && e.funcao === f.nome)
        .map(e => nomeCurto(e.membro_id)).filter(Boolean)
      return nomes.length ? `• ${f.nome}: ${nomes.join(', ')}` : null
    }).filter(Boolean)
    const mus = musicasDe(c.id).map((x, i) => `${i + 1}. ${x.m!.titulo}`)
    const data = new Date(c.data + 'T12:00').toLocaleDateString('pt-BR', { weekday: 'long', day: '2-digit', month: '2-digit' })
    const txt = [`*${c.titulo}* — ${data}`, '', '*Equipe*', ...(porFuncao.length ? porFuncao : ['(ninguém escalado)']), '', '*Músicas*', ...(mus.length ? mus : ['(repertório em aberto)'])].join('\n')
    try { await navigator.clipboard.writeText(txt); avisar('Resumo copiado. É só colar no grupo.') }
    catch { avisar('Não foi possível copiar neste navegador.', false) }
  }

  // Primeiro nome; se outra pessoa que também toca/canta tem o mesmo primeiro nome, acrescenta a inicial do sobrenome
  const nomeCurto = (id: string) => {
    const m = membros.find(x => x.id === id)
    if (!m) return ''
    const prim = primeiroNome(m.nome)
    const atuantes = (x: Membro) => [...vocais].some(k => k.startsWith(x.id + '|'))
    const repetido = membros.some(o => o.id !== m.id && atuantes(o) && primeiroNome(o.nome).toLowerCase() === prim.toLowerCase())
    const sobre = m.nome.trim().split(/\s+/).slice(1).pop()
    return repetido && atuantes(m) && sobre ? `${prim} ${sobre[0].toUpperCase()}.` : prim
  }
  const [menuAgenda, setMenuAgenda] = useState<string | null>(null)
  const [gerandoImg, setGerandoImg] = useState(false)
  const celular = typeof window !== 'undefined' && window.matchMedia('(pointer: coarse)').matches // toque = celular/tablet: compartilhar; mouse = desktop: salvar

  // Substituição de um membro já escalado (fica registrada para o relatório)
  const [subst, setSubst] = useState<{ item: EscalaItem; novoId: string; motivo: string } | null>(null)
  const [salvandoSubst, setSalvandoSubst] = useState(false)
  const candidatosSubst = subst
    ? ativos.filter(m => m.id !== subst.item.membro_id && vocais.has(`${m.id}|${subst.item.funcao}`)
        && !escala.some(e => e.funcao === subst.item.funcao && e.membro_id === m.id))
    : []
  async function confirmarSubstituicao() {
    if (!subst || !subst.novoId) return
    const { item, novoId, motivo } = subst
    const novo = membros.find(m => m.id === novoId), antigo = membros.find(m => m.id === item.membro_id)
    const culto = cultos.find(c => c.id === item.culto_id)
    if (!novo || !antigo || !culto) return
    const avisosS: string[] = []
    if (indisp.some(i => i.membro_id === novoId && i.data === culto.data)) avisosS.push(`${novo.nome} marcou indisponibilidade nesta data.`)
    const naEscala = (f: string) => escala.some(e => e.membro_id === novoId && e.funcao === f)
    const INSTR = ['Violão', 'Guitarra', 'Baixo', 'Teclado', 'Bateria']
    if (INSTR.includes(item.funcao)) {
      const outro = INSTR.find(f => f !== item.funcao && naEscala(f))
      if (outro) avisosS.push(`${novo.nome} já toca ${outro} neste culto (dois instrumentos).`)
      if (item.funcao === 'Bateria' && naEscala('Vocal')) avisosS.push(`${novo.nome} já canta neste culto e quem toca bateria não canta.`)
    }
    if (item.funcao === 'Vocal' && naEscala('Bateria')) avisosS.push(`${novo.nome} toca bateria neste culto e não canta no mesmo dia.`)
    if (avisosS.length && !(await confirmar(avisosS.join('\n') + '\nSubstituir mesmo assim?', 'Substituir com conflito?', 'Substituir'))) return
    setSalvandoSubst(true)
    const up = await supabase.from('escala').update({ membro_id: novoId }).eq('id', item.id)
    if (up.error) { setSalvandoSubst(false); return avisar(up.error.message, false) }
    const log = await supabase.from('substituicoes').insert({
      culto_id: item.culto_id, funcao: item.funcao, saiu_membro_id: item.membro_id, entrou_membro_id: novoId, motivo: motivo.trim() || null,
    })
    await carregarEscala()
    setSalvandoSubst(false); setSubst(null)
    if (log.error) return avisar(`Escala atualizada, mas o registro da substituição falhou: ${log.error.message}`, false)
    avisar(`${antigo.nome} substituído(a) por ${novo.nome}.`)
  }
  const paraImagem = (c: Culto): CultoImg => {
    const nomes = (f: string) => todas.filter(e => e.culto_id === c.id && e.funcao === f)
      .map(e => nomeCurto(e.membro_id)).filter(Boolean) as string[]
    return {
      data: c.data, titulo: c.titulo,
      instrumentos: { Bateria: nomes('Bateria'), Baixo: nomes('Baixo'), Violão: nomes('Violão'), Teclado: nomes('Teclado'), Guitarra: nomes('Guitarra') },
      vozes: nomes('Vocal'),
      musicas: musicasDe(c.id).map(x => x.m!.titulo),
    }
  }
  async function compartilharImagem(cultosAlvo: Culto[], nome: string, salvar = false) {
    if (!cultosAlvo.length) return avisar('Não há cultos neste mês.', false)
    setGerandoImg(true)
    try {
      const blobs = await gerarImagensEscala(cultosAlvo.map(paraImagem))
      if (salvar) { baixarImagens(blobs, nome); avisar(blobs.length > 1 ? 'Imagens salvas na pasta de downloads.' : 'Imagem salva na pasta de downloads.'); setGerandoImg(false); return }
      const r = await compartilharImagens(blobs, nome)
      if (r === 'baixado') avisar('Imagem baixada. Envie pelo WhatsApp.')
    } catch (e) { avisar((e as Error).message, false) }
    setGerandoImg(false)
  }

  const lista = filtrarMes(acessiveis, filtro.mes)

  const eventoDe = (c: Culto): EventoAgenda => {
    const eq = todas.filter(e => e.culto_id === c.id)
    const meu = eq.filter(e => e.membro_id === membroId).map(e => e.funcao)
    const equipe = eq.map(e => `${membros.find(m => m.id === e.membro_id)?.nome ?? ''} (${e.funcao})`).join(', ')
    const rep = musicasDe(c.id).map(({ item, m }, i) => `${i + 1}. ${m!.titulo} (${item.tom})`).join('\n')
    return {
      titulo: `Louvor: ${c.titulo}`, data: c.data,
      descricao: [meu.length ? `Você: ${meu.join(', ')}` : '', equipe && `Equipe: ${equipe}`, rep && `Repertório:\n${rep}`].filter(Boolean).join('\n\n'),
    }
  }

  const card = (c: Culto) => {
    const aberto = c.id === cultoId
    const pessoas = pessoasDe(c.id)
    const mus = musicasDe(c.id)
    return (
      <div className={'culto-card' + (aberto ? ' aberto' : '')}>
        <button className="culto-topo" aria-expanded={aberto} onClick={() => setCultoId(aberto ? null : c.id)}>
          <span className="data-bloco" aria-hidden="true"><small>{partes(c.data).mes}</small><b>{partes(c.data).dia}</b></span>
          <span className="culto-info">
            <b>{c.titulo}</b>
            <small>{partes(c.data).sem} · {fmt(c.data)}{c.data === hoje() ? ' · hoje' : ''}</small>
            <span className="culto-linha">
              {pessoas.length > 0
                ? <><GrupoAvatares pessoas={pessoas} max={4} /><small>{pessoas.length} escalado{pessoas.length === 1 ? '' : 's'}</small></>
                : <small>Ninguém escalado</small>}
            </span>
          </span>
          <svg className="seta" width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round" aria-hidden="true"><path d="M6 9l6 6 6-6" /></svg>
        </button>

        {aberto && (
          <div className="culto-corpo">
            <div className="colunas">
              <div>
                <h3 className="col-titulo">Equipe escalada</h3>
                {escala.length === 0 ? <p className="vazio-txt">Ninguém escalado ainda.</p> : (
                  <ul className="equipe-lista">
                    {escala.map(e => {
                      const m = membros.find(x => x.id === e.membro_id)
                      return m && (
                        <li key={e.id}>
                          <Avatar nome={m.nome} foto={m.foto_url} tam={32} />
                          <span><b>{m.nome}</b><small>{e.funcao}</small></span>
                          {lider && !editando && (
                            <button className="g subst-btn" onClick={() => setSubst({ item: e, novoId: '', motivo: '' })} aria-label={`Substituir ${m.nome}`}>
                              <Icone nome="desfazer" />Substituir
                            </button>
                          )}
                        </li>
                      )
                    })}
                  </ul>
                )}
              </div>
              <div>
                <h3 className="col-titulo">Repertório <span>({mus.length})</span></h3>
                {mus.length === 0 ? <p className="vazio-txt">Repertório ainda em aberto.</p> : (
                  <ol className="musicas-lista">
                    {mus.map(({ item, m }, i) => (
                      <li key={item.id}>
                        <span className="n">{i + 1}.</span>
                        <span className="t"><b>{m!.titulo}</b><small>{m!.categoria}{m!.artista ? ` · ${m!.artista}` : ''}</small></span>
                        <span className="tom-pill">{item.tom}</span>
                        <span className="links">
                          <button className="g" onClick={() => onAbrirCifra(m!.id, item.tom, mus.map(x => ({ id: x.m!.id, tom: x.item.tom })), `${c.titulo} · ${fmt(c.data)}`)}><Icone nome="nota" />Cifra</button>
                          {m!.link_url && <a className="g" href={m!.link_url} target="_blank" rel="noopener noreferrer"><Icone nome="play" />Link</a>}
                          {m!.pdf_url && <a className="g" href={m!.pdf_url} target="_blank" rel="noopener noreferrer"><Icone nome="pdf" />PDF</a>}
                        </span>
                      </li>
                    ))}
                  </ol>
                )}
              </div>
            </div>

            <div className="culto-rodape" style={{ flexDirection: 'column', alignItems: 'stretch' }}>
              <button className="g" aria-expanded={menuAgenda === c.id} onClick={() => setMenuAgenda(menuAgenda === c.id ? null : c.id)}><Icone nome="Escala" />Adicionar ao calendário</button>
              {menuAgenda === c.id && (
                <div className="chips" role="menu" aria-label="Escolha o aplicativo de calendário">
                  <a className="chip" role="menuitem" href={urlGoogleAgenda(eventoDe(c))} target="_blank" rel="noopener noreferrer" onClick={() => setMenuAgenda(null)}>Google Agenda</a>
                  <button className="chip" role="menuitem" onClick={() => { baixarIcs([eventoDe(c)], `culto-${c.data}`); setMenuAgenda(null) }}>Apple (iPhone / Mac)</button>
                  <a className="chip" role="menuitem" href={urlOutlookAgenda(eventoDe(c))} target="_blank" rel="noopener noreferrer" onClick={() => setMenuAgenda(null)}>Outlook</a>
                  <button className="chip" role="menuitem" onClick={() => { baixarIcs([eventoDe(c)], `culto-${c.data}`); setMenuAgenda(null) }}>Outro (arquivo .ics)</button>
                </div>
              )}
            </div>

            {lider && (
              <div className="culto-rodape">
                <Botao className="g" ocupado="Copiando..." onClick={() => copiarResumo(c)}><Icone nome="copiar" />Copiar resumo para o WhatsApp</Botao>
              </div>
            )}

            {lider && (
              <div className="editar-escala">
                {!editando ? (
                  <button className="g" onClick={abrirEdicao}><Icone nome="editar" />Editar escala</button>
                ) : (
                  <>
                    <div className="grid">
                      {FUNCOES.map(({ nome, multi }) =>
                        multi ? (
                          <div key={nome} className="multi">
                            <span className="lbl">{nome}</span>
                            <div className="chips">
                              {candidatos(nome).length === 0 && <span className="empty">Nenhum membro cadastrado em {nome}. Marque em Equipe → editar.</span>}
                              {candidatos(nome).map(m => (
                                <label key={m.id} className={'chip' + (estaEscalado(nome, m.id) ? ' on' : '') + (indisponivel(m.id) ? ' indisp' : '')} title={indisponivel(m.id) ? 'Marcou indisponibilidade nesta data' : undefined}>
                                  <input type="checkbox" checked={estaEscalado(nome, m.id)} onChange={() => alternar(nome, m.id)} />
                                  {m.nome}{indisponivel(m.id) ? ' (indisponível)' : ''}
                                </label>
                              ))}
                            </div>
                          </div>
                        ) : (
                          <label key={nome} className="fld">
                            {nome}
                            <select value={rascunho.find(e => e.funcao === nome)?.membro_id ?? ''} onChange={e => definirUnico(nome, e.target.value)}>
                              <option value="">Vaga em aberto</option>
                              {candidatos(nome).map(m => <option key={m.id} value={m.id}>{m.nome}{indisponivel(m.id) ? ' (indisponível)' : ''}</option>)}
                            </select>
                          </label>
                        ),
                      )}
                    </div>
                    <div className="editor-rep">
                      <h3 className="col-titulo">Repertório <span>({repRasc.length})</span></h3>
                      <EscolherMusica musicas={musicas.filter(m => !repRasc.some(x => x.musica_id === m.id))}
                        onAdicionar={m => setRepRasc(l => [...l, { musica_id: m.id, tom: m.tom }])} />
                      {repRasc.length === 0 ? <p className="vazio-txt">Nenhuma música escolhida.</p> : (
                        <ol className="musicas-lista">
                          {repRasc.map((x, i) => {
                            const m = musicas.find(y => y.id === x.musica_id)
                            return m && (
                              <li key={x.musica_id}>
                                <span className="n">{i + 1}.</span>
                                <span className="t"><b>{m.titulo}</b><small>{m.categoria}</small></span>
                                <span className="tom-pill">{x.tom}</span>
                                <span className="links">
                                  <button className="g" onClick={() => moverRep(i, -1)} disabled={i === 0} aria-label="Subir"><Icone nome="cima" /></button>
                                  <button className="g" onClick={() => moverRep(i, 1)} disabled={i === repRasc.length - 1} aria-label="Descer"><Icone nome="baixo" /></button>
                                  <button className="g d" onClick={() => setRepRasc(l => l.filter(y => y.musica_id !== x.musica_id))} aria-label="Remover"><Icone nome="lixeira" /></button>
                                </span>
                              </li>
                            )
                          })}
                        </ol>
                      )}
                    </div>
                    <div className="add" style={{ marginTop: '.9rem' }}>
                      <Botao className="p" ocupado="Salvando..." onClick={salvarEscala}><Icone nome="salvar" />Salvar</Botao>
                      <button className="g" onClick={() => setEditando(false)}><Icone nome="fechar" />Cancelar</button>
                      <Botao className="g d" style={{ marginLeft: 'auto' }} ocupado="Excluindo..." onClick={excluirCulto}><Icone nome="lixeira" />Excluir este culto</Botao>
                    </div>
                  </>
                )}
              </div>
            )}
          </div>
        )}
      </div>
    )
  }

  return (
    <>
      {erro && <p className="erro" role="alert">{erro}</p>}

      {lider && (
        <section>
          <h2>Novo culto ou ensaio</h2>
          <div className="add" style={{ marginTop: 0 }}>
            <input type="date" aria-label="Data" value={nova.data} onChange={e => setNova({ ...nova, data: e.target.value })} />
            <input placeholder="Título (ex.: Ensaio de sábado)" aria-label="Título" value={nova.titulo}
              onChange={e => setNova({ ...nova, titulo: e.target.value })} />
            <Botao className="p" ocupado="Adicionando..." onClick={criarCulto}><Icone nome="mais" />Adicionar culto</Botao>
          </div>
        </section>
      )}

      <div className="com-mes">
        <SeletorMes datas={acessiveis.map(c => c.data)} mes={filtro.mes} onMes={filtro.setMes} />
        {lider && lista.length > 0 && (
          <div className="add">
            <button className="g" disabled={gerandoImg} onClick={() => compartilharImagem(lista, `escala-${filtro.mes}`, !celular)}>
              <Icone nome={celular ? 'imagem' : 'salvar'} />
              {gerandoImg ? 'Gerando imagem...' : celular ? 'Compartilhar o mês como imagem' : 'Salvar o mês como imagem'}
            </button>
          </div>
        )}
        <div className="sanfona">
          {lista.length === 0 && (
            <p className="empty">
              {!lider && acessiveis.length === 0 ? 'Você ainda não foi escalado para nenhum culto.' : 'Nenhum culto neste período.'}
            </p>
          )}
          {lista.map(c => <div key={c.id}>{card(c)}</div>)}
        </div>
      </div>

      {subst && (
        <div className="modal-fundo" onClick={() => !salvandoSubst && setSubst(null)}>
          <div className="modal" role="dialog" aria-modal="true" aria-labelledby="subst-t" onClick={e => e.stopPropagation()}>
            <h2 id="subst-t">Substituir {membros.find(m => m.id === subst.item.membro_id)?.nome}</h2>
            <p className="empty" style={{ marginTop: 0 }}>Função: <b>{subst.item.funcao}</b>. A troca fica registrada no relatório de substituições.</p>
            <label className="fld">Quem entra
              <select value={subst.novoId} onChange={e => setSubst({ ...subst, novoId: e.target.value })}>
                <option value="">Escolha…</option>
                {candidatosSubst.map(m => {
                  const d = cultos.find(c => c.id === subst.item.culto_id)?.data
                  const ind = !!d && indisp.some(i => i.membro_id === m.id && i.data === d)
                  return <option key={m.id} value={m.id}>{m.nome}{ind ? ' (indisponível)' : ''}</option>
                })}
              </select>
            </label>
            {candidatosSubst.length === 0 && <p className="empty">Ninguém mais está cadastrado em {subst.item.funcao}. Marque em Equipe → editar.</p>}
            <label className="fld">Motivo (opcional)
              <input value={subst.motivo} maxLength={120} placeholder="Ex.: viagem, doença…" onChange={e => setSubst({ ...subst, motivo: e.target.value })} />
            </label>
            <div className="add">
              <button className="p" disabled={!subst.novoId || salvandoSubst} onClick={confirmarSubstituicao}>{salvandoSubst ? 'Salvando...' : 'Substituir'}</button>
              <button className="g" disabled={salvandoSubst} onClick={() => setSubst(null)}>Cancelar</button>
            </div>
          </div>
        </div>
      )}
    </>
  )
}
