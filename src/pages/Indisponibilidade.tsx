import { useCallback, useEffect, useState, type FormEvent } from 'react'
import { supabase } from '../lib/supabase'
import type { Culto, Indisponibilidade, Membro } from '../types'
import Icone from '../components/Icone'
import { avisar } from '../components/Avisos'
import { confirmar } from '../components/Confirmar'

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

  useEffect(() => {
    if (membroId && !alvoMembroId) setAlvoMembroId(membroId)
  }, [membroId, alvoMembroId])

  const carregar = useCallback(async () => {
    const [mRes, cRes, iRes] = await Promise.all([
      supabase.from('membros').select('*').order('nome'),
      supabase.from('cultos').select('*').gte('data', hoje()).order('data'),
      supabase.from('indisponibilidades').select('*').gte('data', hoje()).order('data'),
    ])
    setMembros((mRes.data ?? []) as Membro[])
    setCultos((cRes.data ?? []) as Culto[])
    setLista((iRes.data ?? []) as Indisponibilidade[])
  }, [])

  useEffect(() => {
    carregar()
  }, [carregar])

  const idEfetivo = lider ? alvoMembroId || membroId : membroId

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
    carregar()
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
    carregar()
  }

  const visiveis = lider ? lista : lista.filter(i => i.membro_id === membroId)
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
                const jaMarcado = visiveis.some(i => i.membro_id === idEfetivo && i.data === c.data)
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
        <h2>Datas indisponíveis registradas</h2>
        <div className="list">
          {visiveis.length === 0 && (
            <p className="empty">Nenhuma indisponibilidade futura cadastrada.</p>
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
                <button type="button" className="g perigo" onClick={() => remover(item)}>
                  <Icone nome="lixeira" />
                  Remover
                </button>
              </div>
            </div>
          ))}
        </div>
      </section>
    </>
  )
}