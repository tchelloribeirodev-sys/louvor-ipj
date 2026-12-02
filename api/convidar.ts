import type { VercelRequest, VercelResponse } from '@vercel/node'
import { admin, carregarConfig, enviarEmail, ErroHttp, esc, exigirLider, gerarSenha } from './_lib.js'

// Cria (ou renova) o acesso de um membro: gera senha, grava e envia por e-mail.
// Body: { id } de um membro já cadastrado (usa nome/e-mail/líder dele) ou { nome, email, lider } para cadastrar e convidar.
export default async function handler(req: VercelRequest, res: VercelResponse) {
  if (req.method !== 'POST') return res.status(405).json({ erro: 'Método não permitido.' })
  try {
    await exigirLider(req)
    const id = req.body?.id ? String(req.body.id) : null
    let email = String(req.body?.email ?? '').trim().toLowerCase()
    let nome = String(req.body?.nome ?? '').trim()
    let lider = !!req.body?.lider

    let existente: { id: string; user_id: string | null } | null = null
    if (id) {
      const { data: m } = await admin.from('membros').select('id, user_id, nome, email, lider').eq('id', id).maybeSingle()
      if (!m) throw new ErroHttp(404, 'Membro não encontrado.')
      existente = m
      nome = m.nome
      lider = m.lider
      email = String(m.email ?? '').trim().toLowerCase()
      if (!email) throw new ErroHttp(400, 'Cadastre o e-mail do membro antes de enviar o convite.')
    }
    if (!/^\S+@\S+\.\S+$/.test(email) || !nome) throw new ErroHttp(400, 'Informe nome e e-mail válidos.')

    const cfg = await carregarConfig() // falha antes de criar qualquer coisa se o e-mail não estiver configurado
    const senha = gerarSenha()

    const { data: mesmoEmail } = await admin.from('membros').select('id, user_id').eq('email', email).maybeSingle()
    if (existente && mesmoEmail && mesmoEmail.id !== existente.id) throw new ErroHttp(409, 'Já existe outro membro com este e-mail.')
    existente ??= mesmoEmail
    let userId: string | null = existente?.user_id ?? null

    if (userId) {
      const { error } = await admin.auth.admin.updateUserById(userId, {
        email, // se o e-mail do membro foi editado, o login passa a ser o novo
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
      ? await admin.from('membros').update({ nome, email, lider, user_id: userId, ativo: true }).eq('id', existente.id)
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
      throw new ErroHttp(502, `O acesso foi criado, mas o e-mail não foi enviado (${(e as Error).message}). Corrija as configurações e use "Reenviar convite".`)
    }
    await admin.from('membros').update({ convite_enviado_em: new Date().toISOString() }).eq('user_id', userId)
    return res.json({ ok: true, email })
  } catch (e) {
    const status = e instanceof ErroHttp ? e.status : 500
    return res.status(status).json({ erro: (e as Error).message })
  }
}
