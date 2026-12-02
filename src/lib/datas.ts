/** Data de hoje (YYYY-MM-DD) no horário de Brasília. */
export const hoje = () => new Date().toLocaleDateString('en-CA', { timeZone: 'America/Sao_Paulo' })

/** "dom., 07/12" */
export const fmtData = (d: string) =>
  new Date(d + 'T12:00').toLocaleDateString('pt-BR', { weekday: 'short', day: '2-digit', month: '2-digit' })

/** Dias entre duas datas YYYY-MM-DD. */
export const diasEntre = (a: string, b: string) =>
  Math.round((new Date(b + 'T12:00').getTime() - new Date(a + 'T12:00').getTime()) / 864e5)

export const plural = (n: number, um: string, varios: string) => `${n} ${n === 1 ? um : varios}`
