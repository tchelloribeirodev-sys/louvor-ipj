export interface EventoAgenda { titulo: string; data: string; descricao: string }

const diaSeguinte = (d: string) => { const x = new Date(d + 'T12:00:00'); x.setDate(x.getDate() + 1); return x.toISOString().slice(0, 10) }
const comp = (d: string) => d.replaceAll('-', '')
const esc = (t: string) => t.replace(/\\/g, '\\\\').replace(/;/g, '\\;').replace(/,/g, '\\,').replace(/\r?\n/g, '\\n')

/** Link que abre o Google Agenda já com o evento preenchido (dia inteiro). */
export function urlGoogleAgenda(e: EventoAgenda) {
  const p = new URLSearchParams({ action: 'TEMPLATE', text: e.titulo, dates: `${comp(e.data)}/${comp(diaSeguinte(e.data))}`, details: e.descricao })
  return `https://calendar.google.com/calendar/render?${p}`
}

/** Link que abre o Outlook na web (outlook.live.com) com o evento preenchido. */
export function urlOutlookAgenda(e: EventoAgenda) {
  const p = new URLSearchParams({ path: '/calendar/action/compose', rru: 'addevent', subject: e.titulo, startdt: e.data, enddt: diaSeguinte(e.data), allday: 'true', body: e.descricao })
  return `https://outlook.live.com/calendar/0/deeplink/compose?${p}`
}

/** Arquivo .ics (iPhone/Apple, Outlook, Google): abre direto no app de agenda. */
export function baixarIcs(eventos: EventoAgenda[], nome: string) {
  const agora = new Date().toISOString().replace(/[-:]/g, '').slice(0, 15) + 'Z'
  const corpo = eventos.map(e => [
    'BEGIN:VEVENT',
    `UID:${comp(e.data)}-${encodeURIComponent(e.titulo).slice(0, 40)}@louvor-ipj`,
    `DTSTAMP:${agora}`,
    `DTSTART;VALUE=DATE:${comp(e.data)}`,
    `DTEND;VALUE=DATE:${comp(diaSeguinte(e.data))}`,
    `SUMMARY:${esc(e.titulo)}`,
    `DESCRIPTION:${esc(e.descricao)}`,
    // lembrete 1 dia antes, às 9h
    'BEGIN:VALARM', 'TRIGGER:-PT15H', 'ACTION:DISPLAY', `DESCRIPTION:${esc(e.titulo)}`, 'END:VALARM',
    'END:VEVENT',
  ].join('\r\n')).join('\r\n')
  const ics = ['BEGIN:VCALENDAR', 'VERSION:2.0', 'PRODID:-//Louvor IPJ//PT-BR', 'CALSCALE:GREGORIAN', corpo, 'END:VCALENDAR'].join('\r\n')
  const url = URL.createObjectURL(new Blob([ics], { type: 'text/calendar;charset=utf-8' }))
  const a = document.createElement('a')
  a.href = url; a.download = `${nome}.ics`
  document.body.appendChild(a); a.click(); a.remove()
  setTimeout(() => URL.revokeObjectURL(url), 4000)
}
