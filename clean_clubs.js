import { createClient } from '@supabase/supabase-js'
import fs from 'fs'
import path from 'path'

// Cargar .env manualmente sin depender de dotenv
const envPath = path.resolve(process.cwd(), '.env')
if (fs.existsSync(envPath)) {
  const envContent = fs.readFileSync(envPath, 'utf8')
  envContent.split('\n').forEach(line => {
    const parts = line.split('=')
    if (parts.length >= 2) {
      const key = parts[0].trim()
      const value = parts.slice(1).join('=').trim().replace(/^['"]|['"]$/g, '')
      if (key) {
        process.env[key] = value
      }
    }
  })
}

const supabaseUrl = process.env.VITE_SUPABASE_URL
const supabaseKey = process.env.VITE_SUPABASE_ANON_KEY

if (!supabaseUrl || !supabaseKey) {
  console.error('Faltan credenciales de Supabase en el archivo .env')
  console.log('supabaseUrl:', supabaseUrl)
  console.log('supabaseKey:', supabaseKey ? 'Encontrado' : 'No encontrado')
  process.exit(1)
}

const supabase = createClient(supabaseUrl, supabaseKey)

const serieA_teams = [
  { nombre: 'Sociedad Deportiva Aucas', nombre_comercial: 'Aucas', ruc: '1790000000001', email_oficial: 'info@aucas.ec', ciudad: 'Quito', provincia: 'Pichincha', colores: 'Amarillo y Rojo', serie: 'A' },
  { nombre: 'Barcelona Sporting Club', nombre_comercial: 'Barcelona SC', ruc: '0990000000001', email_oficial: 'info@barcelonasc.com.ec', ciudad: 'Guayaquil', provincia: 'Guayas', colores: 'Amarillo y Negro', serie: 'A' },
  { nombre: 'Cumbayá Fútbol Club', nombre_comercial: 'Cumbayá FC', ruc: '1790000000002', email_oficial: 'info@cumbayafc.com', ciudad: 'Quito', provincia: 'Pichincha', colores: 'Blanco y Celeste', serie: 'A' },
  { nombre: 'Delfín Sporting Club', nombre_comercial: 'Delfín SC', ruc: '1390000000001', email_oficial: 'info@delfinsc.com', ciudad: 'Manta', provincia: 'Manabí', colores: 'Azul y Amarillo', serie: 'A' },
  { nombre: 'Club Deportivo Cuenca', nombre_comercial: 'Deportivo Cuenca', ruc: '0190000000001', email_oficial: 'info@deportivocuenca.com', ciudad: 'Cuenca', provincia: 'Azuay', colores: 'Rojo y Negro', serie: 'A' },
  { nombre: 'Club Deportivo El Nacional', nombre_comercial: 'El Nacional', ruc: '1790000000003', email_oficial: 'info@elnacional.ec', ciudad: 'Quito', provincia: 'Pichincha', colores: 'Rojo, Azul y Celeste', serie: 'A' },
  { nombre: 'Club Sport Emelec', nombre_comercial: 'Emelec', ruc: '0990000000002', email_oficial: 'info@emelec.com.ec', ciudad: 'Guayaquil', provincia: 'Guayas', colores: 'Azul y Plomo', serie: 'A' },
  { nombre: 'Imbabura Sporting Club', nombre_comercial: 'Imbabura SC', ruc: '1090000000001', email_oficial: 'info@imbaburasc.com', ciudad: 'Ibarra', provincia: 'Imbabura', colores: 'Azul y Blanco', serie: 'A' },
  { nombre: 'Club Deportivo Independiente del Valle', nombre_comercial: 'Independiente del Valle', ruc: '1790000000004', email_oficial: 'info@idv.com.ec', ciudad: 'Sangolquí', provincia: 'Pichincha', colores: 'Negro y Azul', serie: 'A' },
  { nombre: 'Liga Deportiva Universitaria', nombre_comercial: 'LDU Quito', ruc: '1790000000005', email_oficial: 'info@ldu.com.ec', ciudad: 'Quito', provincia: 'Pichincha', colores: 'Blanco y Rojo', serie: 'A' },
  { nombre: 'Libertad Fútbol Club', nombre_comercial: 'Libertad FC', ruc: '1190000000001', email_oficial: 'info@libertadfc.com', ciudad: 'Loja', provincia: 'Loja', colores: 'Naranja y Blanco', serie: 'A' },
  { nombre: 'Club Social y Deportivo Macará', nombre_comercial: 'Macará', ruc: '1890000000001', email_oficial: 'info@macara.ec', ciudad: 'Ambato', provincia: 'Tungurahua', colores: 'Celeste y Blanco', serie: 'A' },
  { nombre: 'Mushuc Runa Sporting Club', nombre_comercial: 'Mushuc Runa', ruc: '1890000000002', email_oficial: 'info@mushucruna.com', ciudad: 'Ambato', provincia: 'Tungurahua', colores: 'Verde y Rojo', serie: 'A' },
  { nombre: 'Orense Sporting Club', nombre_comercial: 'Orense SC', ruc: '0790000000001', email_oficial: 'info@orense.com', ciudad: 'Machala', provincia: 'El Oro', colores: 'Verde y Blanco', serie: 'A' },
  { nombre: 'Club Técnico Universitario', nombre_comercial: 'Técnico Universitario', ruc: '1890000000003', email_oficial: 'info@tecnicouniversitario.com', ciudad: 'Ambato', provincia: 'Tungurahua', colores: 'Rojo y Blanco', serie: 'A' },
  { nombre: 'Club Deportivo Universidad Católica', nombre_comercial: 'Universidad Católica', ruc: '1790000000006', email_oficial: 'info@ucatolica.com', ciudad: 'Quito', provincia: 'Pichincha', colores: 'Celeste y Blanco', serie: 'A' }
]

const serieB_teams = [
  { nombre: 'Cuniburo Fútbol Club', nombre_comercial: 'Cuniburo FC', ruc: '1790000000021', email_oficial: 'info@cuniburofc.com', ciudad: 'Quito', provincia: 'Pichincha', colores: 'Verde y Blanco', serie: 'B' },
  { nombre: 'Manta Fútbol Club', nombre_comercial: 'Manta FC', ruc: '1390000000022', email_oficial: 'info@mantafc.com', ciudad: 'Manta', provincia: 'Manabí', colores: 'Azul y Celeste', serie: 'B' },
  { nombre: 'Guayaquil City Fútbol Club', nombre_comercial: 'Guayaquil City', ruc: '0990000000023', email_oficial: 'info@guayaquilcity.com', ciudad: 'Guayaquil', provincia: 'Guayas', colores: 'Celeste y Blanco', serie: 'B' },
  { nombre: 'Chacaritas Fútbol Club', nombre_comercial: 'Chacaritas FC', ruc: '1890000000024', email_oficial: 'info@chacaritasfc.com', ciudad: 'Pelileo', provincia: 'Tungurahua', colores: 'Azul y Amarillo', serie: 'B' },
  { nombre: 'Club Leones del Norte', nombre_comercial: 'Leones del Norte', ruc: '1090000000025', email_oficial: 'info@leonesdelnorte.com', ciudad: 'Ibarra', provincia: 'Imbabura', colores: 'Amarillo y Rojo', serie: 'B' },
  { nombre: 'San Antonio Fútbol Club', nombre_comercial: 'San Antonio FC', ruc: '1090000000026', email_oficial: 'info@sanantoniofc.com', ciudad: 'Ibarra', provincia: 'Imbabura', colores: 'Rojo y Azul', serie: 'B' },
  { nombre: 'Gualaceo Sporting Club', nombre_comercial: 'Gualaceo SC', ruc: '0190000000027', email_oficial: 'info@gualaceosc.com', ciudad: 'Gualaceo', provincia: 'Azuay', colores: 'Amarillo y Verde', serie: 'B' },
  { nombre: 'Club Deportivo Independiente Juniors', nombre_comercial: 'Independiente Juniors', ruc: '1790000000028', email_oficial: 'info@idjuniors.com', ciudad: 'Sangolquí', provincia: 'Pichincha', colores: 'Negro y Azul', es_filial: true, serie: 'B' },
  { nombre: 'Club Deportivo Vargas Torres', nombre_comercial: 'Vargas Torres', ruc: '0890000000029', email_oficial: 'info@vargastorres.com', ciudad: 'Esmeraldas', provincia: 'Esmeraldas', colores: 'Blanco y Verde', serie: 'B' },
  { nombre: 'Asociación Deportiva 9 de Octubre', nombre_comercial: '9 de Octubre', ruc: '0990000000030', email_oficial: 'info@9deoctubre.com', ciudad: 'Guayaquil', provincia: 'Guayas', colores: 'Celeste y Blanco', serie: 'B' }
]

async function cleanAndSeed() {
  console.log('Iniciando limpieza y seeding de clubes...')

  // 1. Obtener todos los clubes actuales
  const { data: dbClubs, error: fetchErr } = await supabase.from('clubes').select('*')
  if (fetchErr) {
    console.error('Error al obtener clubes:', fetchErr)
    return
  }

  const allTargetNames = [
    ...serieA_teams.map(t => t.nombre_comercial.toLowerCase()),
    ...serieB_teams.map(t => t.nombre_comercial.toLowerCase())
  ]

  // 2. Eliminar clubes que no estén en la lista oficial
  for (const dbClub of dbClubs || []) {
    const isTarget = allTargetNames.includes(dbClub.nombre_comercial.toLowerCase())
    if (!isTarget) {
      console.log(`Eliminando club no listado o extra: ${dbClub.nombre_comercial}`)
      const { error: delErr } = await supabase.from('clubes').delete().eq('id', dbClub.id)
      if (delErr) console.error(`Error al borrar ${dbClub.nombre_comercial}:`, delErr.message)
    }
  }

  // Volver a obtener lista de clubes en DB después del borrado
  const { data: currentDbClubs } = await supabase.from('clubes').select('*')
  const dbClubsMap = new Map((currentDbClubs || []).map(c => [c.nombre_comercial.toLowerCase(), c]))

  // 3. Procesar Serie A
  for (const team of serieA_teams) {
    const matched = dbClubsMap.get(team.nombre_comercial.toLowerCase())
    if (matched) {
      // Actualizar si ya existe para asegurar que es Serie A y tiene los datos limpios
      console.log(`Actualizando club de Serie A: ${team.nombre_comercial}`)
      const { error: updErr } = await supabase
        .from('clubes')
        .update({
          serie: 'A',
          nombre: team.nombre,
          ciudad: team.ciudad,
          provincia: team.provincia,
          colores: team.colores,
          es_filial: false,
          estado: 'habilitado'
        })
        .eq('id', matched.id)
      if (updErr) console.error(`Error al actualizar ${team.nombre_comercial}:`, updErr.message)
    } else {
      // Insertar nuevo club Serie A
      console.log(`Insertando nuevo club de Serie A: ${team.nombre_comercial}`)
      const { error: insErr } = await supabase
        .from('clubes')
        .insert({
          ...team,
          es_filial: false,
          estado: 'habilitado',
          deuda_multas: 0
        })
      if (insErr) console.error(`Error al insertar ${team.nombre_comercial}:`, insErr.message)
    }
  }

  // 4. Procesar Serie B
  for (const team of serieB_teams) {
    const matched = dbClubsMap.get(team.nombre_comercial.toLowerCase())
    if (matched) {
      // Actualizar si ya existe para asegurar que es Serie B y tiene los datos limpios
      console.log(`Actualizando club de Serie B: ${team.nombre_comercial}`)
      const { error: updErr } = await supabase
        .from('clubes')
        .update({
          serie: 'B',
          nombre: team.nombre,
          ciudad: team.ciudad,
          provincia: team.provincia,
          colores: team.colores,
          es_filial: team.es_filial || false,
          estado: 'habilitado'
        })
        .eq('id', matched.id)
      if (updErr) console.error(`Error al actualizar ${team.nombre_comercial}:`, updErr.message)
    } else {
      // Insertar nuevo club Serie B
      console.log(`Insertando nuevo club de Serie B: ${team.nombre_comercial}`)
      const { error: insErr } = await supabase
        .from('clubes')
        .insert({
          ...team,
          es_filial: team.es_filial || false,
          estado: 'habilitado',
          deuda_multas: 0
        })
      if (insErr) console.error(`Error al insertar ${team.nombre_comercial}:`, insErr.message)
    }
  }

  console.log('Proceso de seeding y limpieza finalizado con éxito.')
}

cleanAndSeed()
