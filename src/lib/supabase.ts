import { createClient } from '@supabase/supabase-js'

export const supabase = createClient<any, 'louvor'>(
  import.meta.env.VITE_SUPABASE_URL,
  import.meta.env.VITE_SUPABASE_ANON_KEY,
  { db: { schema: 'louvor' } },
)
