import { useCallback, useEffect, useState, type FormEvent } from 'react'
import Botao from '../components/Botao'
import { supabase } from '../lib/supabase'
import type { Culto, Indisponibilidade, Membro } from '../types'
import Icone from '../components/Icone'
import { avisar } from '../components/Avisos'
import { confirmar } from '../components/Confirmar'
import SeletorMes, { useFiltroMes } from '../components/SeletorMes'

const POR_PAGINA = 10
const proximoMes = (mes: string) => {
  const [a, m] = mes.split('-').map(Number)
  const d = new Date(a, m, 1)
  return `${d.getFullYear()}-${String(d.getMonth() + 1).padStart(2, '0')}-01`
}

const hoje = () => new Date().toLocaleDateString('en-CA', { timeZone: 'America/Sao_Paulo' })
const fmtData = (d: string) =>
  new Date(d + 'T12:00').toLocaleDateString('pt-BR', {
    weekday: 'short',
    day: '2-digit',
    month: '2-digit',
    year: 'numeric',
  })

export default function Indisponibilidades({
  membroId,
  lider,
}: {
  membroId: string | null
  lider: boolean
}) {
  const [membros, setMembros] = useState<Membro[]>([])
  const [cultos, setCultos] = useState<Culto[]>([])
  const [lista, setLista] = useState<Indisponibilidade[]>([])
  const [alvoMembroId, setAlvoMembroId] = useState<string>(membroId ?? '')
  const [data, setData] = useState(hoje())
  const [motivo, setMotivo] = useState('')
  const [salvando, setSalvando] = useState(false)
  const filtro = useFiltroMes()
  const [pagina, setPagina] = useState(0)
  const [total, setTotal] = useState(0)
  const [minhasFuturas, setMinhasFuturas] = useState<Set<string>>(new Set()) // datas já marcadas (atalhos)

  useEffect(() => {
    if (membroId && !alvoMembroId) setAlvoMembroId(membroId)
  }, [membroId, alvoMembroId])

  const carregar = useCallback(async () => {
    const [mRes, cRes] = await Promise.all([
      supabase.from('membros').select('*').order('nome'),
      supabase.from('cultos').select('*').gte('data', hoje()).order('data').limit(8),
    ])
    setMembros((mRes.data ?? []) as Membro[])
    setCultos((cRes.data ?? []) as Culto[])
  }, [])

  useEffect(() => {
    carregar()
  }, [carregar])

  const idEfetivo = lider ? alvoMembroId || membroId : membroId

  // Lista paginada no servidor: só o mês escolhido; quem não é líder consulta somente o próprio.
  const carregarLista = useCallback(async () => {
    if (!lider && !membroId) { setLista([]); setTotal(0); return }
    let q = supabase.from('indisponibilidades').select('*', { count: 'exact' })
      .gte('data', `${filtro.mes}-01`).lt('data', proximoMes(filtro.mes))
    if (!lider) q = q.eq('membro_id', membroId!)
    const de = pagina * POR_PAGINA
    const { data, count, error } = await q.order('data').order('id').range(de, de + POR_PAGINA - 1)
    if (error) return avisar(error.message, false)
    setLista((data ?? []) as Indisponibilidade[])
    setTotal(count ?? 0)
    // se a página ficou vazia (ex.: removeu o último item dela), volta uma
    if ((data ?? []).length === 0 && pagina > 0) setPagina(p => p - 1)
  }, [lider, membroId, filtro.mes, pagina])

  useEffect(() => { carregarLista() }, [carregarLista])
  useEffect(() => { setPagina(0) }, [filtro.mes])

  // datas futuras já marcadas pela pessoa em foco (para desabilitar os atalhos)
  const carregarMarcadas = useCallback(async () => {
    if (!idEfetivo) return setMinhasFuturas(new Set())
    const { data } = await supabase.from('indisponibilidades').select('data').eq('membro_id', idEfetivo).gte('data', hoje())
    setMinhasFuturas(new Set((data ?? []).map(x => x.data as string)))
  }, [idEfetivo])
  useEffect(() => { carregarMarcadas() }, [carregarMarcadas])
  const recarregar = () => { carregarLista(); carregarMarcadas() }

  async function adicionarData(dataAlvo: string, motivoTexto: string) {
    if (!idEfetivo) return avisar('Não foi possível identificar o membro.', false)
    if (!dataAlvo) return avisar('Informe a data.', false)

    setSalvando(true)
    const { error } = await supabase.from('indisponibilidades').insert({
      membro_id: idEfetivo,
      data: dataAlvo,
      motivo: motivoTexto.trim(),
    })
    setSalvando(false)

    if (error) {
      if (/duplicate|unique/i.test(error.message)) {
        return avisar('Essa data já foi marcada como indisponível.', false)
      }
      return avisar(error.message, false)
    }

    setMotivo('')
    avisar('Indisponibilidade registrada.')
    recarregar()
  }

  async function onSubmit(e: FormEvent) {
    e.preventDefault()
    await adicionarData(data, motivo)
  }

  async function remover(item: Indisponibilidade) {
    if (!(await confirmar(`Marcar ${fmtData(item.data)} como disponível novamente?`, 'Remover indisponibilidade'))) return
    const { error } = await supabase.from('indisponibilidades').delete().eq('id', item.id)
    if (error) return avisar(error.message, false)
    avisar('Data liberada.')
    recarregar()
  }

  const visiveis = lista
  const totalPaginas = Math.max(1, Math.ceil(total / POR_PAGINA))
  const nomeMembro = (id: string) => membros.find(m => m.id === id)?.nome ?? 'Membro'

  return (
    <>
      <section>
        <h2>Informar datas indisponíveis</h2>
        <p className="empty">
          Avise com antecedência em quais datas você não poderá servir. A geração de escala usará essas datas para evitar escalar você quando não puder ir.
        </p>

        <form className="f" onSubmit={onSubmit}>
          {lider && (
            <label className="fld">
              Membro
              <select value={idEfetivo ?? ''} onChange={e => setAlvoMembroId(e.target.value)}>
                {membros
                  .filter(m => m.ativo && !m.som)
                  .map(m => (
                    <option key={m.id} value={m.id}>
                      {m.nome} {m.id === membroId ? '(você)' : ''}
                    </option>
                  ))}
              </select>
            </label>
          )}

          <div className="grid">
            <label className="fld">
              Data em que não estará disponível
              <input type="date" value={data} onChange={e => setData(e.target.value)} required />
            </label>
            <label className="fld">
              Motivo (opcional)
              <input
                value={motivo}
                onChange={e => setMotivo(e.target.value)}
                placeholder="Ex.: viagem, plantão, compromisso..."
              />
            </label>
          </div>

          <div className="add">
            <button type="submit" className="p" disabled={salvando}>
              <Icone nome="mais" />
              {salvando ? 'Salvando...' : 'Marcar como indisponível'}
            </button>
          </div>
        </form>

        {cultos.length > 0 && (
          <div style={{ marginTop: '.8rem' }}>
            <span className="lbl">Atalho: clique em um próximo culto para marcar indisponibilidade</span>
            <div className="chips">
              {cultos.slice(0, 8).map(c => {
                const jaMarcado = minhasFuturas.has(c.data)
                return (
                  <button
                    key={c.id}
                    type="button"
                    className={'chip' + (jaMarcado ? ' on' : '')}
                    disabled={salvando || jaMarcado}
                    onClick={() => adicionarData(c.data, c.titulo)}
                  >
                    {fmtData(c.data)} · {c.titulo}
                    {jaMarcado ? ' (indisponível)' : ''}
                  </button>
                )
              })}
            </div>
          </div>
        )}
      </section>

      <section>
        <h2>{lider ? 'Datas indisponíveis registradas' : 'Suas datas indisponíveis'}</h2>
        <div className="com-mes">
        <SeletorMes datas={[]} total={total} mes={filtro.mes} onMes={filtro.setMes} unidade={['data', 'datas']} />
        <div className="list">
          {visiveis.length === 0 && (
            <p className="empty">Nenhuma indisponibilidade neste mês.</p>
          )}
          {visiveis.map(item => (
            <div key={item.id} className="row">
              <span>
                <b>
                  {fmtData(item.data)}
                  {lider ? ` · ${nomeMembro(item.membro_id)}` : ''}
                </b>
                <small>{item.motivo || 'Sem motivo informado'}</small>
              </span>
              <div className="acoes">
                <Botao type="button" className="g perigo" ocupado="Removendo..." onClick={() => remover(item)}>
                  <Icone nome="lixeira" />
                  Remover
                </Botao>
              </div>
            </div>
          ))}
        </div>
        {total > POR_PAGINA && (
          <div className="add" style={{ justifyContent: 'center', alignItems: 'center' }}>
            <button className="g" onClick={() => setPagina(p => p - 1)} disabled={pagina === 0}><Icone nome="voltar" />Anterior</button>
            <small>Página {pagina + 1} de {totalPaginas}</small>
            <button className="g" onClick={() => setPagina(p => p + 1)} disabled={pagina + 1 >= totalPaginas}>Próxima<Icone nome="direita" /></button>
          </div>
        )}
        </div>
      </section>
    </>
  )
}