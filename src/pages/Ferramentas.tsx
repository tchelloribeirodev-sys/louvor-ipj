import { useState } from 'react'
import Metronomo from '../components/Metronomo'
import Afinador from '../components/Afinador'

type AbaFerramenta = 'metronomo' | 'afinador'

export default function Ferramentas() {
  const [aba, setAba] = useState<AbaFerramenta>('metronomo')
  return (
    <>
      <div className="chips" role="tablist" aria-label="Ferramentas" style={{ marginBottom: '1rem' }}>
        <button type="button" role="tab" aria-selected={aba === 'metronomo'} className={'chip' + (aba === 'metronomo' ? ' on' : '')} onClick={() => setAba('metronomo')}>Metrônomo</button>
        <button type="button" role="tab" aria-selected={aba === 'afinador'} className={'chip' + (aba === 'afinador' ? ' on' : '')} onClick={() => setAba('afinador')}>Afinador</button>
      </div>
      {aba === 'metronomo' ? <Metronomo /> : <Afinador />}
    </>
  )
}
