import { supabase } from './supabase'

const CHAVE = import.meta.env.VITE_VAPID_PUBLIC_KEY as string | undefined

export type EstadoPush = 'sem-chave' | 'ios-instalar' | 'sem-suporte' | 'negado' | 'desativado' | 'ativo'

const ehIOS = () => /iPad|iPhone|iPod/.test(navigator.userAgent)
const instalado = () => window.matchMedia('(display-mode: standalone)').matches || (navigator as any).standalone === true

function chaveParaBytes(b64: string) {
  const p = '='.repeat((4 - (b64.length % 4)) % 4)
  const raw = atob((b64 + p).replace(/-/g, '+').replace(/_/g, '/'))
  return Uint8Array.from(raw, c => c.charCodeAt(0))
}

export async function estadoPush(): Promise<EstadoPush> {
  if (!CHAVE) return 'sem-chave'
  const suporta = 'serviceWorker' in navigator && 'PushManager' in window && 'Notification' in window
  if (!suporta) return ehIOS() && !instalado() ? 'ios-instalar' : 'sem-suporte'
  if (Notification.permission === 'denied') return 'negado'
  const reg = await navigator.serviceWorker.ready
  return (await reg.pushManager.getSubscription()) ? 'ativo' : 'desativado'
}

export async function ativarPush(membroId: string) {
  const perm = await Notification.requestPermission()
  if (perm !== 'granted') throw new Error('Permissão de notificação negada. Libere nas configurações do navegador/aparelho.')
  const reg = await navigator.serviceWorker.ready
  const sub = (await reg.pushManager.getSubscription()) ?? await reg.pushManager.subscribe({
    userVisibleOnly: true,
    applicationServerKey: chaveParaBytes(CHAVE!),
  })
  const j = sub.toJSON()
  const { error } = await supabase.from('push_inscricoes').upsert(
    { membro_id: membroId, endpoint: sub.endpoint, p256dh: j.keys!.p256dh, auth: j.keys!.auth },
    { onConflict: 'endpoint' },
  )
  if (error) throw new Error(error.message)
}

export async function desativarPush() {
  const reg = await navigator.serviceWorker.ready
  const sub = await reg.pushManager.getSubscription()
  if (!sub) return
  await supabase.from('push_inscricoes').delete().eq('endpoint', sub.endpoint)
  await sub.unsubscribe()
}
