// Notificações push do Louvor IPJ (importado pelo service worker gerado pelo vite-plugin-pwa)
self.addEventListener('push', event => {
  let d = {}
  try { d = event.data ? event.data.json() : {} } catch { d = { corpo: event.data ? event.data.text() : '' } }
  event.waitUntil(self.registration.showNotification(d.titulo || 'Louvor IPJ', {
    body: d.corpo || '',
    icon: '/icon-192.png',
    badge: '/icon-192.png',
    tag: d.tag || 'louvor-ipj',
    data: { url: d.url || '/' },
  }))
})

self.addEventListener('notificationclick', event => {
  event.notification.close()
  const alvo = (event.notification.data && event.notification.data.url) || '/'
  event.waitUntil(self.clients.matchAll({ type: 'window', includeUncontrolled: true }).then(janelas => {
    for (const j of janelas) if ('focus' in j) { j.navigate(alvo).catch(() => {}); return j.focus() }
    return self.clients.openWindow(alvo)
  }))
})
