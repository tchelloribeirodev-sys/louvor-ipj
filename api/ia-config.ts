import type { VercelRequest, VercelResponse } from '@vercel/node'
import { admin, cifrar, decifrar, ErroHttp, exigirLider, MODELO_GEMINI_PADRAO, modeloGemini } from './_lib.js'

async function testarGemini(apiKey: string, modelo: string) {
  const url = `https://generativelanguage.googleapis.com/v1beta/models/${encodeURIComponent(modelo)}:generateContent`
  const r = await fetch(url, {
    method: 'POST',
    headers: {
      'Content-Type': 'application/json',
      'x-goog-api-key': apiKey,
    },
    body: JSON.stringify({
      contents: [{ parts: [{ text: 'Responda apenas: OK' }] }],
      generationConfig: { maxOutputTokens: 8, temperature: 0 },
    }),
  })

  if (!r.ok) {
    const corpo = await r.json().catch(() => ({}))
    const msg = corpo?.error?.message || `HTTP ${r.status}`
    if (r.status === 400 || r.status === 403) {
      throw new ErroHttp(400, `Chave ou modelo rejeitado pelo Gemini: ${msg}`)
    }
    if (r.status === 429) {
      throw new ErroHttp(429, 'Limite de requisições (quota) atingido na conta do Gemini. Tente novamente em instantes.')
    }
    throw new ErroHttp(502, `Falha ao conectar ao Gemini: ${msg}`)
  }
}

// GET: lê config (sem chave) | PUT: salva config | POST: testa chave no Gemini
export default async function handler(req: VercelRequest, res: VercelResponse) {
  try {
    await exigirLider(req)

    if (req.method === 'GET') {
      const { data } = await admin
        .from('config_ia')
        .select('provedor, modelo, ativo, api_key_cripto, atualizado_em')
        .eq('id', 1)
        .maybeSingle()

      if (!data) {
        return res.json({
          provedor: 'gemini',
          modelo: MODELO_GEMINI_PADRAO,
          ativo: true,
          tem_chave: false,
        })
      }

      const { api_key_cripto, ...resto } = data
      return res.json({ ...resto, modelo: modeloGemini(resto.modelo), tem_chave: !!api_key_cripto })
    }

    if (req.method === 'PUT') {
      const b = req.body ?? {}
      const modelo = modeloGemini(b.modelo)
      const ativo = b.ativo !== false

      const { data: atual } = await admin
        .from('config_ia')
        .select('api_key_cripto')
        .eq('id', 1)
        .maybeSingle()

      const chaveLimpa = String(b.api_key ?? '').trim()
      const api_key_cripto = chaveLimpa ? cifrar(chaveLimpa) : atual?.api_key_cripto

      if (!api_key_cripto) {
        throw new ErroHttp(400, 'Informe a API Key do Gemini.')
      }

      const { error } = await admin.from('config_ia').upsert({
        id: 1,
        provedor: 'gemini',
        modelo,
        api_key_cripto,
        ativo,
        atualizado_em: new Date().toISOString(),
      })
      if (error) throw new ErroHttp(400, error.message)

      return res.json({ ok: true, modelo, ativo, tem_chave: true })
    }

    if (req.method === 'POST') {
      const { data } = await admin
        .from('config_ia')
        .select('modelo, api_key_cripto')
        .eq('id', 1)
        .maybeSingle()

      if (!data?.api_key_cripto) {
        throw new ErroHttp(400, 'Salve a API Key do Gemini antes de testar.')
      }

      // testa o modelo escolhido na tela (mesmo antes de salvar); sem ele, o salvo
      const modelo = modeloGemini(req.body?.modelo ?? data.modelo)
      const chave = decifrar(data.api_key_cripto)
      await testarGemini(chave, modelo)

      return res.json({ ok: true, modelo })
    }

    return res.status(405).json({ erro: 'Método não permitido.' })
  } catch (e) {
    const status = e instanceof ErroHttp ? e.status : 500
    return res.status(status).json({ erro: (e as Error).message })
  }
}