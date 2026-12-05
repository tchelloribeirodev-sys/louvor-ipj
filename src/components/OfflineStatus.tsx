import { useState } from 'react'
import { lerOffline, sincronizarOffline } from '../lib/offline'
import { avisar } from './Avisos'
import Icone from './Icone'

export default function OfflineStatus({ userId }: { userId: string }) {
  const [pacote, setPacote] = useState(lerOffline)
  const [ocupado, setOcupado] = useState(false)
  async function atualizar() {
    setOcupado(true)
    try { setPacote(await sincronizarOffline(userId)); avisar('Cifras salvas para uso offline.') }
    catch (e) { avisar(navigator.onLine ? (e as Error).message : 'Sem internet agora. Conecte-se para atualizar.', false) }
    setOcupado(false)
  }
  const quando = pacote && new Date(pacote.salvoEm).toLocaleString('pt-BR', { day: '2-digit', month: '2-digit', hour: '2-digit', minute: '2-digit' })
  return (
    <div style={{ marginTop: '1.2rem' }}>
      <h3 style={{ margin: '0 0 .4rem' }}>Cifras offline</h3>
      <p className="empty" style={{ marginTop: 0 }}>
        O app guarda neste aparelho os próximos cultos e as cifras do repertório, para abrir mesmo sem sinal na igreja. Atualiza sozinho quando você abre o app com internet.
      </p>
      <p className="empty">
        {pacote ? `Salvo: ${pacote.cultos.length} culto(s), ${pacote.musicas.length} música(s) · atualizado em ${quando}` : 'Nada salvo ainda neste aparelho.'}
      </p>
      <div className="add"><button className="g" onClick={atualizar} disabled={ocupado}><Icone nome="enviar" />{ocupado ? 'Salvando...' : 'Atualizar agora'}</button></div>
    </div>
  )
}
