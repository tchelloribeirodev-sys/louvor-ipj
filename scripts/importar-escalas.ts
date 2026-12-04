/**
 * Inclui as escalas (equipe + músicas) de set–nov/2026 usando membros e músicas
 * que JÁ existem no Supabase.
 *
 *   npm run escalas:analisar   -> só mostra como cada nome/música foi casado (nada é gravado)
 *   npm run escalas:importar   -> grava (cria o culto se não existir; não duplica)
 *
 * Nomes/músicas que não forem encontrados são listados e ignorados: corrija o
 * texto abaixo (ou o cadastro) e rode de novo — é seguro repetir.
 */
import { createClient } from '@supabase/supabase-js'

const GRAVAR = process.argv.includes('--gravar')
const ANO = 2026

type Funcao = 'Vocal' | 'Violão' | 'Guitarra' | 'Baixo' | 'Teclado' | 'Bateria'
interface Dia {
  data: string; titulo?: string
  Bateria?: string[]; Baixo?: string[]; Violão?: string[]; Teclado?: string[]; Guitarra?: string[]
  Vocal?: string[]; musicas?: string[]
}

const DIAS: Dia[] = [
  { data: '20/09', Bateria: ['Wanderson'], Baixo: ['Marcelo'], Violão: ['Vini'], Teclado: ['Henrique'],
    Vocal: ['Emilly', 'Soso', 'Felipe', 'Vini'],
    musicas: ['86 - Espírito do Eterno Deus', 'Eu Te louvarei meu bom Jesus', 'Em espirito', 'Sonda-me', 'Rendido Estou'] },
  { data: '27/09', Bateria: ['Pedro'], Baixo: ['Éber'], Teclado: ['Felipe'], Guitarra: ['Arthur'],
    Vocal: ['Bruna', 'Katia', 'Marcos', 'Felipe'],
    musicas: ['Leva-me Além', 'Vem derrama a paz', 'Te louvarei', 'Alfa e ômega (não há outro)', '154 Segurança e Paz'] },
  { data: '04/10', Bateria: ['Wilson'], Baixo: ['Marcelo'], Violão: ['Landio'], Teclado: ['Enzo'],
    Vocal: ['Nath', 'Cris', 'Landio', 'Guga'],
    musicas: ['Vem louvar', 'Faz chover', 'Eu vou construir'] },
  { data: '11/10', Bateria: ['Wanderson'], Baixo: ['Felipe'], Violão: ['Vini'], Teclado: ['Henrique'],
    Vocal: ['Emilly', 'Soso', 'Jhow', 'Vini'],
    musicas: ['Vamos adorar a Deus', 'Reina em mim', 'Grande é o Senhor'] },
  { data: '18/10', Bateria: ['Pedro'], Baixo: ['Éber'], Teclado: ['Marcelo'], Guitarra: ['Arthur'],
    Vocal: ['Bruna', 'Katia', 'Marcos', 'Guga'],
    musicas: ['Vivo em nós', 'Me derramar', 'Só Tu és Santo'] },
  { data: '08/11', Bateria: ['Pedro'], Baixo: ['Felipe'], Teclado: ['Enzo'], Guitarra: ['Arthur'],
    Vocal: ['Bruna', 'Katia', 'Cris', 'Marcos'],
    musicas: ['Raça Eleita', 'Cantai ao Senhor', 'Correrei', 'Aclame ao Senhor', '148 - Oração Noturna'] },
  { data: '15/11', Bateria: ['Wilson'], Baixo: ['Éber'], Violão: ['Guga'], Teclado: ['Henrique'],
    Vocal: ['Nath', 'Emilly', 'Landio', 'Guga'],
    musicas: ['Venho Senhor', 'Tu És bom', 'Eu vou construir'] },
  { data: '22/11', Bateria: ['Wanderson'], Baixo: ['Marcelo'], Violão: ['Vini'], Teclado: ['Felipe'],
    Vocal: ['Bruna', 'Soso', 'Jhow', 'Felipe'],
    musicas: ['Bom estarmos aqui', 'Tu És Santo', 'Deus Poderoso'] },
  { data: '29/11', titulo: 'Ministério por Ti' },
]

const norm = (s: string) => s.normalize('NFD').replace(/[̀-ͯ]/g, '').toLowerCase()
  .replace(/\(.*?\)/g, ' ').replace(/^\s*\d+\s*[-–.]\s*/, '').replace(/[^a-z0-9 ]/g, ' ').replace(/\s+/g, ' ').trim()

function dist(a: string, b: string) {
  const d = Array.from({ length: a.length + 1 }, (_, i) => [i, ...Array(b.length).fill(0)])
  for (let j = 1; j <= b.length; j++) d[0][j] = j
  for (let i = 1; i <= a.length; i++) for (let j = 1; j <= b.length; j++)
    d[i][j] = Math.min(d[i - 1][j] + 1, d[i][j - 1] + 1, d[i - 1][j - 1] + (a[i - 1] === b[j - 1] ? 0 : 1))
  return d[a.length][b.length]
}

