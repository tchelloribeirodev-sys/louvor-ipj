import { useEffect, useState } from 'react'
import { ehIOS, instalarNativo, jaInstalado, observarInstalacao, podeInstalarNativo } from '../lib/instalar'
import Icone from './Icone'

const CHAVE = 'louvor-instalar-dispensado'

/** Convite para instalar o app. `banner` pode ser dispensado; `perfil` fica sempre visível (se ainda não instalado). */
export default function InstalarApp({ variante = 'banner' }: { variante?: 'banner' | 'perfil' }) {
  const [, forcar] = useState(0)
  const [dispensado, setDispensado] = useState(() => { try { return localStorage.getItem(CHAVE) === '1' } catch { return false } })
  const [passos, setPasso] = useState(false)
  useEffect(() => observarInstalacao(() => forcar(n => n + 1)), [])

  if (jaInstalado()) return null
  if (variante === 'banner' && dispensado) return null
  const ios = ehIOS(), nativo = podeInstalarNativo()
  if (!ios && !nativo) return variante === 'perfil'
    ? <p className="empty">Para instalar, abra o menu do navegador e escolha "Instalar aplicativo" ou "Adicionar à tela inicial".</p>
    : null

  const dispensar = () => { try { localStorage.setItem(CHAVE, '1') } catch { /* ok */ } setDispensado(true) }

  return (
    <div className="instalar-app" role="region" aria-label="Instalar aplicativo">
      <div className="instalar-topo">
        <div>
          <b>Instale o Louvor IPJ no seu celular</b>
          <small>Abre como um aplicativo, em tela cheia, direto da tela inicial.</small>
        </div>
        {variante === 'banner' && <button className="g" onClick={dispensar} aria-label="Dispensar"><Icone nome="fechar" /></button>}
      </div>

      {nativo && <div className="add"><button className="p" onClick={() => instalarNativo()}><Icone nome="mais" />Instalar aplicativo</button></div>}

      {ios && (
        <>
          <div className="add"><button className="p" onClick={() => setPasso(v => !v)}><Icone nome="mais" />{passos ? 'Ocultar passo a passo' : 'Como instalar no iPhone'}</button></div>
          {passos && (
            <ol className="instalar-passos">
              <li>Abra este endereço no <b>Safari</b> (no iOS 16.4 ou mais novo, outros navegadores também têm o menu de compartilhar).</li>
              <li>Toque no botão <b>Compartilhar</b> (o quadrado com a seta para cima, na barra de baixo ou no topo).</li>
              <li>Role as opções e toque em <b>Adicionar à Tela de Início</b>.</li>
              <li>Confirme em <b>Adicionar</b>. O ícone do Louvor IPJ aparece na tela inicial.</li>
              <li>Abra sempre por esse ícone. As notificações de lembrete só funcionam assim.</li>
            </ol>
          )}
        </>
      )}
    </div>
  )
}
