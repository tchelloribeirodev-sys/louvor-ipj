import { useEffect, useState, type FormEvent } from 'react'
import Icone from '../components/Icone'
import SenhaInput from '../components/SenhaInput'
import { avisar } from '../components/Avisos'
import { api } from '../lib/api'

interface CfgIA {
  modelo: string
  api_key: string
  ativo: boolean
}

const vazio: CfgIA = {
  modelo: 'gemini-3.5-flash-lite',
  api_key: '',
  ativo: true,
}

const MODELOS = [
  { id: 'gemini-3.5-flash-lite', rotulo: 'Gemini 3.5 Flash-Lite (recomendado · rápido e econômico)' },
  { id: 'gemini-3.5-flash', rotulo: 'Gemini 3.5 Flash (equilíbrio entre velocidade e raciocínio)' },
  { id: 'gemini-2.5-pro', rotulo: 'Gemini 2.5 Pro (mais raciocínio para regras complexas)' },
]

export default function ConfigIA() {
  const [cfg, setCfg] = useState<CfgIA>(vazio)
  const [temChave, setTemChave] = useState(false)
  const [ocupado, setOcupado] = useState('')

  useEffect(() => {
    api<Partial<CfgIA> & { tem_chave?: boolean }>('ia-config')
      .then(r => {
        setCfg({
          modelo: r.modelo || 'gemini-3.5-flash-lite',
          api_key: '',
          ativo: r.ativo !== false,
        })
        setTemChave(!!r.tem_chave)
      })
      .catch(e => avisar((e as Error).message, false))
  }, [])

  const set = <K extends keyof CfgIA>(k: K, v: CfgIA[K]) => setCfg(c => ({ ...c, [k]: v }))

  async function executar(chave: string, fn: () => Promise<string>) {
    setOcupado(chave)
    try {
      avisar(await fn(), true)
    } catch (e) {
      avisar((e as Error).message, false)
    }
    setOcupado('')
  }

  const salvar = (e: FormEvent) => {
    e.preventDefault()
    executar('salvar', async () => {
      await api('ia-config', 'PUT', cfg)
      setTemChave(true)
      set('api_key', '')
      return 'Configurações de IA salvas.'
    })
  }

  const testar = () =>
    executar('teste', async () => {
      const r = await api<{ modelo: string }>('ia-config', 'POST', { modelo: cfg.modelo })
      return `Conexão OK com o modelo ${r.modelo}.`
    })

  return (
    <section>
      <h2>Inteligência Artificial (Gemini)</h2>
      <p className="empty">
        Informe uma API Key do Google AI Studio (funciona com conta gratuita, sujeita aos limites de uso do plano).
        A chave fica criptografada no servidor e é usada para sugerir escalas equilibradas.
      </p>

      <form className="f" onSubmit={salvar}>
        <label className="chip" style={{ justifySelf: 'start' }}>
          <input type="checkbox" checked={cfg.ativo} onChange={e => set('ativo', e.target.checked)} />
          Ativar geração de escala com IA
        </label>

        <label className="fld">
          Modelo
          <select value={cfg.modelo} onChange={e => set('modelo', e.target.value)}>
            {MODELOS.map(m => (
              <option key={m.id} value={m.id}>{m.rotulo}</option>
            ))}
          </select>
        </label>

        <label className="fld">
          API Key do Gemini
          <SenhaInput
            value={cfg.api_key}
            onChange={e => set('api_key', e.target.value)}
            autoComplete="off"
            placeholder={temChave ? 'Chave salva (preencha apenas para substituir)' : 'AIza...'}
            required={!temChave}
          />
        </label>

        <div className="add">
          <button className="p" type="submit" disabled={!!ocupado}>
            <Icone nome="salvar" />
            {ocupado === 'salvar' ? 'Salvando...' : 'Salvar'}
          </button>
          <button className="g" type="button" onClick={testar} disabled={!!ocupado || !temChave}>
            <Icone nome="check" />
            {ocupado === 'teste' ? 'Testando...' : 'Testar conexão'}
          </button>
        </div>
      </form>
    </section>
  )
}