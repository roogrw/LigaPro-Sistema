import { createClient } from '@supabase/supabase-js'

const supabaseUrl = 'https://teivjvyusjtqeriejayd.supabase.co'
const supabaseKey = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InRlaXZqdnl1c2p0cWVyaWVqYXlkIiwicm9sZSI6ImFub24iLCJpYXQiOjE3Nzg2ODAwNTcsImV4cCI6MjA5NDI1NjA1N30.xT1O9Y6pX4YjkvqfX3mQRfCYKm296VZYzhAiP77uA34'

const supabase = createClient(supabaseUrl, supabaseKey)

const equipos = [
  { nombre: 'Barcelona Sporting Club', nombre_comercial: 'Barcelona SC', ciudad: 'Guayaquil', provincia: 'Guayas', colores: 'Amarillo y Negro', ruc: '0990000000001', email_oficial: 'info@barcelonasc.com.ec' },
  { nombre: 'Club Sport Emelec', nombre_comercial: 'Emelec', ciudad: 'Guayaquil', provincia: 'Guayas', colores: 'Azul y Plomo', ruc: '0990000000002', email_oficial: 'info@emelec.com.ec' },
  { nombre: 'Liga Deportiva Universitaria', nombre_comercial: 'LDU Quito', ciudad: 'Quito', provincia: 'Pichincha', colores: 'Blanco', ruc: '1790000000001', email_oficial: 'info@ldu.com.ec' },
  { nombre: 'Club Independiente del Valle', nombre_comercial: 'Independiente del Valle', ciudad: 'Sangolquí', provincia: 'Pichincha', colores: 'Negro y Azul', ruc: '1790000000002', email_oficial: 'info@independientedelvalle.com' },
  { nombre: 'Club Deportivo El Nacional', nombre_comercial: 'El Nacional', ciudad: 'Quito', provincia: 'Pichincha', colores: 'Rojo', ruc: '1790000000003', email_oficial: 'info@elnacional.ec' },
  { nombre: 'Sociedad Deportiva Aucas', nombre_comercial: 'Aucas', ciudad: 'Quito', provincia: 'Pichincha', colores: 'Amarillo y Rojo', ruc: '1790000000004', email_oficial: 'info@aucas.ec' },
  { nombre: 'Universidad Católica del Ecuador', nombre_comercial: 'U. Católica', ciudad: 'Quito', provincia: 'Pichincha', colores: 'Celeste y Blanco', ruc: '1790000000005', email_oficial: 'info@ucatolica.ec' },
  { nombre: 'Club Deportivo Macará', nombre_comercial: 'Macará', ciudad: 'Ambato', provincia: 'Tungurahua', colores: 'Celeste', ruc: '1890000000001', email_oficial: 'info@macara.ec' },
  { nombre: 'Delfín Sporting Club', nombre_comercial: 'Delfín SC', ciudad: 'Manta', provincia: 'Manabí', colores: 'Azul y Amarillo', ruc: '1390000000001', email_oficial: 'info@delfin.ec' },
  { nombre: 'Mushuc Runa Sporting Club', nombre_comercial: 'Mushuc Runa', ciudad: 'Echaleche', provincia: 'Tungurahua', colores: 'Blanco y Verde', ruc: '1890000000002', email_oficial: 'info@mushucruna.ec' },
  { nombre: 'Orense Sporting Club', nombre_comercial: 'Orense SC', ciudad: 'Machala', provincia: 'El Oro', colores: 'Verde', ruc: '0790000000001', email_oficial: 'info@orense.ec' },
  { nombre: 'Técnico Universitario', nombre_comercial: 'Técnico U.', ciudad: 'Ambato', provincia: 'Tungurahua', colores: 'Rojo y Blanco', ruc: '1890000000003', email_oficial: 'info@tecnicou.ec' },
  { nombre: 'Cumbayá Fútbol Club', nombre_comercial: 'Cumbayá FC', ciudad: 'Quito', provincia: 'Pichincha', colores: 'Blanco y Azul', ruc: '1790000000006', email_oficial: 'info@cumbayafc.com' },
  { nombre: 'Libertad Fútbol Club', nombre_comercial: 'Libertad FC', ciudad: 'Loja', provincia: 'Loja', colores: 'Naranja y Blanco', ruc: '1190000000001', email_oficial: 'info@libertadfc.ec' },
  { nombre: 'Imbabura Sporting Club', nombre_comercial: 'Imbabura SC', ciudad: 'Ibarra', provincia: 'Imbabura', colores: 'Azul y Blanco', ruc: '1090000000001', email_oficial: 'info@imbabura.ec' },
  { nombre: 'Club Deportivo Cuenca', nombre_comercial: 'Deportivo Cuenca', ciudad: 'Cuenca', provincia: 'Azuay', colores: 'Rojo y Negro', ruc: '0190000000001', email_oficial: 'info@clubdeportivocuenca.com' }
]

async function seed() {
  console.log('Iniciando seed de equipos...')
  for (const equipo of equipos) {
    const payload = {
      ...equipo,
      serie: 'A',
      estado: 'habilitado',
      es_filial: false,
      deuda_multas: 0
    }
    const { error } = await supabase.from('clubes').insert(payload)
    if (error) {
      console.error(`Error insertando ${equipo.nombre_comercial}:`, error.message)
    } else {
      console.log(`✅ ${equipo.nombre_comercial} insertado.`)
    }
  }
  console.log('Seed terminado.')
}

seed()
