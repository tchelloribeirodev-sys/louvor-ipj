import type { VercelRequest, VercelResponse } from '@vercel/node'
import { admin, carregarConfig, enviarEmail, ErroHttp, esc, exigirLider, gerarSenha } from './_lib.js'

// Cria (ou renova) o acesso de um membro: gera senha, grava e envia por e-mail.
export default async function handler(req: VercelRequest, res: VercelResponse) {
  if (req.method !== 'POST') return res.status(405).json({ erro: 'Método não permitido.' })
  try {
    await exigirLider(req)
    const email = String(req.body?.email ?? '').trim().toLowerCase()
    const nome = String(req.body?.nome ?? '').trim()
    const lider = !!req.body?.lider
    if (!/^\S+@\S+\.\S+$/.test(email) || !nome) throw new ErroHttp(400, 'Informe nome e e-mail válidos.')

    const cfg = await carregarConfig() // falha antes de criar qualquer coisa se o e-mail não estiver configurado
    const senha = gerarSenha()

    const { data: existente } = await admin.from('membros').select('id, user_id').eq('email', email).maybeSingle()
    let userId: string | null = existente?.user_id ?? null

    if (userId) {
      const { error } = await admin.auth.admin.updateUserById(userId, {
        password: senha,
        user_metadata: { trocar_senha: true },
      })
      if (error) throw new ErroHttp(400, error.message)
    } else {
      const { data, error } = await admin.auth.admin.createUser({
        email,
        password: senha,
        email_confirm: true,
        user_metadata: { trocar_senha: true },
      })
      if (error) throw new ErroHttp(400, error.message)
      userId = data.user.id
    }

    const { error: erroMembro } = existente
      ? await admin.from('membros').update({ nome, lider, user_id: userId, ativo: true }).eq('id', existente.id)
      : await admin.from('membros').insert({ nome, email, lider, user_id: userId })
    if (erroMembro) throw new ErroHttp(400, erroMembro.message)

    const url = cfg.url_app || process.env.APP_URL || ''
    try {
      await enviarEmail(
        email,
        'Seu acesso à equipe de louvor',
        `Olá, ${nome}!\n\nSeu acesso foi criado.\n\nEndereço: ${url}\nE-mail: ${email}\nSenha temporária: ${senha}\n\nNo primeiro acesso você vai criar uma nova senha.`,
        `<p>Olá, ${esc(nome)}!</p><p>Seu acesso à equipe de louvor foi criado.</p>
<p><b>Endereço:</b> <a href="${esc(url)}">${esc(url)}</a><br><b>E-mail:</b> ${esc(email)}<br><b>Senha temporária:</b> <code>${esc(senha)}</code></p>
<p>No primeiro acesso você vai criar uma nova senha.</p>`,
      )
    } catch (e) {
      throw new ErroHttp(502, `O acesso foi criado, mas o e-mail não foi enviado (${(e as Error).message}). Corrija as configurações e use "Reenviar senha".`)
    }
    return res.json({ ok: true })
  } catch (e) {
    const status = e instanceof ErroHttp ? e.status : 500
    return res.status(status).json({ erro: (e as Error).message })
  }
}
