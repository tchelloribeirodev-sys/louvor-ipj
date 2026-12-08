import { useCallback, useEffect, useState, type FormEvent } from 'react'
import Botao from './Botao'
import { supabase } from '../lib/supabase'
import type { Membro, RegraEscala, TipoRegra } from '../types'
import Icone from './Icone'
import { avisar } from './Avisos'
import { confirmar } from './Confirmar'

const EXEMPLO_EQUILIBRIO =
  'Quando o tecladista for de nível Iniciante, priorizar Violão de nível Avançado e Bateria de nível Intermediário. Evitar excesso de músicos iniciantes no mesmo culto.'

export default function GerenciadorRegras({
  membros,
  aoAlterar,
}: {
  membros: Membro[]
  aoAlterar?: (regras: RegraEscala[]) => void
}) {
  const [regras, setRegras] = useState<RegraEscala[]>([])
  const [tipo, setTipo] = useState<TipoRegra>('nao_mesmo_dia')
  const [membroA, setMembroA] = useState('')
  const [membroB, setMembroB] = useState('')
  const [domingos, setDomingos] = useState(1)
  const [descricao, setDescricao] = useState('')
  const [salvando, setSalvando] = useState(false)

  const ativos = membros.filter(m => m.ativo && !m.som)
  const nomeMembro = (id: string | null) => membros.find(m => m.id === id)?.nome ?? 'Membro'

  const carregar = useCallback(async () => {
    const { data, error } = await supabase
      .from('regras_escala')
      .select('*')
      .order('criado_em', { ascending: false })
    if (error) return avisar(error.message, false)
    const lista = (data ?? []) as RegraEscala[]
    setRegras(lista)
    aoAlterar?.(lista)
  }, [aoAlterar])

  useEffect(() => {
    carregar()
  }, [carregar])

  async function adicionar(e: FormEvent) {
    e.preventDefault()

    if (tipo === 'nao_mesmo_dia' || tipo === 'mesmo_dia') {
      if (!membroA || !membroB) return avisar('Selecione as duas pessoas.', false)
      if (membroA === membroB) return avisar('Escolha duas pessoas diferentes.', false)
    }

    if (tipo === 'texto' && !descricao.trim()) {
      return avisar('Escreva a regra ou observação.', false)
    }

    setSalvando(true)
    const payload = {
      tipo,
      membro_a_id: tipo === 'nao_mesmo_dia' || tipo === 'mesmo_dia' ? membroA : null,
      membro_b_id: tipo === 'nao_mesmo_dia' || tipo === 'mesmo_dia' ? membroB : null,
      domingos_sem_repetir: tipo === 'intervalo_domingos' ? Math.max(1, Math.min(8, Number(domingos) || 1)) : 1,
      descricao: descricao.trim(),
      ativo: true,
    }

    const { error } = await supabase.from('regras_escala').insert(payload)
    setSalvando(false)
    if (error) return avisar(error.message, false)

    setDescricao('')
    avisar('Regra salva.')
    carregar()
  }

  async function alternarAtiva(r: RegraEscala) {
    const { error } = await supabase
      .from('regras_escala')
      .update({ ativo: !r.ativo })
      .eq('id', r.id)
    if (error) return avisar(error.message, false)
    carregar()
  }

  async function excluir(r: RegraEscala) {
    if (!(await confirmar('Remover esta regra da escala?', 'Excluir regra'))) return
    const { error } = await supabase.from('regras_escala').delete().eq('id', r.id)
    if (error) return avisar(error.message, false)
    avisar('Regra removida.')
    carregar()
  }

  function rotuloRegra(r: RegraEscala) {
    if (r.tipo === 'nao_mesmo_dia') {
      return {
        titulo: `${nomeMembro(r.membro_a_id)} e ${nomeMembro(r.membro_b_id)} não ficam no mesmo dia`,
        detalhe: r.descricao || 'Restrição de par em dias separados',
      }
    }
    if (r.tipo === 'mesmo_dia') {
      return {
        titulo: `${nomeMembro(r.membro_a_id)} e ${nomeMembro(r.membro_b_id)} escalados juntos`,
        detalhe: r.descricao || 'Devem atuar na mesma escala',
      }
    }
    if (r.tipo === 'intervalo_domingos') {
      const n = r.domingos_sem_repetir
      return {
        titulo: n === 1
          ? 'Não repetir a mesma pessoa em domingos seguidos'
          : `Intervalo mínimo de ${n} domingos sem repetir a mesma pessoa`,
        detalhe: r.descricao || 'Rodízio entre domingos',
      }
    }
    return {
      titulo: r.descricao,
      detalhe: 'Diretriz de equilíbrio / contexto para a IA',
    }
  }

  return (
    <section>
      <h2>Regras da escala</h2>
      <p className="empty">
        Cadastre restrições entre pessoas, intervalo entre domingos e regras de equilíbrio de nível para a IA considerar na geração.
      </p>

      <form className="f" onSubmit={adicionar}>
        <label className="fld">
          Tipo de regra
          <select value={tipo} onChange={e => setTipo(e.target.value as TipoRegra)}>
            <option value="nao_mesmo_dia">Não podem estar no mesmo dia</option>
            <option value="mesmo_dia">Precisam estar no mesmo dia</option>
            <option value="intervalo_domingos">Evitar repetir em domingos seguidos</option>
            <option value="texto">Regra em texto (níveis / equilíbrio / IA)</option>
          </select>
        </label>

        {(tipo === 'nao_mesmo_dia' || tipo === 'mesmo_dia') && (
          <div className="grid">
            <label className="fld">
              Pessoa 1
              <select value={membroA} onChange={e => setMembroA(e.target.value)} required>
                <option value="">Selecione...</option>
                {ativos.map(m => <option key={m.id} value={m.id}>{m.nome}</option>)}
              </select>
            </label>
            <label className="fld">
              Pessoa 2
              <select value={membroB} onChange={e => setMembroB(e.target.value)} required>
                <option value="">Selecione...</option>
                {ativos.map(m => <option key={m.id} value={m.id}>{m.nome}</option>)}
              </select>
            </label>
          </div>
        )}

        {tipo === 'intervalo_domingos' && (
          <label className="fld">
            Domingos consecutivos sem repetir a mesma pessoa
            <select value={domingos} onChange={e => setDomingos(Number(e.target.value))}>
              <option value={1}>1 domingo seguido (não repetir no próximo domingo)</option>
              <option value={2}>Até 2 domingos seguidos</option>
              <option value={3}>Até 3 domingos seguidos</option>
            </select>
          </label>
        )}

        {tipo === 'texto' && (
          <>
            <label className="fld">
              Regra de equilíbrio ou critério para a IA
              <textarea
                rows={3}
                value={descricao}
                onChange={e => setDescricao(e.target.value)}
                placeholder="Ex.: Quando o tecladista for iniciante, colocar violão avançado e bateria intermediária."
                required
              />
            </label>
            <div>
              <button
                type="button"
                className="g"
                onClick={() => setDescricao(EXEMPLO_EQUILIBRIO)}
              >
                Usar exemplo de equilíbrio de níveis
              </button>
            </div>
          </>
        )}

        {tipo !== 'texto' && (
          <label className="fld">
            Observação (opcional)
            <input
              value={descricao}
              onChange={e => setDescricao(e.target.value)}
              placeholder="Ex.: carona, dinâmica de equipe, folga..."
            />
          </label>
        )}

        <div className="add">
          <button className="p" type="submit" disabled={salvando}>
            <Icone nome="mais" />
            {salvando ? 'Salvando...' : 'Adicionar regra'}
          </button>
        </div>
      </form>

      <div className="list">
        {regras.length === 0 && <p className="empty">Nenhuma regra cadastrada ainda.</p>}
        {regras.map(r => {
          const info = rotuloRegra(r)
          return (
            <div key={r.id} className="row">
              <span>
                <b>{info.titulo}</b>
                <small>{info.detalhe}</small>
              </span>
              <span className={r.ativo ? 'tag ok' : 'tag'}>
                {r.ativo ? 'Ativa' : 'Inativa'}
              </span>
              <div className="acoes">
                <Botao type="button" className="g" ocupado="Aguarde..." onClick={() => alternarAtiva(r)}>
                  {r.ativo ? 'Desativar' : 'Ativar'}
                </Botao>
                <Botao type="button" className="g perigo" ocupado="Excluindo..." onClick={() => excluir(r)}>
                  <Icone nome="lixeira" />
                  Excluir
                </Botao>
              </div>
            </div>
          )
        })}
      </div>
    </section>
  )
}