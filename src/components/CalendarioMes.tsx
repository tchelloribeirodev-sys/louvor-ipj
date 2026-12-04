import { useState } from 'react'
import { hoje } from '../lib/datas'
import Icone from './Icone'

const NOMES_MES = ['Janeiro', 'Fevereiro', 'Março', 'Abril', 'Maio', 'Junho', 'Julho', 'Agosto', 'Setembro', 'Outubro', 'Novembro', 'Dezembro']

/** Estado do filtro: mês exibido (AAAA-MM) e dia opcional (AAAA-MM-DD). */
export function useFiltroMes(inicial?: string) {
  const [mes, setMesBruto] = useState(inicial ?? hoje().slice(0, 7))
  const [dia, setDia] = useState<string | null>(null)
  const setMes = (m: string) => { setMesBruto(m); setDia(null) }
  return { mes, setMes, dia, setDia }
}

/** Cultos do mês (ou só do dia, se um dia estiver selecionado), em ordem de data. */
export const filtrarMes = <T extends { data: string }>(lista: T[], mes: string, dia: string | null) =>
  lista.filter(c => (dia ? c.data === dia : c.data.startsWith(mes))).sort((a, b) => a.data.localeCompare(b.data))

function somarMes(mes: string, n: number) {
  const [a, m] = mes.split('-').map(Number)
  const d = new Date(a, m - 1 + n, 1)
  return `${d.getFullYear()}-${String(d.getMonth() + 1).padStart(2, '0')}`
}

export default function CalendarioMes({ datas, mes, onMes, dia, onDia }: {
  datas: string[]            // datas (AAAA-MM-DD) que têm culto
  mes: string
  onMes: (m: string) => void
  dia: string | null
  onDia: (d: string | null) => void
}) {
  const [ano, m] = mes.split('-').map(Number)
  const primeiro = new Date(ano, m - 1, 1).getDay() // 0 = domingo
  const total = new Date(ano, m, 0).getDate()
  const comCulto = new Set(datas)
  const h = hoje()
  const celulas: (string | null)[] = [
    ...Array(primeiro).fill(null),
    ...Array.from({ length: total }, (_, i) => `${mes}-${String(i + 1).padStart(2, '0')}`),
  ]
  const noMes = datas.filter(d => d.startsWith(mes)).length

  return (
    <div className="cal" aria-label="Calendário">
      <div className="cal-topo">
        <button className="g" onClick={() => onMes(somarMes(mes, -1))} aria-label="Mês anterior"><Icone nome="voltar" /></button>
        <div className="cal-titulo">
          <b>{NOMES_MES[m - 1]} {ano}</b>
          <small>{noMes === 0 ? 'Sem cultos' : noMes === 1 ? '1 culto' : `${noMes} cultos`}</small>
        </div>
        <button className="g" onClick={() => onMes(somarMes(mes, 1))} aria-label="Próximo mês"><Icone nome="direita" /></button>
      </div>
      <div className="cal-grade" role="grid">
        {['D', 'S', 'T', 'Q', 'Q', 'S', 'S'].map((s, i) => <span key={i} className="cal-sem">{s}</span>)}
        {celulas.map((d, i) => {
          if (!d) return <span key={'v' + i} />
          const tem = comCulto.has(d)
          return (
            <button
              key={d}
              className={'cal-dia' + (tem ? ' tem' : '') + (d === h ? ' hoje' : '') + (d === dia ? ' sel' : '')}
              disabled={!tem}
              aria-pressed={d === dia}
              aria-label={`${Number(d.slice(8))} de ${NOMES_MES[m - 1]}${tem ? ', tem culto' : ''}`}
              onClick={() => onDia(d === dia ? null : d)}
            >
              {Number(d.slice(8))}
            </button>
          )
        })}
      </div>
      <div className="cal-rodape">
        <button className="g" onClick={() => { onMes(h.slice(0, 7)) }}>Hoje</button>
        {dia && <button className="g" onClick={() => onDia(null)}>Ver o mês todo</button>}
      </div>
    </div>
  )
}
