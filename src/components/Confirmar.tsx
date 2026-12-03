import { useEffect, useState } from 'react'

type Pedido = { texto: string; titulo: string; rotulo: string; ok: (v: boolean) => void }
let abrir: ((p: Pedido) => void) | null = null

/** Janela de confirmação própria (no lugar do confirm() do navegador). Uso: if (!(await confirmar('...'))) return */
export function confirmar(texto: string, titulo = 'Confirmar', rotulo = 'Excluir'): Promise<boolean> {
  return new Promise(ok => {
    if (!abrir) return ok(window.confirm(texto))
    abrir({ texto, titulo, rotulo, ok })
  })
}

export default function Confirmar() {
  const [p, setP] = useState<Pedido | null>(null)
  useEffect(() => { abrir = setP; return () => { abrir = null } }, [])
  useEffect(() => {
    if (!p) return
    const f = (e: KeyboardEvent) => { if (e.key === 'Escape') fechar(false) }
    document.addEventListener('keydown', f)
    return () => document.removeEventListener('keydown', f)
  })
  const fechar = (v: boolean) => { p?.ok(v); setP(null) }
  if (!p) return null
  return (
    <div className="modal-fundo" onClick={() => fechar(false)}>
      <div className="modal" role="alertdialog" aria-modal="true" aria-labelledby="modal-t" onClick={e => e.stopPropagation()}>
        <h2 id="modal-t">{p.titulo}</h2>
        <p>{p.texto}</p>
        <div className="add" style={{ justifyContent: 'flex-end' }}>
          <button className="g" autoFocus onClick={() => fechar(false)}>Cancelar</button>
          <button className="p perigo" onClick={() => fechar(true)}>{p.rotulo}</button>
        </div>
      </div>
    </div>
  )
}
