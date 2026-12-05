import { supabase } from './supabase'
import type { Musica } from '../types'

// Cópia local (neste aparelho) dos próximos cultos e das cifras do repertório, para usar sem internet.
const CHAVE = 'louvor-offline-v1'

export interface CultoOffline { id: string; data: string; titulo: string; itens: { musica_id: string; tom: string }[] }
export interface PacoteOffline { userId: string; salvoEm: string; cultos: CultoOffline[]; musicas: Musica[] }

export function lerOffline(): PacoteOffline | null {
  try { const r = localStorage.getItem(CHAVE); return r ? (JSON.parse(r) as PacoteOffline) : null } catch { return null }
}

export async function sincronizarOffline(userId: string): Promise<PacoteOffline> {
  const hoje = new Date().toLocaleDateString('en-CA', { timeZone: 'America/Sao_Paulo' })
  // a RLS já entrega só os cultos que a pessoa pode ver (líder/som: todos; demais: os seus)
  const c = await supabase.from('cultos').select('id, data, titulo').gte('data', hoje).order('data').limit(5)
  if (c.error) throw new Error(c.error.message)
  const ids = (c.data ?? []).map(x => x.id)
  const r = ids.length ? await supabase.from('repertorio').select('culto_id, musica_id, tom, ordem').in('culto_id', ids).order('ordem') : { data: [], error: null }
  if (r.error) throw new Error(r.error.message)
  const mids = [...new Set((r.data ?? []).map(x => x.musica_id as string))]
  const m = mids.length ? await supabase.from('musicas').select('*').in('id', mids) : { data: [], error: null }
  if (m.error) throw new Error(m.error.message)
  const pacote: PacoteOffline = {
    userId,
    salvoEm: new Date().toISOString(),
    cultos: (c.data ?? []).map(x => ({
      id: x.id, data: x.data, titulo: x.titulo,
      itens: (r.data ?? []).filter(i => i.culto_id === x.id).map(i => ({ musica_id: i.musica_id as string, tom: i.tom as string })),
    })),
    musicas: (m.data ?? []) as Musica[],
  }
  try { localStorage.setItem(CHAVE, JSON.stringify(pacote)) } catch { /* sem espaço/privado: segue sem cópia */ }
  return pacote
}
