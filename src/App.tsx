import { useEffect, useState, type FormEvent } from 'react'
import type { Session } from '@supabase/supabase-js'
import { supabase } from './lib/supabase'
import Escala from './pages/Escala'
import Equipe from './pages/Equipe'
//import ConfigEmail from './pages/ConfigEmail'
import Configuracoes from './pages/Configuracoes'
import Repertorio from './pages/Repertorio'
import Cifras, { type CifraInicial } from './pages/Cifras'
import Historico from './pages/Historico'
import Perfil from './pages/Perfil'
import Inicio from './pages/Inicio'
import { useOcupado } from './components/Botao'
import Logo from './components/Logo'
import Avatar from './components/Avatar'
import Confirmar from './components/Confirmar'
import SenhaInput from './components/SenhaInput'
import Icone from './components/Icone'
import Avisos from './components/Avisos'
import { lerOffline, sincronizarOffline } from './lib/offline'
import Ferramentas from './pages/Ferramentas'
import InstalarApp from './components/InstalarApp'
import GerarEscala from './pages/GerarEscala'
import Indisponibilidades from './pages/Indisponibilidade'

const ABAS = ['Início', 'Escala', 'Repertório', 'Cifras', 'Ferramentas', 'Histórico', 'Perfil', 'Indisponibilidade']
const SUBTITULOS: Record<string, string> = {
  'Escala': 'Quem toca em cada culto e ensaio',
  'Repertório': 'As músicas e os tons de cada culto',
  'Cifras': 'Letras e cifras, com troca de tom',
  'Ferramentas': 'Metrônomo e afinador',
  'Histórico': 'Participação de músicas e pessoas',
  'Perfil': 'Seus dados e a sua foto',
  'Equipe': 'Membros e acessos',
  'Configurações': 'Envio de e-mail e inteligência artificial',
  'Gerar Escala': 'Montagem equilibrada de escala com regras e IA',
  'Indisponibilidade': 'Suas datas sem disponibilidade para escalas'
  //'Configurações': 'Envio de e-mail',
}
const ABAS_LIDER = ['Gerar Escala', 'Equipe', 'Configurações']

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

  const [entrando, rodar] = useOcupado()
  async function entrar(e: FormEvent) {
    e.preventDefault()
    setErro('')
    await rodar(async () => {
      const { error } = await supabase.auth.signInWithPassword({ email, password: senha })
      if (error) setErro(traduzirErroLogin(error))
    })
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
          <button className="p" type="submit" disabled={entrando}>{entrando ? 'Entrando...' : 'Entrar'}</button>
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
  const [salvando, rodar] = useOcupado()

  async function salvar(e: FormEvent) {
    e.preventDefault()
    if (senha.length < 8) return setErro('Use pelo menos 8 caracteres.')
    if (senha !== conf) return setErro('As senhas não conferem.')
    setErro('')
    await rodar(async () => {
      const { error } = await supabase.auth.updateUser({ password: senha, data: { trocar_senha: false } })
      if (error) setErro(error.message)
    })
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
          <button className="p" type="submit" disabled={salvando}>{salvando ? 'Salvando...' : 'Salvar e entrar'}</button>
          <button className="g" type="button" disabled={salvando} onClick={() => supabase.auth.signOut()}>Sair</button>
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
  const [som, setSom] = useState(false)
  const [eu, setEu] = useState<{ id: string; nome: string; foto_url: string | null } | null>(null)
  const [cifra, setCifra] = useState<(CifraInicial & { n: number }) | null>(null)
  const [semRede, setSemRede] = useState(false) // aberto sem internet e sem sessão: só cifras salvas
  const [menu, setMenu] = useState(false) // gaveta lateral (só no celular), sempre inicia fechada

  useEffect(() => {
    if (!menu) return
    const fechar = (e: KeyboardEvent) => { if (e.key === 'Escape') setMenu(false) }
    document.addEventListener('keydown', fechar)
    document.body.style.overflow = 'hidden'
    return () => { document.removeEventListener('keydown', fechar); document.body.style.overflow = '' }
  }, [menu])

  useEffect(() => {
    supabase.auth.getSession().then(({ data }) => { setSessao(data.session); setSemRede(!data.session && !navigator.onLine && !!lerOffline()); setPronto(true) })
      .catch(() => { setSemRede(!navigator.onLine && !!lerOffline()); setPronto(true) })
    const { data } = supabase.auth.onAuthStateChange((_ev, s) => setSessao(s))
    return () => data.subscription.unsubscribe()
  }, [])

  const uid = sessao?.user.id
  useEffect(() => {
    if (!uid) { setLider(false); setSom(false); setEu(null); return }
    supabase.from('membros').select('id, nome, lider, som, foto_url').eq('user_id', uid).maybeSingle()
      .then(({ data }) => { setLider(!!data?.lider); setSom(!!data?.som); setEu(data ? { id: data.id, nome: data.nome, foto_url: data.foto_url ?? null } : null) })
  }, [uid])

  // mantém a cópia offline em dia: ao entrar e sempre que a internet volta
  useEffect(() => {
    if (!uid) return
    const sync = () => { if (navigator.onLine) sincronizarOffline(uid).catch(() => {}) }
    sync()
    window.addEventListener('online', sync)
    return () => window.removeEventListener('online', sync)
  }, [uid])

  if (!pronto) return null
  if (!sessao && semRede) {
    return (
      <>
        <Avisos />
        <Confirmar />
        <div className="principal"><main>
          <h2 className="pagina-titulo">Louvor IPJ · offline</h2>
          <p className="pagina-sub">Sem conexão. Você pode abrir as cifras dos próximos cultos salvas neste aparelho.</p>
          <Cifras lider={false} inicial={null} />
          <div className="add"><button className="g" onClick={() => location.reload()}>Tentar conectar de novo</button></div>
        </main></div>
      </>
    )
  }
  if (!sessao) return <Login />
  if (sessao.user.user_metadata?.trocar_senha === true) return <TrocarSenha />

  // Histórico mostra totais da equipe toda: só líder e som (os demais não enxergam os cultos dos outros)
  const abasBase = lider || som ? ABAS : ABAS.filter(a => a !== 'Histórico')
  const abas = lider ? [...abasBase, ...ABAS_LIDER] : abasBase
  const irPara = (a: string) => { setCifra(null); setAba(a); setMenu(false) }

  return (
    <>
      <header className="topo-m">
        <button className="hamb" onClick={() => setMenu(true)} aria-label="Abrir menu" aria-expanded={menu}>
          <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" aria-hidden="true">
            <path d="M4 6h16M4 12h16M4 18h16" />
          </svg>
        </button>
        <h1><Logo tam={32} />Louvor IPJ</h1>
      </header>

      <div className={'lateral-fundo' + (menu ? ' aberta' : '')} onClick={() => setMenu(false)} aria-hidden="true" />
      <aside className={'lateral' + (menu ? ' aberta' : '')} aria-label="Menu">
        <div className="lateral-marca">
          <Logo tam={44} />
          <div><b>Louvor IPJ</b><small>Igreja Presbiteriana do Jabaquara</small></div>
          <button className="fechar" onClick={() => setMenu(false)} aria-label="Fechar menu">
            <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" aria-hidden="true">
              <path d="M6 6l12 12M18 6L6 18" />
            </svg>
          </button>
        </div>
        <nav aria-label="Principal">
          {abas.map(a => (
            <button key={a} className={'item' + (a === aba ? ' on' : '')} onClick={() => irPara(a)}><Icone nome={a} tam={20} />{a}</button>
          ))}
        </nav>
        <div className="lateral-pe">
          {eu && <Avatar nome={eu.nome} foto={eu.foto_url} tam={36} />}
          <div className="quem"><b>{eu?.nome ?? sessao.user.email}</b><small>{lider ? 'Líder' : som ? 'Som' : 'Equipe'}</small></div>
          <button className="sair-btn" onClick={() => supabase.auth.signOut()} aria-label="Sair" title="Sair"><Icone nome="Sair" tam={18} /></button>
        </div>
      </aside>
      <Avisos />
      <Confirmar />
      <div className="principal">
      <main>
        {aba === 'Início' && <InstalarApp />}
        {aba !== 'Início' && <><h2 className="pagina-titulo">{aba}</h2><p className="pagina-sub">{SUBTITULOS[aba]}</p></>}
        {aba === 'Início' && <Inicio userId={sessao.user.id} lider={lider || som} onIr={irPara} />}
        {aba === 'Escala' && <Escala lider={lider} verTudo={lider || som} membroId={eu?.id ?? null} onAbrirCifra={(id, tom, sequencia, rotulo) => { setCifra({ id, tom, sequencia, rotulo, n: Date.now() }); setAba('Cifras') }} />}
        {aba === 'Ferramentas' && <Ferramentas />}
        {aba === 'Perfil' && <Perfil userId={sessao.user.id} email={sessao.user.email} lider={lider} />}
        {aba === 'Equipe' && lider && <Equipe />}
        {/*{aba === 'Configurações' && lider && <ConfigEmail />}*/}
        {aba === 'Configurações' && lider && <Configuracoes/>}
        {aba === 'Repertório' && (
          <Repertorio lider={lider} verTudo={lider || som} membroId={eu?.id ?? null} onAbrirCifra={(id, tom, sequencia, rotulo) => { setCifra({ id, tom, sequencia, rotulo, n: Date.now() }); setAba('Cifras') }} />
        )}
        {aba === 'Cifras' && <Cifras key={cifra?.n ?? 0} lider={lider} inicial={cifra} />}
        {aba === 'Histórico' && (lider || som) && <Historico />}
        {aba === 'Indisponibilidade' && <Indisponibilidades lider={lider} membroId={eu?.id ?? null} />}
        {aba === 'Gerar Escala' && lider && <GerarEscala onIrParaEscala={() => irPara('Escala')} />}
      </main>
      </div>
    </>
  )
}
