import { useState } from 'react'
import { hoje } from '../lib/datas'
import Icone from './Icone'

const NOMES_MES = ['Janeiro', 'Fevereiro', 'Março', 'Abril', 'Maio', 'Junho', 'Julho', 'Agosto', 'Setembro', 'Outubro', 'Novembro', 'Dezembro']

/** Estado do filtro: mês exibido (AAAA-MM). */
export function useFiltroMes(inicial?: string) {
  const [mes, setMes] = useState(inicial ?? hoje().slice(0, 7))
  return { mes, setMes }
}

/** Itens do mês escolhido, em ordem de data. */
export const filtrarMes = <T extends { data: string }>(lista: T[], mes: string) =>
  lista.filter(c => c.data.startsWith(mes)).sort((a, b) => a.data.localeCompare(b.data))

function somarMes(mes: string, n: number) {
  const [a, m] = mes.split('-').map(Number)
  const d = new Date(a, m - 1 + n, 1)
  return `${d.getFullYear()}-${String(d.getMonth() + 1).padStart(2, '0')}`
}

/** ←  Dezembro 2026  →  (com atalho "Hoje" quando está em outro mês) */
export default function SeletorMes({ datas, mes, onMes, total: totalFixo, unidade = ['culto', 'cultos'] }: { datas: string[]; mes: string; onMes: (m: string) => void; total?: number; unidade?: [string, string] }) {
  const [ano, m] = mes.split('-').map(Number)
  const total = totalFixo ?? datas.filter(d => d.startsWith(mes)).length
  const atual = hoje().slice(0, 7)
  return (
    <div className="sel-mes">
      <button className="g" onClick={() => onMes(somarMes(mes, -1))} aria-label="Mês anterior"><Icone nome="voltar" /></button>
      <div className="sel-mes-titulo" aria-live="polite">
        <b>{NOMES_MES[m - 1]} {ano}</b>
        <small>{total === 0 ? `Sem ${unidade[1]}` : total === 1 ? `1 ${unidade[0]}` : `${total} ${unidade[1]}`}</small>
      </div>
      {mes !== atual && <button className="g sel-hoje" onClick={() => onMes(atual)}>Hoje</button>}
      <button className="g" onClick={() => onMes(somarMes(mes, 1))} aria-label="Próximo mês"><Icone nome="direita" /></button>
    </div>
  )
}
