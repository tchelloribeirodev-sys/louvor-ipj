import type { VercelRequest, VercelResponse } from '@vercel/node'
import webpush from 'web-push'
import { admin, ErroHttp } from './_lib.js'

// GET  (agendado pela Vercel, 1x/dia): avisa quem está escalado nos cultos dos próximos DIAS_ANTES dias
//      (padrão 2). Cultos cuja escala saiu em cima da hora entram no próximo disparo; ninguém recebe duas vezes.
// POST { teste: true } (qualquer membro logado): manda uma notificação de teste para os aparelhos dele.
function configurar() {
  const { VAPID_PUBLIC_KEY, VAPID_PRIVATE_KEY, VAPID_SUBJECT } = process.env
  if (!VAPID_PUBLIC_KEY || !VAPID_PRIVATE_KEY) throw new ErroHttp(500, 'Defina VAPID_PUBLIC_KEY e VAPID_PRIVATE_KEY na Vercel.')
  webpush.setVapidDetails(VAPID_SUBJECT || 'mailto:contato@example.com', VAPID_PUBLIC_KEY, VAPID_PRIVATE_KEY)
}

type Insc = { id: string; membro_id: string; endpoint: string; p256dh: string; auth: string }

let ultimoErro = ''
async function enviar(i: Insc, payload: object) {
  try {
    await webpush.sendNotification({ endpoint: i.endpoint, keys: { p256dh: i.p256dh, auth: i.auth } }, JSON.stringify(payload), { TTL: 60 * 60 * 24 })
    return true
  } catch (e: any) {
    ultimoErro = `${e?.statusCode ?? ''} ${String(e?.body ?? e?.message ?? '').slice(0, 160)}`.trim()
    if (e?.statusCode === 404 || e?.statusCode === 410) await admin.from('push_inscricoes').delete().eq('id', i.id) // aparelho saiu
    return false
  }
}

const dataBR = (deslocamentoDias: number) =>
  new Date(Date.now() + deslocamentoDias * 864e5).toLocaleDateString('en-CA', { timeZone: 'America/Sao_Paulo' })

const quando = (d: string) => new Date(d + 'T12:00').toLocaleDateString('pt-BR', { weekday: 'long', day: '2-digit', month: '2-digit' })

export default async function handler(req: VercelRequest, res: VercelResponse) {
  try {
    configurar()

    if (req.method === 'POST') {
      const token = (req.headers.authorization ?? '').replace(/^Bearer /i, '')
      const { data: u } = await admin.auth.getUser(token)
      if (!u.user) throw new ErroHttp(401, 'Sessão inválida.')
      const { data: m } = await admin.from('membros').select('id, lider').eq('user_id', u.user.id).maybeSingle()
      if (!m) throw new ErroHttp(403, 'Sessão sem membro vinculado.')
      const { data: ins } = await admin.from('push_inscricoes').select('*').eq('membro_id', m.id)
      let enviados = 0
      for (const i of (ins ?? []) as Insc[]) if (await enviar(i, { titulo: 'Louvor IPJ', corpo: 'Teste: os lembretes de escala estão funcionando.', tag: 'teste' })) enviados++
      return res.json({ enviados, inscritos: (ins ?? []).length, erro: enviados ? '' : ultimoErro })
    }

    if (req.method !== 'GET') throw new ErroHttp(405, 'Método não permitido.')
    // a Vercel envia "Authorization: Bearer <CRON_SECRET>" nas execuções agendadas
    if (!process.env.CRON_SECRET || req.headers.authorization !== `Bearer ${process.env.CRON_SECRET}`) throw new ErroHttp(401, 'Não autorizado.')

    const dias = Math.max(1, Math.min(7, Number(process.env.DIAS_ANTES) || 2))
    const hojeBR = dataBR(0)
    const { data: cultos } = await admin.from('cultos').select('id, titulo, data').gt('data', hojeBR).lte('data', dataBR(dias))
    if (!cultos?.length) return res.json({ cultos: 0, enviados: 0 })

    const ids = cultos.map(c => c.id)
    const [esc, rep, jaFoi] = await Promise.all([
      admin.from('escala').select('culto_id, membro_id, funcao').in('culto_id', ids),
      admin.from('repertorio').select('culto_id, ordem, musicas(titulo)').in('culto_id', ids).order('ordem'),
      admin.from('lembretes_enviados').select('culto_id, membro_id').in('culto_id', ids),
    ])
    const erro = esc.error ?? rep.error ?? jaFoi.error
    if (erro) throw new ErroHttp(500, `${erro.message} (rode supabase/17_push_lembretes.sql)`)

    const membrosIds = [...new Set((esc.data ?? []).map(e => e.membro_id))]
    const { data: ins } = membrosIds.length ? await admin.from('push_inscricoes').select('*').in('membro_id', membrosIds) : { data: [] }
    const enviadosAntes = new Set((jaFoi.data ?? []).map(x => `${x.culto_id}|${x.membro_id}`))

    let enviados = 0
    for (const c of cultos) {
      const musicas = ((rep.data ?? []) as any[]).filter(r => r.culto_id === c.id)
        .map(r => (Array.isArray(r.musicas) ? r.musicas[0] : r.musicas)?.titulo).filter(Boolean) as string[]
      for (const mId of new Set((esc.data ?? []).filter(e => e.culto_id === c.id).map(e => e.membro_id))) {
        if (enviadosAntes.has(`${c.id}|${mId}`)) continue
        const funcoes = (esc.data ?? []).filter(e => e.culto_id === c.id && e.membro_id === mId).map(e => e.funcao).join(', ')
        const aparelhos = ((ins ?? []) as Insc[]).filter(i => i.membro_id === mId)
        let ok = false
        for (const i of aparelhos) {
          ok = (await enviar(i, {
            titulo: `${c.data === dataBR(1) ? 'Amanhã' : quando(c.data)}: ${c.titulo}`,
            corpo: `Você está escalado (${funcoes}).${musicas.length ? ` Repertório: ${musicas.join(', ')}.` : ' Repertório ainda não definido.'}`,
            tag: `culto-${c.id}`,
          })) || ok
        }
        if (ok) { await admin.from('lembretes_enviados').upsert({ culto_id: c.id, membro_id: mId }); enviados++ }
      }
    }
    return res.json({ cultos: cultos.length, enviados })
  } catch (e) {
    const status = e instanceof ErroHttp ? e.status : 500
    return res.status(status).json({ erro: (e as Error).message })
  }
}
