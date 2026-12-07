import { useEffect, useState } from 'react'
import Esqueleto from '../components/Esqueleto'
import { supabase } from '../lib/supabase'
import FotoMembro from '../components/FotoMembro'
import InstalarApp from '../components/InstalarApp'
import OfflineStatus from '../components/OfflineStatus'
import LembretesPush from '../components/LembretesPush'
import type { Membro } from '../types'

export default function Perfil({ userId, email, lider = false }: { userId: string; email?: string; lider?: boolean }) {
  const [m, setM] = useState<Membro | null>(null)
  const [pronto, setPronto] = useState(false)
  useEffect(() => {
    supabase.from('membros').select('*').eq('user_id', userId).maybeSingle()
      .then(({ data }) => { setM(data as Membro | null); setPronto(true) })
  }, [userId])

  return (
    <section>
      <h2>Meu perfil</h2>
      {!pronto ? <Esqueleto linhas={2} /> : !m ? (
        <p className="empty">Seu usuário ainda não está vinculado a um membro da equipe. Fale com o líder.</p>
      ) : (
        <>
          <p style={{ margin: '0 0 1rem' }}><b>{m.nome}</b><br /><small>{email ?? m.email}</small></p>
          <FotoMembro membro={m} tam={72} aoMudar={url => setM({ ...m, foto_url: url })} />
          <InstalarApp variante="perfil" />
          {lider && (
            <>
              <OfflineStatus userId={userId} />
              <LembretesPush membroId={m.id} lider={lider} />
            </>
          )}
        </>
      )}
    </section>
  )
}
