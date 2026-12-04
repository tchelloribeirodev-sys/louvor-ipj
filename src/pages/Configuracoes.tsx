import { useState } from 'react'
import ConfigEmail from './ConfigEmail'
import ConfigIA from './ConfigIA'

type AbaConfig = 'email' | 'ia'

export default function Configuracoes() {
  const [aba, setAba] = useState<AbaConfig>('email')

  return (
    <>
      <div className="chips" role="tablist" aria-label="Seções de configuração" style={{ marginBottom: '1rem' }}>
        <button
          type="button"
          role="tab"
          aria-selected={aba === 'email'}
          className={'chip' + (aba === 'email' ? ' on' : '')}
          onClick={() => setAba('email')}
        >
          E-mail
        </button>
        <button
          type="button"
          role="tab"
          aria-selected={aba === 'ia'}
          className={'chip' + (aba === 'ia' ? ' on' : '')}
          onClick={() => setAba('ia')}
        >
          IA
        </button>
      </div>

      {aba === 'email' ? <ConfigEmail /> : <ConfigIA />}
    </>
  )
}