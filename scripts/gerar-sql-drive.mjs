/**
 * Lê links de arquivos do Google Drive, descobre o nome de cada PDF (sem chave de API,
 * pela página pública do arquivo) e gera um .sql para colar no SQL Editor do Supabase.
 *
 * Uso (na raiz do projeto, Node 18+):
 *   node scripts/gerar-sql-drive.mjs <arquivo-de-links.txt> <Hinário|Cânticos> [saida.sql]
 *
 * O arquivo de links pode ter os links separados por vírgula, espaço ou linha.
 * Os nomes já descobertos ficam em scripts/saida/nomes.json: se der erro no meio, rode de novo.
 */
import { existsSync, mkdirSync, readFileSync, writeFileSync } from 'node:fs'

const [arqLinks, catArg = 'Cânticos', saidaArg] = process.argv.slice(2)
if (!arqLinks) {
  console.error('Uso: node scripts/gerar-sql-drive.mjs <links.txt> <Hinário|Cânticos> [saida.sql]')
  process.exit(1)
}
const norm = s => s.normalize('NFD').replace(/[\u0300-\u036f]/g, '').toLowerCase()
const CATEGORIA = norm(catArg).startsWith('hin') ? 'Hinário' : 'Cânticos'
const SAIDA = saidaArg ?? `supabase/lote-${norm(CATEGORIA)}.sql`
const CACHE = 'scripts/saida/nomes.json'

/* ---------- utilidades (exportadas só para teste) ---------- */
export function extrairIds(texto) {
  const ids = [...texto.matchAll(/\/file\/d\/([A-Za-z0-9_-]{20,})/g)].map(m => m[1])
  return [...new Set(ids)]
}

export function decodificar(s) {
  return s
    .replace(/&#x([0-9a-f]+);/gi, (_, h) => String.fromCodePoint(parseInt(h, 16)))
    .replace(/&#(\d+);/g, (_, d) => String.fromCodePoint(Number(d)))
    .replace(/&quot;/g, '"').replace(/&apos;/g, "'").replace(/&lt;/g, '<').replace(/&gt;/g, '>').replace(/&amp;/g, '&')
}

export function nomeDaPagina(html) {
  const og = html.match(/<meta[^>]+property=["']og:title["'][^>]*content=["']([^"']+)["']/i)
    ?? html.match(/<meta[^>]+content=["']([^"']+)["'][^>]*property=["']og:title["']/i)
  const t = og?.[1] ?? html.match(/<title>([^<]+)<\/title>/i)?.[1]?.replace(/\s*-\s*Google Drive\s*$/i, '')
  return t ? decodificar(t).trim() : null
}

// "86 Espírito do Eterno Deus.pdf" -> "086 - Espírito do Eterno Deus" (ordem numérica na lista)
export function normalizarTitulo(nome) {
  const base = nome.replace(/\.(pdf|docx?|png|jpe?g)$/i, '').trim()
  const m = base.match(/^(\d{1,4})(-?[A-Za-z])?(?=[\s-]|$)\s*[-–]?\s*(.*)$/)
  if (!m || !m[3]) return base
  return `${m[1].padStart(3, '0')}${m[2] ?? ''} - ${m[3].trim()}`
}

const aspas = s => `'${s.replace(/'/g, "''")}'`
const dormir = ms => new Promise(r => setTimeout(r, ms))

async function buscarNome(id) {
  for (let tentativa = 1; tentativa <= 3; tentativa++) {
    try {
      const r = await fetch(`https://drive.google.com/file/d/${id}/view`, {
        headers: { 'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 Chrome/120 Safari/537.36', 'Accept-Language': 'pt-BR,pt;q=0.9' },
      })
      if (r.ok) {
        const nome = nomeDaPagina(await r.text())
        if (nome && !/^(Google Drive|Sign in|Fazer login)/i.test(nome)) return nome
      }
    } catch { /* tenta de novo */ }
    await dormir(800 * tentativa)
  }
  return null
}

/* ---------- execução ---------- */
async function main() {
  const ids = extrairIds(readFileSync(arqLinks, 'utf8'))
  if (!ids.length) throw new Error('Nenhum link de arquivo do Drive encontrado.')
  mkdirSync('scripts/saida', { recursive: true })
  const cache = existsSync(CACHE) ? JSON.parse(readFileSync(CACHE, 'utf8')) : {}
  const falta = ids.filter(id => !cache[id])
  console.log(`${ids.length} links (${ids.length - falta.length} já conhecidos). Buscando ${falta.length} nomes...`)

  let feitos = 0
  const fila = [...falta]
  await Promise.all(Array.from({ length: 3 }, async () => {
    while (fila.length) {
      const id = fila.shift()
      const nome = await buscarNome(id)
      if (nome) cache[id] = nome
      if (++feitos % 10 === 0) { console.log(`  ${feitos}/${falta.length}`); writeFileSync(CACHE, JSON.stringify(cache, null, 1)) }
      await dormir(250)
    }
  }))
  writeFileSync(CACHE, JSON.stringify(cache, null, 1))

  const linhas = ids.map(id => ({ id, titulo: cache[id] ? normalizarTitulo(cache[id]) : `SEM NOME - ${id}`, ok: !!cache[id] }))
    .sort((a, b) => a.titulo.localeCompare(b.titulo, 'pt-BR', { numeric: true }))
  const semNome = linhas.filter(l => !l.ok)

  const sql = `-- ${CATEGORIA}: ${linhas.length} músicas. Pode rodar mais de uma vez (o que já existe é ignorado).
-- Rode no SQL Editor do Supabase.
alter table louvor.musicas add column if not exists categoria text not null default 'Cânticos';
alter table louvor.musicas add column if not exists drive_file_id text unique;
alter table louvor.musicas add column if not exists tom_revisar boolean not null default false;
notify pgrst, 'reload schema';

-- Tom 'C' é provisório: tom_revisar = true marca o que falta conferir.${semNome.length ? `\n-- ATENÇÃO: ${semNome.length} sem nome (título "SEM NOME - ..."): corrija depois na tela Cifras.` : ''}
insert into louvor.musicas (titulo, artista, tom, cifra, categoria, pdf_url, drive_file_id, tom_revisar)
select v.titulo, '', 'C', '', ${aspas(CATEGORIA)}, 'https://drive.google.com/file/d/' || v.id || '/view', v.id, true
from (values
${linhas.map(l => `  (${aspas(l.titulo)}, ${aspas(l.id)})`).join(',\n')}
) as v(titulo, id)
on conflict (drive_file_id) do nothing;

select titulo, tom, tom_revisar, pdf_url from louvor.musicas where categoria = ${aspas(CATEGORIA)} order by titulo;
`
  writeFileSync(SAIDA, sql)
  console.log(`\nPronto: ${SAIDA} (${linhas.length} músicas, ${semNome.length} sem nome).`)
  if (semNome.length) console.log('Sem nome:\n' + semNome.map(l => `  https://drive.google.com/file/d/${l.id}/view`).join('\n'))
}

if (process.argv[1] && import.meta.url.endsWith(process.argv[1].replace(/\\/g, '/').split('/').pop())) {
  main().catch(e => { console.error(e.message); process.exit(1) })
}