import { useState } from 'react'
import Icone from './Icone'
import Botao from './Botao'
import type { Musica } from '../types'

const norm = (s: string) => s.normalize('NFD').replace(/[̀-ͯ]/g, '').toLowerCase()

/** Filtro + combo de músicas (usado no Repertório e na edição da Escala). */
export default function EscolherMusica({ musicas, rotulo, onAdicionar }: {
  musicas: Musica[]
  rotulo?: (m: Musica) => string
  onAdicionar: (m: Musica) => void | Promise<void>
}) {
  const [busca, setBusca] = useState('')
  const [sel, setSel] = useState('')
  const lista = musicas.filter(m => norm(`${m.titulo} ${m.artista ?? ''} ${m.categoria ?? ''}`).includes(norm(busca.trim())))
  const atual = lista.find(m => m.id === sel) ?? lista[0]

  if (musicas.length === 0) return <p className="empty">Todas as músicas já estão neste repertório.</p>
  return (
    <div className="add escolher-musica">
      <input type="search" placeholder="Filtrar músicas…" aria-label="Filtrar músicas" value={busca} onChange={e => setBusca(e.target.value)} />
      <select value={atual?.id ?? ''} onChange={e => setSel(e.target.value)} aria-label="Música" disabled={lista.length === 0}>
        {lista.length === 0 && <option value="">Nenhuma música encontrada</option>}
        {lista.map(m => <option key={m.id} value={m.id}>{rotulo ? rotulo(m) : m.titulo}</option>)}
      </select>
      <Botao className="p" disabled={!atual} ocupado="Adicionando..." onClick={async () => { if (atual) { await onAdicionar(atual); setSel('') } }}><Icone nome="mais" />Adicionar</Botao>
    </div>
  )
}
