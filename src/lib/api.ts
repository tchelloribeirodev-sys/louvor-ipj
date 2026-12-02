import { supabase } from './supabase'

/** Chama as funções do servidor (/api) enviando o token de quem está logado. */
export async function api<T = unknown>(caminho: string, metodo = 'GET', corpo?: unknown): Promise<T> {
  const { data } = await supabase.auth.getSession()
  const r = await fetch(`/api/${caminho}`, {
    method: metodo,
    headers: { 'Content-Type': 'application/json', Authorization: `Bearer ${data.session?.access_token ?? ''}` },
    body: corpo === undefined ? undefined : JSON.stringify(corpo),
  })
  const ehJson = (r.headers.get('content-type') ?? '').includes('application/json')
  if (!ehJson) {
    // Ex.: rodando só o Vite (npm run dev), que não executa a pasta /api, ou a função quebrou no servidor
    throw new Error(
      import.meta.env.DEV
        ? `O servidor (/api/${caminho}) não respondeu (HTTP ${r.status}). Rode o projeto com "npm run dev:vercel".`
        : `Falha no servidor (HTTP ${r.status}). Tente novamente em instantes.`,
    )
  }
  const j = await r.json().catch(() => ({}))
  if (!r.ok) throw new Error(j.erro ?? `Erro inesperado (HTTP ${r.status}).`)
  return j as T
}
