import { useCallback, useEffect, useState, type FormEvent } from 'react'
import { supabase } from '../lib/supabase'
import { api } from '../lib/api'
import type { Membro } from '../types'

type Dados = { nome: string; email: string; lider: boolean }

export default function Equipe() {
  const [membros, setMembros] = useState<Membro[]>([])
  const [f, setF] = useState<Dados>({ nome: '', email: '', lider: false })
  const [msg, setMsg] = useState<{ ok: boolean; texto: string } | null>(null)
  const [ocupado, setOcupado] = useState('')

  const carregar = useCallback(async () => {
    const { data } = await supabase.from('membros').select('*').order('nome')
    setMembros((data ?? []) as Membro[])
  }, [])
  useEffect(() => { carregar() }, [carregar])

  async function convidar(dados: Dados, chave: string) {
    setOcupado(chave)
    setMsg(null)
    try {
      await api('convidar', 'POST', dados)
      setMsg({ ok: true, texto: `Senha enviada para ${dados.email}.` })
      if (chave === 'novo') setF({ nome: '', email: '', lider: false })
    } catch (e) {
      setMsg({ ok: false, texto: (e as Error).message })
    }
    setOcupado('')
    carregar()
  }

  const enviar = (e: FormEvent) => { e.preventDefault(); convidar(f, 'novo') }

  return (
    <>
      <section>
        <h2>Convidar por e-mail</h2>
        <p className="empty">O sistema cria uma senha temporária e envia para o e-mail. No primeiro acesso, a pessoa define a própria senha.</p>
        <form className="f" onSubmit={enviar}>
          <input placeholder="Nome" aria-label="Nome" value={f.nome} onChange={e => setF({ ...f, nome: e.target.value })} required />
          <input type="email" placeholder="E-mail" aria-label="E-mail" value={f.email} onChange={e => setF({ ...f, email: e.target.value })} required />
          <label className="chip" style={{ justifySelf: 'start' }}>
            <input type="checkbox" checked={f.lider} onChange={e => setF({ ...f, lider: e.target.checked })} />
            Também será líder
          </label>
          <button className="p" type="submit" disabled={ocupado === 'novo'}>
            {ocupado === 'novo' ? 'Enviando...' : 'Enviar convite'}
          </button>
        </form>
        {msg && <p className={msg.ok ? 'ok' : 'erro'} role="status">{msg.texto}</p>}
      </section>

      <section>
        <h2>Equipe</h2>
        <div className="list">
          {membros.length === 0 && <p className="empty">Nenhum membro ainda.</p>}
          {membros.map(m => (
            <div key={m.id} className="row">
              <span>
                <b>{m.nome}{m.lider ? ' (líder)' : ''}</b>
                <small>{m.email ?? 'Sem e-mail cadastrado'}</small>
              </span>
              <i>{m.user_id ? 'Com acesso' : 'Sem acesso'}</i>
              {m.email && (
                <button
                  className="g"
                  disabled={ocupado === m.id}
                  onClick={() => convidar({ nome: m.nome, email: m.email!, lider: m.lider }, m.id)}
                >
                  {ocupado === m.id ? 'Enviando...' : 'Reenviar senha'}
                </button>
              )}
            </div>
          ))}
        </div>
      </section>
    </>
  )
}
