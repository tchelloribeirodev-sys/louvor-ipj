const iniciais = (n: string) => n.trim().split(/\s+/).slice(0, 2).map(p => p[0]?.toUpperCase()).join('')

/** Foto da pessoa, ou as iniciais quando não há foto. */
export default function Avatar({ nome, foto, tam = 40 }: { nome: string; foto?: string | null; tam?: number }) {
  const estilo = { width: tam, height: tam, fontSize: tam * 0.38 }
  return foto
    ? <img className="avatar av-img" src={foto} alt="" style={estilo} loading="lazy" />
    : <span className="avatar" style={estilo} aria-hidden="true">{iniciais(nome)}</span>
}

/** Até 4 fotos sobrepostas + "+X". */
export function GrupoAvatares({ pessoas, max = 4 }: { pessoas: { id: string; nome: string; foto_url?: string | null }[]; max?: number }) {
  const mostra = pessoas.slice(0, max)
  const resto = pessoas.length - mostra.length
  return (
    <span className="grupo-av">
      {mostra.map(p => <Avatar key={p.id} nome={p.nome} foto={p.foto_url} tam={22} />)}
      {resto > 0 && <span className="av-mais">+{resto}</span>}
    </span>
  )
}
