import { createClient } from '@supabase/supabase-js'

const supabaseUrl = 'https://teivjvyusjtqeriejayd.supabase.co'
const supabaseKey = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InRlaXZqdnl1c2p0cWVyaWVqYXlkIiwicm9sZSI6ImFub24iLCJpYXQiOjE3Nzg2ODAwNTcsImV4cCI6MjA5NDI1NjA1N30.xT1O9Y6pX4YjkvqfX3mQRfCYKm296VZYzhAiP77uA34'

const supabase = createClient(supabaseUrl, supabaseKey)

const updates = [
  { nombre_comercial: 'Barcelona SC', logo_url: '/escudos/Barcelona_Sporting_Club_Logo.png' },
  { nombre_comercial: 'Deportivo Cuenca', logo_url: '/escudos/escudo-cuenca-1.png' },
  { nombre_comercial: 'Aucas', logo_url: '/escudos/escudoaucas.png' },
  { nombre_comercial: 'Emelec', logo_url: '/escudos/EscudoCSEmelec.png' },
  { nombre_comercial: 'Delfín SC', logo_url: '/escudos/escudodelfin.png' },
  { nombre_comercial: 'Independiente del Valle', logo_url: '/escudos/Escudoindependientedelvalle2023.png' },
  { nombre_comercial: 'Macará', logo_url: '/escudos/escudoMacara.png' },
  { nombre_comercial: 'LDU Quito', logo_url: '/escudos/Liga_de_Quito_deportiva.png' },
  // 8 nuevos clubes (corregidos con nombres comerciales exactos de la BD)
  { nombre_comercial: 'El Nacional', logo_url: '/escudos/el-nacional-quito-logo-png-transparent.png' },
  { nombre_comercial: 'Universidad Católica', logo_url: '/escudos/Escudo_Universidad_Catolica.png' },
  { nombre_comercial: 'Mushuc Runa', logo_url: '/escudos/Mushuc_Runa_SC.png' },
  { nombre_comercial: 'Orense SC', logo_url: '/escudos/Orense_SC_logo.png' },
  { nombre_comercial: 'Técnico Universitario', logo_url: '/escudos/Tecnico_Universitario.png' },
  { nombre_comercial: 'Cumbayá FC', logo_url: '/escudos/Cumbaya_FC.png' },
  { nombre_comercial: 'Libertad FC', logo_url: '/escudos/cropped-Icono-Pag-Libertad.png' },
  { nombre_comercial: 'Imbabura SC', logo_url: '/escudos/Imbabura.png' }
]

async function run() {
  console.log('Iniciando actualización final de los 16 escudos de Supabase...')
  for (const item of updates) {
    const { data, error } = await supabase
      .from('clubes')
      .update({ logo_url: item.logo_url })
      .eq('nombre_comercial', item.nombre_comercial)
      .select()

    if (error) {
      console.error(`❌ Error actualizando ${item.nombre_comercial}:`, error.message)
    } else if (data && data.length > 0) {
      console.log(`✅ ${item.nombre_comercial} actualizado con éxito. logo_url = ${item.logo_url}`)
    } else {
      console.log(`⚠️ No se encontró el club con nombre comercial "${item.nombre_comercial}" en la BD.`)
    }
  }
  console.log('Actualización completada.')
}

run()
