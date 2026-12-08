import { useCallback, useEffect, useState, type FormEvent } from 'react'
import { supabase } from '../lib/supabase'
import { api } from '../lib/api'
import { FUNCOES, NIVEIS, type Funcao, type Habilidade, type Membro } from '../types'
import Icone from '../components/Icone'
import { avisar } from '../components/Avisos'
import { confirmar } from '../components/Confirmar'
import Avatar from '../components/Avatar'
import FotoMembro from '../components/FotoMembro'

type GeneroForm = '' | 'M' | 'F'
type Dados = { nome: string; email: string; lider: boolean; som: boolean, genero: string; tipo_vocal: string }
const vazio: Dados = { nome: '', email: '', lider: false, som: false, genero: '' as '' | 'M' | 'F', tipo_vocal: '' }
const emailValido = (e: string) => /^\S+@\S+\.\S+$/.test(e)

function erroBanco(msg: string) {
  if (/duplicate|membros_email_uk/i.test(msg)) return 'Já existe outro membro com este e-mail.'
  return msg
}

function Status({ m }: { m: Membro }) {
  if (!m.email) return <span className="tag">Sem e-mail</span>
  if (m.convite_enviado_em) {
    const d = new Date(m.convite_enviado_em).toLocaleDateString('pt-BR')
    return <span className="tag ok" title={`Convite enviado em ${d}`}>Convite enviado · {d}</span>
  }
  return <span className="tag pend">Convite não enviado</span>
}

