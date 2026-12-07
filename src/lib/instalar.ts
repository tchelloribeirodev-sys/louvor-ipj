// Instalação do app (PWA). Android/Chrome: botão nativo. iPhone/iPad: não existe botão, só o passo a passo manual.
interface EventoInstalar extends Event { prompt: () => Promise<void>; userChoice: Promise<{ outcome: 'accepted' | 'dismissed' }> }

let adiado: EventoInstalar | null = null
const ouvintes = new Set<() => void>()

if (typeof window !== 'undefined') {
  // o evento pode disparar antes de qualquer tela montar, por isso é guardado aqui
  window.addEventListener('beforeinstallprompt', e => { e.preventDefault(); adiado = e as EventoInstalar; ouvintes.forEach(f => f()) })
  window.addEventListener('appinstalled', () => { adiado = null; ouvintes.forEach(f => f()) })
}

export const observarInstalacao = (f: () => void) => { ouvintes.add(f); return () => { ouvintes.delete(f) } }
export const podeInstalarNativo = () => !!adiado
export const jaInstalado = () => window.matchMedia('(display-mode: standalone)').matches || (navigator as any).standalone === true
// iPadOS novo se apresenta como Mac, mas tem tela de toque
export const ehIOS = () => /iPad|iPhone|iPod/.test(navigator.userAgent) || (navigator.platform === 'MacIntel' && navigator.maxTouchPoints > 1)

export async function instalarNativo() {
  if (!adiado) return false
  await adiado.prompt()
  const r = await adiado.userChoice
  adiado = null
  ouvintes.forEach(f => f())
  return r.outcome === 'accepted'
}