/** Melhor candidato: igual > começa com > distância pequena. null se ambíguo/sem match. */
function casar<T>(texto: string, itens: T[], nome: (t: T) => string, primeiroNome = false): { item: T; como: string } | null {
  const q = norm(texto)
  const chave = (t: T) => (primeiroNome ? norm(nome(t)).split(' ')[0] : norm(nome(t)))
  const exato = itens.filter(t => chave(t) === q)
  if (exato.length === 1) return { item: exato[0], como: 'exato' }
  if (exato.length > 1) return null
  const ini = itens.filter(t => norm(nome(t)).startsWith(q) || q.startsWith(norm(nome(t))))
  if (ini.length === 1) return { item: ini[0], como: 'parecido' }
  const lim = Math.max(1, Math.floor(q.length / 5))
  const pts = itens.map(t => ({ t, d: dist(q, chave(t)) })).filter(x => x.d <= lim).sort((a, b) => a.d - b.d)
  if (pts.length && (pts.length === 1 || pts[0].d < pts[1].d)) return { item: pts[0].t, como: 'aproximado' }
  return null
}

async function main() {
  const supabase = createClient<any, 'louvor'>(process.env.SUPABASE_URL!, process.env.SUPABASE_SECRET_KEY!, {
    db: { schema: 'louvor' }, auth: { persistSession: false },
  })
  const [{ data: membros, error: e1 }, { data: musicas, error: e2 }] = await Promise.all([
    supabase.from('membros').select('id, nome'), supabase.from('musicas').select('id, titulo, tom'),
  ])
  if (e1 || e2) throw new Error((e1 ?? e2)!.message)

  const faltando = new Set<string>()
  const quem = (n: string) => {
    const r = casar(n, membros!, m => m.nome, true) ?? casar(n, membros!, m => m.nome)
    if (!r) faltando.add(`Integrante: "${n}"`)
    else if (r.como !== 'exato') console.log(`   ~ "${n}" => ${r.item.nome} (${r.como})`)
    return r?.item
  }
  const qual = (t: string) => {
    const r = casar(t, musicas!, m => m.titulo)
    if (!r) faltando.add(`Música: "${t}"`)
    else if (r.como !== 'exato') console.log(`   ~ "${t}" => ${r.item.titulo} (${r.como})`)
    return r?.item
  }

  let nEscala = 0, nRep = 0
  for (const dia of DIAS) {
    const [d, m] = dia.data.split('/')
    const data = `${ANO}-${m}-${d}`
    console.log(`\n${dia.data}`)
    const pessoas: { funcao: Funcao; membro_id: string }[] = []
    for (const f of ['Bateria', 'Baixo', 'Violão', 'Teclado', 'Guitarra', 'Vocal'] as Funcao[])
      for (const n of dia[f] ?? []) { const p = quem(n); if (p) pessoas.push({ funcao: f, membro_id: p.id }) }
    const faixas = (dia.musicas ?? []).map(qual)
    console.log(`   equipe: ${pessoas.length}  músicas: ${faixas.filter(Boolean).length}/${dia.musicas?.length ?? 0}`)
    if (!GRAVAR) continue

    let { data: culto } = await supabase.from('cultos').select('id').eq('data', data).eq('tipo', 'culto').maybeSingle()
    if (!culto) {
      const r = await supabase.from('cultos').insert({ data, titulo: dia.titulo ?? 'Culto' }).select('id').single()
      if (r.error) throw new Error(r.error.message)
      culto = r.data
    }
    if (pessoas.length) {
      const r = await supabase.from('escala').upsert(pessoas.map(p => ({ culto_id: culto!.id, ...p })), { onConflict: 'culto_id,funcao,membro_id', ignoreDuplicates: true })
      if (r.error) throw new Error(r.error.message)
      nEscala += pessoas.length
    }
    const itens = faixas.map((mu, i) => mu && { culto_id: culto!.id, musica_id: mu.id, ordem: i + 1, tom: mu.tom }).filter(Boolean)
    if (itens.length) {
      const r = await supabase.from('repertorio').upsert(itens as any[], { onConflict: 'culto_id,musica_id', ignoreDuplicates: true })
      if (r.error) throw new Error(r.error.message)
      nRep += itens.length
    }
  }

  if (faltando.size) { console.log('\nNÃO ENCONTRADOS (ignorados):'); [...faltando].forEach(f => console.log(' - ' + f)) }
  console.log(GRAVAR ? `\nGravado: ${nEscala} escalados e ${nRep} músicas (repetições são ignoradas).` : '\nNada foi gravado. Use "npm run escalas:importar" para gravar.')
}
main().catch(e => { console.error(e); process.exit(1) })
