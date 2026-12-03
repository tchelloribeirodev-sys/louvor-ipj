import { useEffect, useState, type FormEvent } from 'react'
import Icone from '../components/Icone'
import { api } from '../lib/api'
import SenhaInput from '../components/SenhaInput'
import { avisar } from '../components/Avisos'

interface Cfg {
  host: string; porta: number; seguro: boolean; usuario: string; senha: string
  remetente_nome: string; remetente_email: string; url_app: string
}
const vazio: Cfg = {
  host: '', porta: 587, seguro: false, usuario: '', senha: '',
  remetente_nome: 'Equipe de louvor', remetente_email: '', url_app: window.location.origin,
}

export default function ConfigEmail() {
  const [cfg, setCfg] = useState<Cfg>(vazio)
  const [temSenha, setTemSenha] = useState(false)
  const setMsg = (m: { ok: boolean; texto: string } | null) => { if (m) avisar(m.texto, m.ok) }
  const [ocupado, setOcupado] = useState('')

  useEffect(() => {
    api<Partial<Cfg> & { tem_senha?: boolean }>('email-config')
      .then(r => { setCfg({ ...vazio, ...r, senha: '' }); setTemSenha(!!r.tem_senha) })
      .catch(e => setMsg({ ok: false, texto: e.message }))
  }, [])

  const set = <K extends keyof Cfg>(k: K, v: Cfg[K]) => setCfg(c => ({ ...c, [k]: v }))

  async function executar(chave: string, fn: () => Promise<string>) {
    setOcupado(chave)
    setMsg(null)
    try { setMsg({ ok: true, texto: await fn() }) } catch (e) { setMsg({ ok: false, texto: (e as Error).message }) }
    setOcupado('')
  }

  const salvar = (e: FormEvent) => {
    e.preventDefault()
    executar('salvar', async () => {
      await api('email-config', 'PUT', cfg)
      setTemSenha(true)
      set('senha', '')
      return 'Configurações salvas.'
    })
  }
  const testar = () =>
    executar('teste', async () => {
      const r = await api<{ para: string }>('email-config', 'POST')
      return `E-mail de teste enviado para ${r.para}.`
    })

  return (
    <section>
      <h2>Envio de e-mail</h2>
      <p className="empty">Dados do servidor SMTP usado para enviar as senhas. Gmail: smtp.gmail.com, porta 587 e uma senha de app.</p>
      <form className="f" onSubmit={salvar}>
        <label className="fld">Servidor SMTP
          <input value={cfg.host} onChange={e => set('host', e.target.value)} placeholder="smtp.exemplo.com" required />
        </label>
        <label className="fld">Porta
          <input type="number" value={cfg.porta} onChange={e => set('porta', Number(e.target.value))} required />
        </label>
        <label className="chip" style={{ justifySelf: 'start' }}>
          <input type="checkbox" checked={cfg.seguro} onChange={e => set('seguro', e.target.checked)} />
          SSL direto (porta 465). Deixe desmarcado para a 587.
        </label>
        <label className="fld">Usuário
          <input value={cfg.usuario} onChange={e => set('usuario', e.target.value)} autoComplete="off" required />
        </label>
        <label className="fld">Senha
          <SenhaInput value={cfg.senha} onChange={e => set('senha', e.target.value)} autoComplete="new-password"
            placeholder={temSenha ? 'Mantida (preencha só para trocar)' : ''} required={!temSenha} />
        </label>
        <label className="fld">Nome do remetente
          <input value={cfg.remetente_nome} onChange={e => set('remetente_nome', e.target.value)} />
        </label>
        <label className="fld">E-mail do remetente
          <input type="email" value={cfg.remetente_email} onChange={e => set('remetente_email', e.target.value)} required />
        </label>
        <label className="fld">Endereço do app (vai no e-mail)
          <input type="url" value={cfg.url_app} onChange={e => set('url_app', e.target.value)} />
        </label>
        <div className="add">
          <button className="p" type="submit" disabled={!!ocupado}><Icone nome="salvar" />{ocupado === 'salvar' ? 'Salvando...' : 'Salvar'}</button>
          <button className="g" type="button" onClick={testar} disabled={!!ocupado || !temSenha}>
            <Icone nome="email" />{ocupado === 'teste' ? 'Enviando...' : 'Enviar e-mail de teste'}
          </button>
        </div>
      </form>
    </section>
  )
}
