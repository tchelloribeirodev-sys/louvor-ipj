import { useEffect, useState, type FormEvent } from 'react'
import type { Session } from '@supabase/supabase-js'
import { supabase } from './lib/supabase'
import Escala from './pages/Escala'
import Equipe from './pages/Equipe'
import ConfigEmail from './pages/ConfigEmail'
import Repertorio from './pages/Repertorio'
import Cifras, { type CifraInicial } from './pages/Cifras'
import Historico from './pages/Historico'

const ABAS = ['Escala', 'Repertório', 'Cifras', 'Histórico']
const ABAS_LIDER = ['Equipe', 'Configurações']

function Login() {
  const [email, setEmail] = useState('')
  const [senha, setSenha] = useState('')
  const [erro, setErro] = useState('')

  async function entrar(e: FormEvent) {
    e.preventDefault()
    const { error } = await supabase.auth.signInWithPassword({ email, password: senha })
    if (error) setErro(error.message)
  }

  return (
    <div className="login">
      <section>
        <h1>Equipe de louvor</h1>
        <form className="f" onSubmit={entrar} style={{ marginTop: '.8rem' }}>
          <input type="email" placeholder="E-mail" value={email} onChange={e => setEmail(e.target.value)} required />
          <input type="password" placeholder="Senha" value={senha} onChange={e => setSenha(e.target.value)} required />
          {erro && <p className="erro" role="alert">{erro}</p>}
          <button className="p" type="submit">Entrar</button>
        </form>
      </section>
    </div>
  )
}

// Primeiro acesso: troca a senha temporária por uma senha própria
function TrocarSenha() {
  const [senha, setSenha] = useState('')
  const [conf, setConf] = useState('')
  const [erro, setErro] = useState('')

  async function salvar(e: FormEvent) {
    e.preventDefault()
    if (senha.length < 8) return setErro('Use pelo menos 8 caracteres.')
    if (senha !== conf) return setErro('As senhas não conferem.')
    const { error } = await supabase.auth.updateUser({ password: senha, data: { trocar_senha: false } })
    if (error) setErro(error.message)
  }

  return (
    <div className="login">
      <section>
        <h1>Crie sua senha</h1>
        <p className="empty">Este é seu primeiro acesso. Escolha uma nova senha para continuar.</p>
        <form className="f" onSubmit={salvar}>
          <input type="password" placeholder="Nova senha" value={senha} onChange={e => setSenha(e.target.value)} autoComplete="new-password" required />
          <input type="password" placeholder="Repita a nova senha" value={conf} onChange={e => setConf(e.target.value)} autoComplete="new-password" required />
          {erro && <p className="erro" role="alert">{erro}</p>}
          <button className="p" type="submit">Salvar e entrar</button>
          <button className="g" type="button" onClick={() => supabase.auth.signOut()}>Sair</button>
        </form>
      </section>
    </div>
  )
}

export default function App() {
  const [sessao, setSessao] = useState<Session | null>(null)
  const [pronto, setPronto] = useState(false)
  const [aba, setAba] = useState('Escala')
  const [lider, setLider] = useState(false)
  const [cifra, setCifra] = useState<(CifraInicial & { n: number }) | null>(null)

  useEffect(() => {
    supabase.auth.getSession().then(({ data }) => { setSessao(data.session); setPronto(true) })
    const { data } = supabase.auth.onAuthStateChange((_ev, s) => setSessao(s))
    return () => data.subscription.unsubscribe()
  }, [])

  const uid = sessao?.user.id
  useEffect(() => {
    if (!uid) { setLider(false); return }
    supabase.from('membros').select('lider').eq('user_id', uid).maybeSingle()
      .then(({ data }) => setLider(!!data?.lider))
  }, [uid])

  if (!pronto) return null
  if (!sessao) return <Login />
  if (sessao.user.user_metadata?.trocar_senha === true) return <TrocarSenha />

  const abas = lider ? [...ABAS, ...ABAS_LIDER] : ABAS

  return (
    <>
      <header>
        <div className="top"><h1>Equipe de louvor</h1></div>
        <nav>
          {abas.map(a => (
            <button key={a} className={a === aba ? 'on' : ''} onClick={() => { setCifra(null); setAba(a) }}>{a}</button>
          ))}
          <button onClick={() => supabase.auth.signOut()}>Sair</button>
        </nav>
      </header>
      <main>
        {aba === 'Escala' && <Escala />}
        {aba === 'Equipe' && lider && <Equipe />}
        {aba === 'Configurações' && lider && <ConfigEmail />}
        {aba === 'Repertório' && (
          <Repertorio lider={lider} onAbrirCifra={(id, tom) => { setCifra({ id, tom, n: Date.now() }); setAba('Cifras') }} />
        )}
        {aba === 'Cifras' && <Cifras key={cifra?.n ?? 0} lider={lider} inicial={cifra} />}
        {aba === 'Histórico' && <Historico />}
      </main>
    </>
  )
}
