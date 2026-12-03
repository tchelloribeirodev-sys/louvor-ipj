import { useEffect, useState, type FormEvent } from 'react'
import type { Session } from '@supabase/supabase-js'
import { supabase } from './lib/supabase'
import Escala from './pages/Escala'
import Equipe from './pages/Equipe'
import ConfigEmail from './pages/ConfigEmail'
import Repertorio from './pages/Repertorio'
import Cifras, { type CifraInicial } from './pages/Cifras'
import Historico from './pages/Historico'
import Perfil from './pages/Perfil'
import Inicio from './pages/Inicio'
import Logo from './components/Logo'
import Confirmar from './components/Confirmar'
import SenhaInput from './components/SenhaInput'
import Icone from './components/Icone'
import Avisos from './components/Avisos'

const ABAS = ['Início', 'Escala', 'Repertório', 'Cifras', 'Histórico', 'Perfil']
const SUBTITULOS: Record<string, string> = {
  'Escala': 'Quem toca em cada culto e ensaio',
  'Repertório': 'As músicas e os tons de cada culto',
  'Cifras': 'Letras e cifras, com troca de tom',
  'Histórico': 'Participação de músicas e pessoas',
  'Perfil': 'Seus dados e a sua foto',
  'Equipe': 'Membros e acessos',
  'Configurações': 'Envio de e-mail',
}
const BARRA = ['Início', 'Escala', 'Repertório', 'Cifras', 'Perfil']
const ABAS_LIDER = ['Equipe', 'Configurações']

function traduzirErroLogin(error: { message: string; code?: string; status?: number }) {
  const m = error.message.toLowerCase()
  if (error.code === 'invalid_credentials' || m.includes('invalid login credentials')) return 'Usuário e/ou senha inválidos.'
  if (m.includes('email not confirmed')) return 'E-mail ainda não confirmado.'
  if (m.includes('rate limit') || error.status === 429) return 'Muitas tentativas. Aguarde um instante e tente de novo.'
  if (m.includes('fetch') || m.includes('network')) return 'Sem conexão. Verifique sua internet.'
  return 'Não foi possível entrar. Tente novamente.'
}

function Login() {
  const [email, setEmail] = useState('')
  const [senha, setSenha] = useState('')
  const [erro, setErro] = useState('')

  async function entrar(e: FormEvent) {
    e.preventDefault()
    const { error } = await supabase.auth.signInWithPassword({ email, password: senha })
    if (error) setErro(traduzirErroLogin(error))
  }

  return (
    <div className="login">
      <section className="login-card">
        <div className="login-marca">
          <Logo tam={72} />
          <h1>Equipe de louvor</h1>
          <p>Entre para ver escalas, repertórios e cifras.</p>
        </div>
        <form className="f" onSubmit={entrar}>
          <input type="email" placeholder="E-mail" value={email} onChange={e => setEmail(e.target.value)} autoComplete="username" required />
          <SenhaInput placeholder="Senha" value={senha} onChange={e => setSenha(e.target.value)} autoComplete="current-password" required />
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
      <section className="login-card">
        <div className="login-marca">
          <Logo tam={72} />
          <h1>Crie sua senha</h1>
        </div>
        <p className="empty">Este é seu primeiro acesso. Escolha uma nova senha para continuar.</p>
        <form className="f" onSubmit={salvar}>
          <SenhaInput placeholder="Nova senha" value={senha} onChange={e => setSenha(e.target.value)} autoComplete="new-password" required />
          <SenhaInput placeholder="Repita a nova senha" value={conf} onChange={e => setConf(e.target.value)} autoComplete="new-password" required />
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
  const [aba, setAba] = useState('Início')
  const [lider, setLider] = useState(false)
  const [cifra, setCifra] = useState<(CifraInicial & { n: number }) | null>(null)
  const [menu, setMenu] = useState(false) // gaveta lateral (só no celular), sempre inicia fechada

  useEffect(() => {
    if (!menu) return
    const fechar = (e: KeyboardEvent) => { if (e.key === 'Escape') setMenu(false) }
    document.addEventListener('keydown', fechar)
    document.body.style.overflow = 'hidden'
    return () => { document.removeEventListener('keydown', fechar); document.body.style.overflow = '' }
  }, [menu])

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
  const irPara = (a: string) => { setCifra(null); setAba(a); setMenu(false) }

  return (
    <>
      <header className="topo">
        <div className="topo-in">
          <button className="hamb" onClick={() => setMenu(true)} aria-label="Abrir menu" aria-expanded={menu}>
            <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" aria-hidden="true">
              <path d="M4 6h16M4 12h16M4 18h16" />
            </svg>
          </button>
          <h1 className="marca"><Logo tam={34} /><span>Equipe de louvor</span></h1>
          <nav className="menu-web" aria-label="Principal">
            {abas.map(a => (
              <button key={a} className={a === aba ? 'on' : ''} onClick={() => irPara(a)}><Icone nome={a} />{a}</button>
            ))}
          </nav>
          <button className="g sair" onClick={() => supabase.auth.signOut()}><Icone nome="Sair" />Sair</button>
        </div>
      </header>

      <div className={'gaveta-fundo' + (menu ? ' aberta' : '')} onClick={() => setMenu(false)} aria-hidden="true" />
      <aside className={'gaveta' + (menu ? ' aberta' : '')} aria-label="Menu" aria-hidden={!menu} inert={!menu}>
        <div className="gaveta-topo">
          <strong className="gaveta-marca"><Logo tam={30} />Equipe de louvor</strong>
          <button className="fechar" onClick={() => setMenu(false)} aria-label="Fechar menu">
            <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" aria-hidden="true">
              <path d="M6 6l12 12M18 6L6 18" />
            </svg>
          </button>
        </div>
        {abas.map(a => (
          <button key={a} className={'item' + (a === aba ? ' on' : '')} onClick={() => irPara(a)}><Icone nome={a} tam={20} />{a}</button>
        ))}
        <button className="item sair-m" onClick={() => supabase.auth.signOut()}><Icone nome="Sair" tam={20} />Sair</button>
      </aside>
      <nav className="barra-baixo" aria-label="Atalhos">
        {BARRA.map(a => (
          <button key={a} className={a === aba ? 'on' : ''} onClick={() => irPara(a)}><Icone nome={a} tam={22} /><span>{a}</span></button>
        ))}
      </nav>
      <Avisos />
      <Confirmar />
      <main>
        {aba !== 'Início' && <><h2 className="pagina-titulo">{aba}</h2><p className="pagina-sub">{SUBTITULOS[aba]}</p></>}
        {aba === 'Início' && <Inicio userId={sessao.user.id} onIr={irPara} />}
        {aba === 'Escala' && <Escala lider={lider} />}
        {aba === 'Perfil' && <Perfil userId={sessao.user.id} email={sessao.user.email} />}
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
