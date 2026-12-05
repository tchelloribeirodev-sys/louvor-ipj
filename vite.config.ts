import { defineConfig } from 'vite'
import react from '@vitejs/plugin-react'
import { VitePWA } from 'vite-plugin-pwa'

export default defineConfig({
  plugins: [
    react(),
    VitePWA({
      registerType: 'autoUpdate',
      workbox: {
        importScripts: ['push-sw.js'], // notificações push
        navigateFallbackDenylist: [/^\/api\//], // a API nunca vira index.html offline
      },
      manifest: {
        name: 'Louvor IPJ',
        short_name: 'Louvor IPJ',
        lang: 'pt-BR',
        start_url: '/',
        display: 'standalone',
        theme_color: '#14246B',
        background_color: '#14246B',
        icons: [
          { src: '/icon-192.png', sizes: '192x192', type: 'image/png' },
          { src: '/icon-512.png', sizes: '512x512', type: 'image/png', purpose: 'any maskable' },
        ],
      },
    }),
  ],
})
