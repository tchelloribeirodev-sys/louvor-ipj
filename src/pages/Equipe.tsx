import { useCallback, useEffect, useState, type FormEvent } from 'react'
import { supabase } from '../lib/supabase'
import { api } from '../lib/api'
import type { Membro } from '../types'
import Icone from '../components/Icone'
import { avisar } from '../components/Avisos'
import { confirmar } from '../components/Confirmar'
import Avatar from '../components/Avatar'
import FotoMembro from '../components/FotoMembro'

type Dados = { nome: string; email: string; lider: boolean }
const vazio: Dados = { nome: '', email: '', lider: false }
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

  const carregar = useCallback(async () => {
    const { data } = await supabase.from('membros').select('*').order('nome')
    setMembros((data ?? []) as Membro[])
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
        .insert({ nome: novo.nome.trim(), email: email || null, lider: novo.lider })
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
    setEd({ nome: m.nome, email: m.email ?? '', lider: m.lider })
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
      // e-mail novo ainda não recebeu convite
      ...(mudouEmail ? { convite_enviado_em: null } : {}),
    }).eq('id', m.id)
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
            <label className="chip" aria-disabled={!novo.email}>
              <input type="checkbox" checked={convidarJa} disabled={!novo.email} onChange={e => setConvidarJa(e.target.checked)} />
              Enviar convite agora
            </label>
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
                <b>{m.nome}{m.lider ? ' (líder)' : ''}</b>
                <small>{m.email ?? 'Sem e-mail cadastrado'}</small>
              </span>
              <Status m={m} />
              <div className="acoes">
                <button className="g" onClick={() => editar(m)} disabled={!!editando}><Icone nome="editar" />Editar</button>
                {m.email && (
                  <button className="g" disabled={ocupado === m.id} onClick={() => convidar(m)}>
                    <Icone nome="enviar" />{ocupado === m.id ? 'Enviando...' : m.convite_enviado_em ? 'Reenviar convite' : 'Enviar convite'}
                  </button>
                )}
                <button className="g perigo" disabled={ocupado === m.id || !!editando} onClick={() => excluir(m)}><Icone nome="lixeira" />Excluir</button>
              </div>
            </div>
          ))}
        </div>
      </section>
    </>
  )
}
