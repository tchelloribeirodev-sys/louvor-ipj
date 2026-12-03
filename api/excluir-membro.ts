import type { VercelRequest, VercelResponse } from '@vercel/node'
import { admin, ErroHttp, exigirLider } from './_lib.js'

// Exclui um membro: remove a pessoa da equipe, das escalas e do repertório de escalas.
// Se ela tinha acesso ao app, o login também é removido. Só líderes podem excluir, e ninguém exclui a si mesmo.
export default async function handler(req: VercelRequest, res: VercelResponse) {
  if (req.method !== 'POST') return res.status(405).json({ erro: 'Método não permitido.' })
  try {
    const { user } = await exigirLider(req)
    const id = req.body?.id ? String(req.body.id) : ''
    if (!id) throw new ErroHttp(400, 'Informe o membro.')

    const { data: m } = await admin.from('membros').select('id, user_id, nome').eq('id', id).maybeSingle()
    if (!m) throw new ErroHttp(404, 'Membro não encontrado.')
    if (m.user_id === user.id) throw new ErroHttp(400, 'Você não pode excluir a sua própria conta.')

    const { error } = await admin.from('membros').delete().eq('id', id)
    if (error) throw new ErroHttp(400, error.message)

    if (m.user_id) {
      const { error: erroAuth } = await admin.auth.admin.deleteUser(m.user_id)
      if (erroAuth) throw new ErroHttp(502, `Membro excluído, mas o login não foi removido (${erroAuth.message}).`)
    }
    // foto de perfil, se houver (melhor esforço)
    await admin.storage.from('fotos').remove([`${id}.jpg`]).catch(() => undefined)

    return res.json({ ok: true, nome: m.nome })
  } catch (e) {
    const status = e instanceof ErroHttp ? e.status : 500
    return res.status(status).json({ erro: (e as Error).message })
  }
}
