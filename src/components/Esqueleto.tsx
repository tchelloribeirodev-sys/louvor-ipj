/** Linhas cinzas animadas enquanto os dados carregam. */
export default function Esqueleto({ linhas = 4 }: { linhas?: number }) {
  return (
    <div className="skel-lista" aria-busy="true" aria-label="Carregando">
      {Array.from({ length: linhas }, (_, i) => <div key={i} className="skel" />)}
    </div>
  )
}
