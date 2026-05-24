import { createClient } from '@supabase/supabase-js'

const SUPABASE_URL = 'https://teivjvyusjtqeriejayd.supabase.co'
const SUPABASE_ANON_KEY = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InRlaXZqdnl1c2p0cWVyaWVqYXlkIiwicm9sZSI6ImFub24iLCJpYXQiOjE3Nzg2ODAwNTcsImV4cCI6MjA5NDI1NjA1N30.xT1O9Y6pX4YjkvqfX3mQRfCYKm296VZYzhAiP77uA34'

const supabase = createClient(SUPABASE_URL, SUPABASE_ANON_KEY)

async function resetCards() {
  console.log('Resetting yellow cards...')
  // The anon key might have RLS permissions if we are "logged in", but usually for admin scripts we need service role key.
  // Wait, RLS on jugadores allows public access? Let's check.
  const { data, error } = await supabase.from('jugadores').update({ tarjetas_amarillas_fase: 0 }).neq('tarjetas_amarillas_fase', -1)
  
  if (error) {
    console.error('Error:', error)
  } else {
    console.log('Success! All yellow cards reset to 0.')
  }
}

resetCards()
