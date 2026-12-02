import { supabase } from './supabase'

/** Chama as funções do servidor (/api) enviando o token de quem está logado. */
export async function api<T = unknown>(caminho: string, metodo = 'GET', corpo?: unknown): Promise<T> {
  const { data } = await supabase.auth.getSession()
  const r = await fetch(`/api/${caminho}`, {
    method: metodo,
    headers: { 'Content-Type': 'application/json', Authorization: `Bearer ${data.session?.access_token ?? ''}` },
    body: corpo === undefined ? undefined : JSON.stringify(corpo),
  })
  const j = await r.json().catch(() => ({}))
  if (!r.ok) throw new Error(j.erro ?? 'Erro inesperado.')
  return j as T
}