export default function Equipe() {
  const [membros, setMembros] = useState<Membro[]>([])
  const [novo, setNovo] = useState<Dados>(vazio)
  const [convidarJa, setConvidarJa] = useState(false)
  const [editando, setEditando] = useState<string | null>(null)
  const [ed, setEd] = useState<Dados>(vazio)
  const [ocupado, setOcupado] = useState('')
  const [habs, setHabs] = useState<Habilidade[]>([])
  const [hedit, setHedit] = useState<Partial<Record<Funcao, 1 | 2 | 3>>>({})

  const carregar = useCallback(async () => {
    const { data } = await supabase.from('membros').select('*').order('nome')
    setMembros((data ?? []) as Membro[])
    const h = await supabase.from('membro_funcoes').select('*')
    setHabs((h.data ?? []) as Habilidade[])
  }, [])
  useEffect(() => { carregar() }, [carregar])

  async function enviarConvite(id: string) {
    const r = await api<{ email: string }>('convidar', 'POST', { id })
    avisar(`Convite enviado para ${r.email}.`)
  }

  async function adicionar(e: FormEvent) {
    e.preventDefault()
    const email = novo.email.trim().toLowerCase()
    if (email && !emailValido(email)) return avisar('E-mail inválido.', false)
    setOcupado('novo')
    try {
      const { data, error } = await supabase.from('membros')
        .insert({ nome: novo.nome.trim(), email: email || null, lider: novo.lider, som: novo.som, genero: novo.genero || null })
        .select('id').single()
      if (error) throw new Error(erroBanco(error.message))
      if (convidarJa && email) {
        try { await enviarConvite(data.id) } catch (err) {
          avisar(`Membro cadastrado, mas o convite falhou: ${(err as Error).message}`, false)
        }
      } else {
        avisar(`${novo.nome.trim()} adicionado à equipe.`)
      }
      setNovo(vazio)
      setConvidarJa(false)
    } catch (err) {
      avisar((err as Error).message, false)
    }
    setOcupado('')
    carregar()
  }

  function editar(m: Membro) {
    setEditando(m.id)
    setEd({ nome: m.nome, email: m.email ?? '', lider: m.lider, som: !!m.som, genero: m.genero ?? '', tipo_vocal: m.tipo_vocal ?? '' })
    setHedit(Object.fromEntries(habs.filter(h => h.membro_id === m.id).map(h => [h.funcao, h.nivel])))
  }

  async function salvar(m: Membro, e: FormEvent) {
    e.preventDefault()
    const email = ed.email.trim().toLowerCase()
    if (email && !emailValido(email)) return avisar('E-mail inválido.', false)
    const mudouEmail = (m.email ?? '') !== email
    setOcupado(m.id)
    const { error } = await supabase.from('membros').update({
      nome: ed.nome.trim(),
      email: email || null,
      lider: ed.lider,
      som: ed.som,
      genero: ed.genero || null,
      tipo_vocal: ed.genero === 'F' && hedit.Vocal ? ed.tipo_vocal || null : null,
      // e-mail novo ainda não recebeu convite
      ...(mudouEmail ? { convite_enviado_em: null } : {}),
    }).eq('id', m.id)
    if (!error) {
      // habilidades: regrava o conjunto da pessoa (quem é do som não tem funções na escala)
      const novas = ed.som ? [] : FUNCOES.filter(f => hedit[f.nome]).map(f => ({ membro_id: m.id, funcao: f.nome, nivel: hedit[f.nome]! }))
      const d = await supabase.from('membro_funcoes').delete().eq('membro_id', m.id)
      const i = !d.error && novas.length ? await supabase.from('membro_funcoes').insert(novas) : d
      if (i.error) { setOcupado(''); return avisar(`Dados salvos, mas as funções não: ${i.error.message}`, false) }
    }
    setOcupado('')
    if (error) return avisar(erroBanco(error.message), false)
    avisar(mudouEmail && email ? 'Salvo. Envie o convite para o novo e-mail.' : 'Membro atualizado.')
    setEditando(null)
    carregar()
  }

  async function convidar(m: Membro) {
    setOcupado(m.id)
    try { await enviarConvite(m.id) } catch (err) { avisar((err as Error).message, false) }
    setOcupado('')
    carregar()
  }

  async function excluir(m: Membro) {
    if (!(await confirmar(`As escalas e o histórico de ${m.nome} serão apagados, e o acesso ao app será removido. Não dá para desfazer.`, `Excluir ${m.nome}?`))) return
    setOcupado(m.id)
    try {
      await api('excluir-membro', 'POST', { id: m.id })
      avisar(`${m.nome} foi excluído da equipe.`)
    } catch (err) {
      avisar((err as Error).message, false)
    }
    setOcupado('')
    carregar()
  }

  return (
    <>
      <section>
        <h2>Adicionar membro</h2>
        <p className="empty">Cadastre só o nome agora, se quiser. O e-mail e o convite podem ser enviados depois, em “Editar”.</p>
        <form className="f" onSubmit={adicionar}>
          <input placeholder="Nome" aria-label="Nome" value={novo.nome} onChange={e => setNovo({ ...novo, nome: e.target.value })} required />
          <input type="email" placeholder="E-mail (opcional)" aria-label="E-mail" value={novo.email}
            onChange={e => { setNovo({ ...novo, email: e.target.value }); if (!e.target.value) setConvidarJa(false) }} />
          <div className="chips">
            <label className="chip">
              <input type="checkbox" checked={novo.lider} onChange={e => setNovo({ ...novo, lider: e.target.checked })} />
              Também será líder
            </label>
            <label className="chip">
              <input type="checkbox" checked={novo.som} onChange={e => setNovo({ ...novo, som: e.target.checked })} />
              Equipe de som
            </label>
            <label className="chip" aria-disabled={!novo.email}>
              <input type="checkbox" checked={convidarJa} disabled={!novo.email} onChange={e => setConvidarJa(e.target.checked)} />
              Enviar convite agora
            </label>
            <select
              aria-label="Gênero"
              value={novo.genero} // ou ed.genero no editar
              onChange={e => setNovo({ ...novo, genero: e.target.value as GeneroForm })}
            >
              <option value="">Gênero (opcional)</option>
              <option value="M">Homem</option>
              <option value="F">Mulher</option>
            </select>
          </div>
          <button className="p" type="submit" disabled={ocupado === 'novo'}>
            {ocupado === 'novo' ? 'Salvando...' : convidarJa ? 'Adicionar e enviar convite' : 'Adicionar'}
          </button>
        </form>
      </section>

      <section>
        <h2>Equipe</h2>
        <div className="list">
          {membros.length === 0 && <p className="empty">Nenhum membro ainda.</p>}
          {membros.map(m => editando === m.id ? (
            <form key={m.id} className="row editar-membro" onSubmit={e => salvar(m, e)}>
              <input placeholder="Nome" aria-label="Nome" value={ed.nome} onChange={e => setEd({ ...ed, nome: e.target.value })} required autoFocus />
              <input type="email" placeholder="E-mail" aria-label="E-mail" value={ed.email} onChange={e => setEd({ ...ed, email: e.target.value })} />
              <label className="chip">
                <input type="checkbox" checked={ed.lider} onChange={e => setEd({ ...ed, lider: e.target.checked })} />
                Líder
              </label>
              <label className="chip">
                <input type="checkbox" checked={ed.som} onChange={e => setEd({ ...ed, som: e.target.checked })} />
                Equipe de som
              </label>
              <select
                aria-label="Gênero"
                value={ed.genero}
                onChange={e => setEd({ ...ed, genero: e.target.value as GeneroForm })}
              >
                <option value="">Gênero (opcional)</option>
                <option value="M">Homem</option>
                <option value="F">Mulher</option>
              </select>
              {ed.genero === 'F' && !ed.som && hedit.Vocal && (
                <select aria-label="Tipo vocal" value={ed.tipo_vocal} onChange={e => setEd({ ...ed, tipo_vocal: e.target.value })}>
                  <option value="">Tipo vocal (opcional)</option>
                  <option value="soprano">Soprano</option>
                  <option value="contralto">Contralto</option>
                </select>
              )}
              {!ed.som && (
                <div className="habs">
                  <small className="empty">O que toca ou canta, e em que nível (usado para sugerir escalas equilibradas):</small>
                  {FUNCOES.map(({ nome }) => (
                    <div className="hab" key={nome}>
                      <label className="chip">
                        <input type="checkbox" checked={!!hedit[nome]}
                          onChange={e => setHedit(h => { const n = { ...h }; if (e.target.checked) n[nome] = 2; else delete n[nome]; return n })} />
                        {nome}
                      </label>
                      {hedit[nome] && (
                        <select aria-label={`Nível em ${nome}`} value={hedit[nome]} onChange={e => setHedit(h => ({ ...h, [nome]: Number(e.target.value) as 1 | 2 | 3 }))}>
                          {NIVEIS.map((n, k) => <option key={n} value={k + 1}>{n}</option>)}
                        </select>
                      )}
                    </div>
                  ))}
                </div>
              )}
              <div style={{ flexBasis: '100%' }}>
                <FotoMembro membro={m} aoMudar={url => { setMembros(l => l.map(x => x.id === m.id ? { ...x, foto_url: url } : x)) }} />
              </div>
              <div className="acoes">
                <button className="p" type="submit" disabled={ocupado === m.id}><Icone nome="salvar" />{ocupado === m.id ? 'Salvando...' : 'Salvar'}</button>
                <button className="g" type="button" onClick={() => setEditando(null)}><Icone nome="fechar" />Cancelar</button>
              </div>
            </form>
          ) : (
            <div key={m.id} className="row membro">
              <Avatar nome={m.nome} foto={m.foto_url} tam={32} />
              <span>
                <b>{m.nome}{m.lider ? ' (líder)' : ''}{m.som ? ' (som)' : ''}</b>
                <small>{m.email ?? 'Sem e-mail cadastrado'}</small>
                {habs.some(h => h.membro_id === m.id) && (
                  <small>{habs.filter(h => h.membro_id === m.id).map(h => `${h.funcao} · ${NIVEIS[h.nivel - 1]}`).join(' | ')}</small>
                )}
              </span>
              <Status m={m} />
              <div className="acoes">
                <button className="g" onClick={() => editar(m)} disabled={!!editando}><Icone nome="editar" />Editar</button>
                {m.email && (
                  <button className="g" disabled={ocupado === m.id} onClick={() => convidar(m)}>
                    <Icone nome="enviar" />{ocupado === m.id ? 'Enviando...' : m.convite_enviado_em ? 'Reenviar convite' : 'Enviar convite'}
                  </button>
                )}
                <button className="g perigo" disabled={ocupado === m.id || !!editando} onClick={() => excluir(m)}><Icone nome="lixeira" />{ocupado === m.id ? 'Aguarde...' : 'Excluir'}</button>
              </div>
            </div>
          ))}
        </div>
      </section>
    </>
  )
}
