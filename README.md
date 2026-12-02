# Equipe de louvor (louvor-ipj)

React + TypeScript + Vite, Supabase (schema `louvor`), deploy no Vercel.

1. Supabase: rode `supabase/schema.sql` no SQL Editor; em Settings > API adicione `louvor` em "Exposed schemas"; crie seu usuário em Authentication e rode o insert comentado no fim do schema para virar líder.
2. Copie `.env.example` para `.env` e preencha a URL e a publishable key.
3. `npm install` e `npm run dev` (ou `npm run build`).
4. Vercel: cadastre `VITE_SUPABASE_URL` e `VITE_SUPABASE_ANON_KEY` e faça o deploy.

## Convites por e-mail

- Rode tambem `supabase/02_convites_email.sql`.
- As rotas `/api/*` rodam como Vercel Functions: localmente use `vercel dev` (o `npm run dev` serve so o front).
- Variaveis do servidor (sem VITE_): `SUPABASE_URL`, `SUPABASE_SECRET_KEY`, `SECRETS_KEY`, `APP_URL`.
