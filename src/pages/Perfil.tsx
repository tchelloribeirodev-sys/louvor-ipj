import { useEffect, useState, type FormEvent } from 'react'
import Esqueleto from '../components/Esqueleto'
import { supabase } from '../lib/supabase'
import FotoMembro from '../components/FotoMembro'
import InstalarApp from '../components/InstalarApp'
import OfflineStatus from '../components/OfflineStatus'
import LembretesPush from '../components/LembretesPush'
import type { Membro } from '../types'

export default function Perfil({ userId, email, lider = false }: { userId: string; email?: string; lider?: boolean }) {
  const [m, setM] = useState<Membro | null>(null)
  const [pronto, setPronto] = useState(false)
  const [novaSenha, setNovaSenha] = useState('')
  const [confirmarSenha, setConfirmarSenha] = useState('')
  const [salvandoSenha, setSalvandoSenha] = useState(false)
  const [mensagemSenha, setMensagemSenha] = useState('')
  const [erroSenha, setErroSenha] = useState(false)

  useEffect(() => {
    supabase.from('membros').select('*').eq('user_id', userId).maybeSingle()
      .then(({ data }) => { setM(data as Membro | null); setPronto(true) })
  }, [userId])

  async function redefinirSenha(event: FormEvent<HTMLFormElement>) {
    event.preventDefault()
    setMensagemSenha('')
    setErroSenha(false)

    if (novaSenha.length < 8) {
      setMensagemSenha('A senha deve ter pelo menos 8 caracteres.')
      setErroSenha(true)
      return
    }
    if (novaSenha !== confirmarSenha) {
      setMensagemSenha('As senhas não coincidem.')
      setErroSenha(true)
      return
    }

    setSalvandoSenha(true)
    const { error } = await supabase.auth.updateUser({ password: novaSenha })
    setSalvandoSenha(false)
    if (error) {
      setMensagemSenha(`Não foi possível atualizar a senha: ${error.message}`)
      setErroSenha(true)
      return
    }
    setNovaSenha('')
    setConfirmarSenha('')
    setMensagemSenha('Senha atualizada com sucesso.')
  }

  return (
    <section>
      <h2>Meu perfil</h2>
      {!pronto ? <Esqueleto linhas={2} /> : !m ? (
        <p className="empty">Seu usuário ainda não está vinculado a um membro da equipe. Fale com o líder.</p>
      ) : (
        <>
          <p style={{ margin: '0 0 1rem' }}><b>{m.nome}</b><br /><small>{email ?? m.email}</small></p>
          <FotoMembro membro={m} tam={72} aoMudar={url => setM({ ...m, foto_url: url })} />
          <InstalarApp variante="perfil" />
          {lider && <OfflineStatus userId={userId} />}
          <LembretesPush membroId={m.id} />

          <div style={{ marginTop: '1.5rem', paddingTop: '1rem', borderTop: '1px solid var(--ln)', maxWidth: 440 }}>
            <h3 style={{ margin: '0 0 .35rem' }}>Segurança</h3>
            <p style={{ margin: '0 0 1rem', color: 'var(--mut)', fontSize: '.9rem' }}>Altere a senha usada para entrar no aplicativo.</p>
            <form onSubmit={redefinirSenha} style={{ display: 'grid', gap: '.7rem' }}>
              <label style={{ display: 'grid', gap: '.35rem' }}>
                <span>Nova senha</span>
                <input type="password" autoComplete="new-password" value={novaSenha} onChange={e => setNovaSenha(e.target.value)} minLength={8} required placeholder="Mínimo de 8 caracteres" />
              </label>
              <label style={{ display: 'grid', gap: '.35rem' }}>
                <span>Confirmar nova senha</span>
                <input type="password" autoComplete="new-password" value={confirmarSenha} onChange={e => setConfirmarSenha(e.target.value)} minLength={8} required placeholder="Digite a senha novamente" />
              </label>
              <div>
                <button className="p" type="submit" disabled={salvandoSenha || !novaSenha || !confirmarSenha}>
                  {salvandoSenha ? 'Salvando...' : 'Redefinir senha'}
                </button>
              </div>
              {mensagemSenha && <p role="status" aria-live="polite" style={{ margin: 0, color: erroSenha ? 'var(--wr)' : 'var(--ac)' }}>{mensagemSenha}</p>}
            </form>
          </div>
        </>
      )}
    </section>
  )
}
