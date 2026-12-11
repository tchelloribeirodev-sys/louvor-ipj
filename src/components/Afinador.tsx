import { useCallback, useEffect, useRef, useState } from 'react'
import Icone from './Icone'

const NOTAS = ['C', 'C#', 'D', 'D#', 'E', 'F', 'F#', 'G', 'G#', 'A', 'A#', 'B']
const PRESETS: Record<string, { rotulo: string; cordas: { n: string; midi: number }[] }> = {
  cromatico: { rotulo: 'Cromático', cordas: [] },
  violao: { rotulo: 'Violão / Guitarra', cordas: [{ n: 'E2', midi: 40 }, { n: 'A2', midi: 45 }, { n: 'D3', midi: 50 }, { n: 'G3', midi: 55 }, { n: 'B3', midi: 59 }, { n: 'E4', midi: 64 }] },
  baixo: { rotulo: 'Baixo (5 cordas)', cordas: [{ n: 'B0', midi: 23 }, { n: 'E1', midi: 28 }, { n: 'A1', midi: 33 }, { n: 'D2', midi: 38 }, { n: 'G2', midi: 43 }] },
  ukulele: { rotulo: 'Ukulele', cordas: [{ n: 'G4', midi: 67 }, { n: 'C4', midi: 60 }, { n: 'E4', midi: 64 }, { n: 'A4', midi: 69 }] },
}

/** YIN: estima a frequência fundamental (Hz) de um bloco de áudio; null se não houver tom claro. */
function yin(buf: Float32Array, fs: number): number | null {
  const W = buf.length >> 1
  let rms = 0
  for (let i = 0; i < buf.length; i++) rms += buf[i] * buf[i]
  if (Math.sqrt(rms / buf.length) < 0.01) return null // silêncio
  const d = new Float32Array(W)
  for (let t = 1; t < W; t++) {
    let s = 0
    for (let j = 0; j < W; j++) { const x = buf[j] - buf[j + t]; s += x * x }
    d[t] = s
  }
  let soma = 0
  d[0] = 1
  for (let t = 1; t < W; t++) { soma += d[t]; d[t] = (d[t] * t) / (soma || 1) }
  const minT = Math.floor(fs / 1000), LIM = 0.12
  let t = minT
  while (t < W - 1) {
    if (d[t] < LIM) { while (t + 1 < W - 1 && d[t + 1] < d[t]) t++; break }
    t++
  }
  if (t >= W - 1 || d[t] >= LIM) return null
  const a = d[t - 1], b = d[t], c = d[t + 1]
  const ajuste = (a - c) / (2 * (a - 2 * b + c) || 1) // interpolação parabólica
  return fs / (t + ajuste)
}

