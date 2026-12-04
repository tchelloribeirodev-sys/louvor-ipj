import { createClient } from '@supabase/supabase-js'
import type { VercelRequest } from '@vercel/node'
import nodemailer from 'nodemailer'
import { createCipheriv, createDecipheriv, createHash, randomBytes, randomInt } from 'node:crypto'

export class ErroHttp extends Error {
  status: number
  constructor(status: number, msg: string) {
    super(msg)
    this.status = status
  }
}

// Cliente com a secret key: só existe no servidor, nunca vai para o navegador
export const admin = createClient<any, 'louvor'>(
  process.env.SUPABASE_URL!,
  process.env.SUPABASE_SECRET_KEY!,
  { db: { schema: 'louvor' }, auth: { autoRefreshToken: false, persistSession: false } },
)

/** Confere o token de quem chamou e exige que seja líder. */
export async function exigirLider(req: VercelRequest) {
  const token = (req.headers.authorization ?? '').replace(/^Bearer /i, '')
  if (!token) throw new ErroHttp(401, 'Não autenticado.')
  const { data, error } = await admin.auth.getUser(token)
  if (error || !data.user) throw new ErroHttp(401, 'Sessão inválida. Entre novamente.')
  const { data: m } = await admin.from('membros').select('id, nome, lider').eq('user_id', data.user.id).maybeSingle()
  if (!m?.lider) throw new ErroHttp(403, 'Apenas líderes podem fazer isso.')
  return { user: data.user }
}

// Senha de e-mail guardada criptografada (AES-256-GCM).
// SECRETS_KEY ideal = 32 bytes em base64. Se vier em outro formato/tamanho (causa do "Invalid key length"),
// derivamos uma chave de 32 bytes via SHA-256 a partir do texto informado.
const chave = () => {
  const bruto = (process.env.SECRETS_KEY ?? '').trim()
  if (!bruto) throw new ErroHttp(500, 'SECRETS_KEY não está configurada no servidor (Vercel > Settings > Environment Variables).')
  const b64 = Buffer.from(bruto, 'base64')
  return b64.length === 32 ? b64 : createHash('sha256').update(bruto).digest()
}
export function cifrar(texto: string) {
  const iv = randomBytes(12)
  const c = createCipheriv('aes-256-gcm', chave(), iv)
  const enc = Buffer.concat([c.update(texto, 'utf8'), c.final()])
  return [iv, c.getAuthTag(), enc].map(b => b.toString('base64')).join('.')
}
export function decifrar(valor: string) {
  const [iv, tag, enc] = valor.split('.').map(p => Buffer.from(p, 'base64'))
  const d = createDecipheriv('aes-256-gcm', chave(), iv)
  d.setAuthTag(tag)
  return Buffer.concat([d.update(enc), d.final()]).toString('utf8')
}

export function gerarSenha(tamanho = 12) {
  const letras = 'ABCDEFGHJKLMNPQRSTUVWXYZabcdefghijkmnopqrstuvwxyz23456789'
  return Array.from({ length: tamanho }, () => letras[randomInt(letras.length)]).join('')
}

export const esc = (s: string) =>
  s.replace(/[&<>"]/g, c => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;' })[c]!)

export async function carregarConfig() {
  const { data } = await admin.from('config_email').select('*').eq('id', 1).maybeSingle()
  if (!data) throw new ErroHttp(400, 'Configure o envio de e-mail na aba Configurações.')
  return data as {
    host: string; porta: number; seguro: boolean; usuario: string; senha_cripto: string
    remetente_nome: string; remetente_email: string; url_app: string
  }
}

export async function enviarEmail(para: string, assunto: string, texto: string, html: string) {
  const c = await carregarConfig()
  const t = nodemailer.createTransport({
    host: c.host,
    port: c.porta,
    secure: c.seguro,
    auth: { user: c.usuario, pass: decifrar(c.senha_cripto) },
  })
  await t.sendMail({ from: `"${c.remetente_nome}" <${c.remetente_email}>`, to: para, subject: assunto, text: texto, html })
  return c
}

// Modelos do Gemini aceitos; qualquer outro valor (ex.: o antigo gemini-2.5-flash, já descontinuado) vira o padrão
export const MODELOS_GEMINI = ['gemini-3.5-flash-lite', 'gemini-3.5-flash', 'gemini-2.5-flash-lite', 'gemini-2.5-pro']
export const MODELO_GEMINI_PADRAO = 'gemini-3.5-flash-lite'
export const modeloGemini = (m: unknown) => {
  const s = String(m ?? '').trim().replace(/^models\//, '')
  return MODELOS_GEMINI.includes(s) ? s : MODELO_GEMINI_PADRAO
}
