import type { VercelRequest, VercelResponse } from '@vercel/node'
import { admin, cifrar, enviarEmail, ErroHttp, exigirLider } from './_lib.js'

// GET: lê a config (sem a senha) | PUT: salva | POST: envia e-mail de teste para quem está logado
export default async function handler(req: VercelRequest, res: VercelResponse) {
  try {
    const { user } = await exigirLider(req)

    if (req.method === 'GET') {
      const { data } = await admin.from('config_email').select('*').eq('id', 1).maybeSingle()
      if (!data) return res.json({})
      const { senha_cripto: _s, id: _i, atualizado_em: _a, ...resto } = data
      return res.json({ ...resto, tem_senha: true })
    }

    if (req.method === 'PUT') {
      const b = req.body ?? {}
      const { data: atual } = await admin.from('config_email').select('senha_cripto').eq('id', 1).maybeSingle()
      const senha_cripto = b.senha ? cifrar(String(b.senha)) : atual?.senha_cripto
      if (!senha_cripto) throw new ErroHttp(400, 'Informe a senha do e-mail.')
      if (!b.host || !b.usuario || !b.remetente_email) throw new ErroHttp(400, 'Preencha servidor, usuário e e-mail do remetente.')
      const { error } = await admin.from('config_email').upsert({
        id: 1,
        host: String(b.host).trim(),
        porta: Number(b.porta) || 587,
        seguro: !!b.seguro,
        usuario: String(b.usuario).trim(),
        senha_cripto,
        remetente_nome: String(b.remetente_nome ?? '').trim() || 'Equipe de louvor',
        remetente_email: String(b.remetente_email).trim(),
        url_app: String(b.url_app ?? '').trim(),
        atualizado_em: new Date().toISOString(),
      })
      if (error) throw new ErroHttp(400, error.message)
      return res.json({ ok: true })
    }

    if (req.method === 'POST') {
      if (!user.email) throw new ErroHttp(400, 'Seu usuário não tem e-mail.')
      try {
        await enviarEmail(user.email, 'Teste de e-mail', 'O envio de e-mail está funcionando.', '<p>O envio de e-mail está funcionando.</p>')
      } catch (e) {
        if (e instanceof ErroHttp) throw e
        throw new ErroHttp(502, `Falha ao enviar: ${(e as Error).message}`)
      }
      return res.json({ ok: true, para: user.email })
    }

    return res.status(405).json({ erro: 'Método não permitido.' })
  } catch (e) {
    const status = e instanceof ErroHttp ? e.status : 500
    return res.status(status).json({ erro: (e as Error).message })
  }
}
