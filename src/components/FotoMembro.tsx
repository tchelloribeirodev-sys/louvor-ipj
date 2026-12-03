import { useRef, useState } from 'react'
import Avatar from './Avatar'
import Icone from './Icone'
import { avisar } from './Avisos'
import { enviarFoto, removerFoto } from '../lib/foto'

/** Foto atual + botões para escolher/trocar e remover. */
export default function FotoMembro({ membro, aoMudar, tam = 56 }: {
  membro: { id: string; nome: string; foto_url?: string | null }
  aoMudar: (url: string | null) => void
  tam?: number
}) {
  const ref = useRef<HTMLInputElement>(null)
  const [ocupado, setOcupado] = useState(false)

  async function escolher(arq?: File) {
    if (!arq) return
    setOcupado(true)
    try { const url = await enviarFoto(membro.id, arq); aoMudar(url); avisar('Foto atualizada.') }
    catch (e) { avisar((e as Error).message, false) }
    setOcupado(false)
    if (ref.current) ref.current.value = ''
  }
  async function remover() {
    setOcupado(true)
    try { await removerFoto(membro.id); aoMudar(null); avisar('Foto removida.') }
    catch (e) { avisar((e as Error).message, false) }
    setOcupado(false)
  }

  return (
    <div className="foto-membro">
      <Avatar nome={membro.nome} foto={membro.foto_url} tam={tam} />
      <div className="acoes">
        <input ref={ref} type="file" accept="image/*" hidden onChange={e => escolher(e.target.files?.[0])} />
        <button type="button" className="g" disabled={ocupado} onClick={() => ref.current?.click()}>
          <Icone nome="camera" />{ocupado ? 'Enviando...' : membro.foto_url ? 'Trocar foto' : 'Escolher foto'}
        </button>
        {membro.foto_url && <button type="button" className="g d" disabled={ocupado} onClick={remover}><Icone nome="lixeira" />Remover</button>}
      </div>
    </div>
  )
}
