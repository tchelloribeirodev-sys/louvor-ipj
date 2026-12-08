import { useCallback, useRef, useState, type ButtonHTMLAttributes, type MouseEvent, type ReactNode } from 'react'

/** Executa uma ação assíncrona uma vez por vez: `ocupado` fica true até terminar (use para desabilitar o botão e trocar o rótulo). */
export function useOcupado() {
  const [ocupado, setOcupado] = useState(false)
  const trava = useRef(false)
  const rodar = useCallback(async <T,>(fn: () => Promise<T> | T): Promise<T | undefined> => {
    if (trava.current) return undefined
    trava.current = true; setOcupado(true)
    try { return await fn() } finally { trava.current = false; setOcupado(false) }
  }, [])
  return [ocupado, rodar] as const
}

type Props = Omit<ButtonHTMLAttributes<HTMLButtonElement>, 'onClick'> & {
  onClick?: (e: MouseEvent<HTMLButtonElement>) => unknown
  /** Rótulo enquanto a ação roda (ex.: "Salvando..."). */
  ocupado?: string
  /** Para quando o estado "ocupado" é controlado por fora (ex.: envio de formulário). */
  carregando?: boolean
  children?: ReactNode
}

/** Botão que, ao clicar, desabilita e mostra `ocupado` até a ação (async) terminar. */
export default function Botao({ onClick, ocupado, carregando, disabled, children, ...resto }: Props) {
  const [pend, rodar] = useOcupado()
  const em = pend || !!carregando
  return (
    <button {...resto} disabled={disabled || em} aria-busy={em || undefined}
      onClick={onClick ? e => { void rodar(() => onClick(e)) } : undefined}>
      {em && ocupado ? ocupado : children}
    </button>
  )
}