export default function Afinador() {
  const [modo, setModo] = useState('violao')
  const [a4, setA4] = useState(440)
  const [ativo, setAtivo] = useState(false)
  const [erro, setErro] = useState('')
  const [leitura, setLeitura] = useState<{ hz: number; midi: number; cents: number } | null>(null)

  const ctxRef = useRef<AudioContext | null>(null)
  const streamRef = useRef<MediaStream | null>(null)
  const raf = useRef(0)
  const a4Ref = useRef(a4); a4Ref.current = a4
  const modoRef = useRef(modo); modoRef.current = modo
  const ultimo = useRef(0)

  const parar = useCallback(() => {
    cancelAnimationFrame(raf.current)
    streamRef.current?.getTracks().forEach(t => t.stop()); streamRef.current = null
    setAtivo(false); setLeitura(null)
  }, [])

  const iniciar = useCallback(async () => {
    setErro('')
    if (!navigator.mediaDevices?.getUserMedia) return setErro('Este navegador não permite usar o microfone (é preciso HTTPS).')
    try {
      const stream = await navigator.mediaDevices.getUserMedia({ audio: { echoCancellation: false, noiseSuppression: false, autoGainControl: false } })
      streamRef.current = stream
      const Ctx = window.AudioContext ?? (window as any).webkitAudioContext
      ctxRef.current = ctxRef.current ?? new Ctx()
      const ctx = ctxRef.current!
      await ctx.resume()
      const an = ctx.createAnalyser(); an.fftSize = 8192
      ctx.createMediaStreamSource(stream).connect(an)
      const buf = new Float32Array(an.fftSize)
      const baixoBuf = () => modoRef.current === 'baixo' ? buf : buf.subarray(buf.length - 4096) // baixo grave precisa de janela maior
      setAtivo(true)
      const volta = (ts: number) => {
        raf.current = requestAnimationFrame(volta)
        if (ts - ultimo.current < 70) return // ~14 leituras por segundo
        ultimo.current = ts
        an.getFloatTimeDomainData(buf)
        const hz = yin(baixoBuf(), ctx.sampleRate)
        if (!hz || hz < 25 || hz > 2000) return
        const midiExato = 69 + 12 * Math.log2(hz / a4Ref.current)
        let alvo = Math.round(midiExato)
        const cordas = PRESETS[modoRef.current].cordas
        if (cordas.length) alvo = cordas.reduce((m, c) => (Math.abs(c.midi - midiExato) < Math.abs(m - midiExato) ? c.midi : m), cordas[0].midi)
        setLeitura({ hz, midi: alvo, cents: Math.round((midiExato - alvo) * 100) })
      }
      raf.current = requestAnimationFrame(volta)
    } catch (e) {
      setErro((e as DOMException).name === 'NotAllowedError' ? 'Permissão do microfone negada. Libere nas configurações do navegador.' : 'Não foi possível acessar o microfone.')
    }
  }, [])

  useEffect(() => () => { parar(); ctxRef.current?.close().catch(() => {}) }, [parar])

  // nota de referência para afinar de ouvido
  const tocar = async (midi: number) => {
    const Ctx = window.AudioContext ?? (window as any).webkitAudioContext
    ctxRef.current = ctxRef.current ?? new Ctx()
    const ctx = ctxRef.current!
    await ctx.resume()
    const baixo = modo === 'baixo'
    // Baixo: a nota de referência toca uma oitava acima (mais audível no alto-falante); a leitura do microfone continua na altura real
    const hz = a4 * 2 ** ((midi + (baixo ? 12 : 0) - 69) / 12)
    const dur = baixo ? 5 : 4
    const fs = ctx.sampleRate
    const N = Math.max(2, Math.round(fs / hz))
    const out = ctx.createBuffer(1, Math.floor(fs * dur), fs)
    const d = out.getChannelData(0)
    // Karplus-Strong: corda dedilhada. Ruído filtrado circula num atraso com perda → timbre de corda que decai.
    const linha = new Float32Array(N)
    let lp = 0
    for (let i = 0; i < N; i++) { const r = Math.random() * 2 - 1; lp = baixo ? lp + 0.35 * (r - lp) : lp + 0.7 * (r - lp); linha[i] = lp }
    const perda = baixo ? 0.9985 : 0.997
    let k = 0
    for (let i = 0; i < d.length; i++) {
      const prox = linha[(k + 1) % N]
      d[i] = linha[k]
      linha[k] = perda * 0.5 * (linha[k] + prox)
      k = (k + 1) % N
    }
    let pico = 0
    for (let i = 0; i < d.length; i++) pico = Math.max(pico, Math.abs(d[i]))
    const ganho = pico ? 0.8 / pico : 1
    const fim = Math.floor(fs * 0.15)
    for (let i = 0; i < d.length; i++) d[i] *= ganho * (i > d.length - fim ? (d.length - i) / fim : 1)
    const src = ctx.createBufferSource(), g = ctx.createGain()
    src.buffer = out; g.gain.value = baixo ? 1 : 0.9
    src.connect(g).connect(ctx.destination); src.start()
  }

  const nomeNota = (m: number) => `${NOTAS[((m % 12) + 12) % 12]}${Math.floor(m / 12) - 1}`
  const afinado = leitura && Math.abs(leitura.cents) <= 5
  const cordas = PRESETS[modo].cordas
  const giro = leitura ? Math.max(-50, Math.min(50, leitura.cents)) * 0.9 : 0 // graus

  return (
    <section className="ferramenta">
      <div className="chips" role="group" aria-label="Instrumento" style={{ justifyContent: 'center' }}>
        {Object.entries(PRESETS).map(([id, p]) => (
          <button key={id} type="button" className={'chip' + (modo === id ? ' on' : '')} onClick={() => setModo(id)}>{p.rotulo}</button>
        ))}
      </div>

      <div className={'afin-mostrador' + (afinado ? ' ok' : '')} aria-live="polite">
        <div className="afin-nota">{leitura ? nomeNota(leitura.midi) : '—'}</div>
        <div className="afin-escala" aria-hidden="true">
          <span className="meio" />
          <span className="ponteiro" style={{ transform: `translateX(-50%) rotate(${giro}deg)`, opacity: leitura ? 1 : 0.25 }} />
        </div>
        <div className="afin-info">
          {leitura
            ? (afinado ? 'Afinado ✓' : leitura.cents < 0 ? `${Math.abs(leitura.cents)} cents abaixo — aperte a corda` : `${leitura.cents} cents acima — afrouxe a corda`)
            : ativo ? 'Toque uma corda…' : 'Toque em "Ligar microfone"'}
          {leitura && <small> · {leitura.hz.toFixed(1)} Hz</small>}
        </div>
      </div>

      <div className="add" style={{ justifyContent: 'center' }}>
        <button className={ativo ? 'g' : 'p'} onClick={ativo ? parar : iniciar}><Icone nome={ativo ? 'fechar' : 'play'} />{ativo ? 'Desligar microfone' : 'Ligar microfone'}</button>
      </div>
      {erro && <p className="erro" role="alert" style={{ textAlign: 'center' }}>{erro}</p>}

      {cordas.length > 0 && (
        <div>
          <span className="lbl" style={{ display: 'block', textAlign: 'center' }}>Toque para ouvir a nota de cada corda</span>
          <div className="chips" style={{ justifyContent: 'center' }}>
            {cordas.map(c => (
              <button key={c.n} type="button" className={'chip' + (leitura?.midi === c.midi ? ' on' : '')} onClick={() => tocar(c.midi)}>{c.n}</button>
            ))}
          </div>
        </div>
      )}

      <label className="fld" style={{ maxWidth: 260, margin: '0 auto' }}>
        Referência do Lá (A4): {a4} Hz
        <input type="range" min={430} max={450} value={a4} onChange={e => setA4(Number(e.target.value))} />
      </label>
      <p className="empty" style={{ textAlign: 'center' }}>Use em local calmo: com outros instrumentos tocando, a leitura erra.</p>
    </section>
  )
}
