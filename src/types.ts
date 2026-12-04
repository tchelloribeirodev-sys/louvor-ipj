export const FUNCOES = [
  { nome: 'Vocal', multi: true },
  { nome: 'Violão', multi: false },
  { nome: 'Guitarra', multi: false },
  { nome: 'Baixo', multi: false },
  { nome: 'Teclado', multi: false },
  { nome: 'Bateria', multi: false },
] as const

export type Funcao = (typeof FUNCOES)[number]['nome']

export interface Membro { id: string; user_id: string | null; nome: string; email: string | null; lider: boolean; ativo: boolean; convite_enviado_em?: string | null; foto_url?: string | null }
export interface Culto { id: string; data: string; titulo: string; tipo: 'culto' | 'ensaio' }
export interface EscalaItem { id: string; culto_id: string; funcao: Funcao; membro_id: string }
export const CATEGORIAS = ['Cânticos', 'Hinário'] as const
export type Categoria = (typeof CATEGORIAS)[number]

export interface Musica { id: string; titulo: string; artista: string; tom: string; cifra: string; pdf_url: string | null; link_url?: string | null; categoria: string }
export interface RepertorioItem { id: string; culto_id: string; musica_id: string; ordem: number; tom: string }
