import { useCallback, useEffect, useRef, useState } from 'react'
import Icone from './Icone'

const COMPASSOS = [
  { id: '2/4', tempos: 2, subdiv: 1 }, { id: '3/4', tempos: 3, subdiv: 1 },
  { id: '4/4', tempos: 4, subdiv: 1 }, { id: '6/8', tempos: 6, subdiv: 1 },
]

export default function Metronomo() {
  const [bpm, setBpm] = useState(() => { try { return Number(localStorage.getItem('louvor-bpm')) || 80 } catch { return 80 } })
  const [comp, setComp] = useState('4/4')
  const [tocando, setTocando] = useState(false)
  const [tempoAtual, setTempoAtual] = useState(-1)

  const ctxRef = useRef<AudioContext | null>(null)
  const bpmRef = useRef(bpm); bpmRef.current = bpm
  const temposRef = useRef(4); temposRef.current = COMPASSOS.find(c => c.id === comp)!.tempos
  const proxima = useRef(0), indice = useRef(0), timer = useRef<number>(0), agenda = useRef<number[]>([])
  const wake = useRef<{ release: () => Promise<void> } | null>(null)
  const toques = useRef<number[]>([])

  const clique = (quando: number, forte: boolean) => {
    const ctx = ctxRef.current!
    const o = ctx.createOscillator(), g = ctx.createGain()
    o.frequency.value = forte ? 1500 : 1000
    g.gain.setValueAtTime(0.0001, quando)
    g.gain.exponentialRampToValueAtTime(forte ? 0.9 : 0.55, quando + 0.002)
    g.gain.exponentialRampToValueAtTime(0.0001, quando + 0.06)
    o.connect(g).connect(ctx.destination)
    o.start(quando); o.stop(quando + 0.08)
  }

  // agendamento com antecedência: o relógio de áudio é preciso; o setInterval só "reabastece"
  const agendar = useCallback(() => {
    const ctx = ctxRef.current!
    while (proxima.current < ctx.currentTime + 0.12) {
      const i = indice.current % temposRef.current
      clique(proxima.current, i === 0)
      const delay = Math.max(0, (proxima.current - ctx.currentTime) * 1000)
      agenda.current.push(window.setTimeout(() => setTempoAtual(i), delay))
      proxima.current += 60 / bpmRef.current
      indice.current++
    }
  }, [])

  const parar = useCallback(() => {
    window.clearInterval(timer.current)
    agenda.current.forEach(clearTimeout); agenda.current = []
    setTocando(false); setTempoAtual(-1)
    wake.current?.release().catch(() => {}); wake.current = null
  }, [])

  const iniciar = useCallback(async () => {
    const Ctx = window.AudioContext ?? (window as any).webkitAudioContext
    ctxRef.current = ctxRef.current ?? new Ctx()
    await ctxRef.current!.resume()
    indice.current = 0
    proxima.current = ctxRef.current!.currentTime + 0.08
    timer.current = window.setInterval(agendar, 25)
    setTocando(true)
    try { wake.current = await (navigator as any).wakeLock?.request('screen') } catch { /* sem wake lock: segue */ }
  }, [agendar])

  useEffect(() => () => { parar(); ctxRef.current?.close().catch(() => {}) }, [parar])
  useEffect(() => { try { localStorage.setItem('louvor-bpm', String(bpm)) } catch { /* ok */ } }, [bpm])

  const ajustar = (n: number) => setBpm(b => Math.min(220, Math.max(40, b + n)))
  const marcar = () => {
    const agora = performance.now()
    toques.current = [...toques.current.filter(t => agora - t < 2500), agora]
    if (toques.current.length >= 2) {
      const d = toques.current.slice(1).map((t, i) => t - toques.current[i])
      setBpm(Math.min(220, Math.max(40, Math.round(60000 / (d.reduce((a, b) => a + b, 0) / d.length)))))
    }
  }
  const tempos = COMPASSOS.find(c => c.id === comp)!.tempos
  const nome = bpm < 60 ? 'Largo' : bpm < 76 ? 'Adagio' : bpm < 108 ? 'Andante' : bpm < 120 ? 'Moderato' : bpm < 168 ? 'Allegro' : 'Presto'

  return (
    <section className="ferramenta">
      <div className="metro-bpm" aria-live="polite">
        <strong>{bpm}</strong><span>BPM · {nome}</span>
      </div>
      <div className="metro-pulso" aria-hidden="true">
        {Array.from({ length: tempos }, (_, i) => <i key={i} className={(tempoAtual === i ? 'on ' : '') + (i === 0 ? 'forte' : '')} />)}
      </div>
      <input type="range" min={40} max={220} value={bpm} onChange={e => setBpm(Number(e.target.value))} aria-label="Andamento em BPM" style={{ width: '100%' }} />
      <div className="add" style={{ justifyContent: 'center' }}>
        <button className="g" onClick={() => ajustar(-5)}>−5</button>
        <button className="g" onClick={() => ajustar(-1)}>−1</button>
        <button className="g" onClick={() => ajustar(1)}>+1</button>
        <button className="g" onClick={() => ajustar(5)}>+5</button>
      </div>
      <div className="chips" role="group" aria-label="Compasso" style={{ justifyContent: 'center' }}>
        {COMPASSOS.map(c => (
          <button key={c.id} type="button" className={'chip' + (comp === c.id ? ' on' : '')} onClick={() => setComp(c.id)}>{c.id}</button>
        ))}
      </div>
      <div className="add" style={{ justifyContent: 'center' }}>
        <button className="p metro-play" onClick={tocando ? parar : iniciar}>
          <Icone nome={tocando ? 'fechar' : 'play'} />{tocando ? 'Parar' : 'Iniciar'}
        </button>
        <button className="g" onClick={marcar}>Marcar andamento (toque no ritmo)</button>
      </div>
      <p className="empty" style={{ textAlign: 'center' }}>No iPhone, se não houver som, confira a chave de silêncio do aparelho.</p>
    </section>
  )
}
