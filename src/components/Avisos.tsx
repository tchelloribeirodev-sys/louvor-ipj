import { useEffect, useState } from 'react'

type Aviso = { id: number; texto: string; ok: boolean }
const ouvintes = new Set<(a: Aviso) => void>()
let seq = 0

/** Mostra um aviso rápido (some sozinho). Pode ser chamado de qualquer lugar. */
export function avisar(texto: string, ok = true) {
  const a = { id: ++seq, texto, ok }
  ouvintes.forEach(f => f(a))
}

export default function Avisos() {
  const [lista, setLista] = useState<Aviso[]>([])
  useEffect(() => {
    const f = (a: Aviso) => {
      setLista(l => [...l, a])
      setTimeout(() => setLista(l => l.filter(x => x.id !== a.id)), a.ok ? 4000 : 7000)
    }
    ouvintes.add(f)
    return () => { ouvintes.delete(f) }
  }, [])
  return (
    <div className="avisos" role="status" aria-live="polite">
      {lista.map(a => (
        <div key={a.id} className={'aviso ' + (a.ok ? 'ok' : 'erro')}>
          <span aria-hidden="true">{a.ok ? '✓' : '!'}</span>
          <p>{a.texto}</p>
          <button onClick={() => setLista(l => l.filter(x => x.id !== a.id))} aria-label="Fechar aviso">×</button>
        </div>
      ))}
    </div>
  )
}
