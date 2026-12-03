/** Logo oficial da Igreja Presbiteriana do Jabaquara. */
export default function Logo({ tam = 36 }: { tam?: number }) {
  return (
    <img
      className="logo"
      src={tam > 64 ? '/logo-ipj-512.png' : '/logo-ipj-128.png'}
      width={tam}
      height={tam}
      alt="Igreja Presbiteriana do Jabaquara"
    />
  )
}
