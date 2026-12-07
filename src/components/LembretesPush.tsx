import { useEffect, useState } from 'react'
import { api } from '../lib/api'
import { ativarPush, desativarPush, estadoPush, type EstadoPush } from '../lib/push'
import { avisar } from './Avisos'
import Icone from './Icone'

const TEXTO: Partial<Record<EstadoPush, string>> = {
  'sem-chave': 'Os lembretes ainda não foram configurados no servidor (chaves VAPID).',
  'ios-instalar': 'No iPhone, instale o app primeiro: Compartilhar → "Adicionar à Tela de Início", e abra por lá.',
  'sem-suporte': 'Este navegador não suporta notificações.',
  negado: 'As notificações estão bloqueadas. Libere nas configurações do navegador ou do aparelho e volte aqui.',
}

export default function LembretesPush({ membroId }: { membroId: string }) {
  const [estado, setEstado] = useState<EstadoPush | null>(null)
  const [ocupado, setOcupado] = useState(false)
  useEffect(() => { estadoPush().then(setEstado).catch(() => setEstado('sem-suporte')) }, [])

  async function alternar() {
    setOcupado(true)
    try {
      if (estado === 'ativo') { await desativarPush(); avisar('Lembretes desativados neste aparelho.') }
      else { await ativarPush(membroId); avisar('Lembretes ativados neste aparelho.') }
      setEstado(await estadoPush())
    } catch (e) { avisar((e as Error).message, false) }
    setOcupado(false)
  }

  async function testar() {
    setOcupado(true)
    try { const r = await api<{ enviados: number; inscritos: number; erro?: string }>('lembretes', 'POST', { teste: true })
      avisar(r.enviados ? 'Teste enviado.' : !r.inscritos ? 'Nenhum aparelho seu está inscrito. Desative e ative os lembretes de novo.' : `O servidor não conseguiu enviar${r.erro ? ` (${r.erro})` : ''}. Confira se as chaves VAPID da Vercel são o par da chave pública usada no app.`, !!r.enviados) }
    catch (e) { avisar((e as Error).message, false) }
    setOcupado(false)
  }

  if (!estado) return null
  return (
    <div style={{ marginTop: '1.2rem' }}>
      <h3 style={{ margin: '0 0 .4rem' }}>Lembretes de escala</h3>
      <p className="empty" style={{ marginTop: 0 }}>Receba uma notificação 2 dias antes do culto em que você estiver escalado, com sua função e o repertório.</p>
      {TEXTO[estado] ? <p className="empty">{TEXTO[estado]}</p> : (
        <div className="add">
          <button className={estado === 'ativo' ? 'g' : 'p'} onClick={alternar} disabled={ocupado}>
            <Icone nome={estado === 'ativo' ? 'fechar' : 'mais'} />{estado === 'ativo' ? 'Desativar neste aparelho' : 'Ativar lembretes neste aparelho'}
          </button>
          {estado === 'ativo' && <button className="g" onClick={testar} disabled={ocupado}><Icone nome="enviar" />Enviar teste</button>}
        </div>
      )}
    </div>
  )
}
