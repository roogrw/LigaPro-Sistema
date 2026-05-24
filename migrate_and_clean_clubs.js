import { createClient } from '@supabase/supabase-js'
import fs from 'fs'
import path from 'path'

// Cargar .env manualmente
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
  process.exit(1)
}

const supabase = createClient(supabaseUrl, supabaseKey)

const mappings = [
  // Duplicados de Serie A a sus correctas IDs
  { fromId: '199c3b63-2cc1-4cca-8f0c-4a3f0b1989af', toId: '00000000-0000-4000-a000-000000000005', label: 'Deportivo Cuenca' },
  { fromId: 'c3c9eef3-5f60-426f-9ae8-96c85ea381a4', toId: '00000000-0000-4000-a000-000000000012', label: 'Macará' },
  { fromId: '864c2818-497b-46da-822d-73b855813dd8', toId: '00000000-0000-4000-a000-000000000013', label: 'Mushuc Runa' },
  { fromId: '5bb21677-4193-4d33-9721-cfd5793e1f74', toId: '00000000-0000-4000-a000-000000000014', label: 'Orense SC' },
  { fromId: 'a6959ed2-fd9d-42da-8c87-aac452d76340', toId: '00000000-0000-4000-a000-000000000015', label: 'Técnico Universitario' },

  // Equipos obsoletos a equipos de Serie B válidos
  { fromId: 'a8885da2-e49d-4c57-97ee-b772285c2bf6', toId: 'cdb7243b-8e5c-4331-aec6-b6c23f7f2632', label: 'Olmedo -> Guayaquil City' },
  { fromId: '5d763742-17d4-4aa2-abe2-120b6b2bb9e4', toId: '8ef1f081-14e8-4c38-bef9-e51fe79a04d8', label: 'Guayaquil FC -> Manta FC' },
  { fromId: '4c0be321-98e3-4a66-842d-59595c75460c', toId: '5c5bf238-3935-4fec-b7aa-0d12333c627e', label: 'Portoviejo -> Chacaritas FC' }
]

async function runMigration() {
  console.log('--- Iniciando migración de claves foráneas de clubes ---')

  for (const { fromId, toId, label } of mappings) {
    console.log(`\nProcesando mapeo: ${label} (${fromId} -> ${toId})`)

    // 1. jugadores
    const { error: errJug } = await supabase.from('jugadores').update({ club_id: toId }).eq('club_id', fromId)
    if (errJug) console.error('Error en jugadores:', errJug.message)
    else console.log('  Jugadores migrados')

    // 2. cuerpo_tecnico
    const { error: errCuerpo } = await supabase.from('cuerpo_tecnico').update({ club_id: toId }).eq('club_id', fromId)
    if (errCuerpo) console.error('Error en cuerpo_tecnico:', errCuerpo.message)
    else console.log('  Cuerpo técnico migrado')

    // 3. estadios
    const { error: errEst } = await supabase.from('estadios').update({ club_id: toId }).eq('club_id', fromId)
    if (errEst) console.error('Error en estadios:', errEst.message)
    else console.log('  Estadios migrados')

    // 4. partidos local
    const { error: errPartL } = await supabase.from('partidos').update({ club_local_id: toId }).eq('club_local_id', fromId)
    if (errPartL) console.error('Error en partidos local:', errPartL.message)
    else console.log('  Partidos local migrados')

    // 5. partidos visitante
    const { error: errPartV } = await supabase.from('partidos').update({ club_visitante_id: toId }).eq('club_visitante_id', fromId)
    if (errPartV) console.error('Error en partidos visitante:', errPartV.message)
    else console.log('  Partidos visitante migrados')

    // 6. planillas_juego
    const { error: errPlan } = await supabase.from('planillas_juego').update({ club_id: toId }).eq('club_id', fromId)
    if (errPlan) console.error('Error en planillas_juego:', errPlan.message)
    else console.log('  Planillas de juego migradas')

    // 7. goles
    const { error: errGoles } = await supabase.from('goles').update({ club_id: toId }).eq('club_id', fromId)
    if (errGoles) console.error('Error en goles:', errGoles.message)
    else console.log('  Goles migrados')

    // 8. sustituciones
    const { error: errSust } = await supabase.from('sustituciones').update({ club_id: toId }).eq('club_id', fromId)
    if (errSust) console.error('Error en sustituciones:', errSust.message)
    else console.log('  Sustituciones migradas')

    // 9. uniformes
    const { error: errUnif } = await supabase.from('uniformes').update({ club_id: toId }).eq('club_id', fromId)
    if (errUnif) console.error('Error en uniformes:', errUnif.message)
    else console.log('  Uniformes migrados')

    // 10. control_parches
    const { error: errParches } = await supabase.from('control_parches').update({ club_id: toId }).eq('club_id', fromId)
    if (errParches) console.error('Error en control_parches:', errParches.message)
    else console.log('  Control de parches migrado')

    // 11. usuarios
    const { error: errUsr } = await supabase.from('usuarios').update({ club_id: toId }).eq('club_id', fromId)
    if (errUsr) console.error('Error en usuarios:', errUsr.message)
    else console.log('  Usuarios migrados')

    // 12. usuario_roles
    const { error: errUsrRol } = await supabase.from('usuario_roles').update({ club_id: toId }).eq('club_id', fromId)
    if (errUsrRol) console.error('Error en usuario_roles:', errUsrRol.message)
    else console.log('  Usuario roles migrados')

    // 13. sanciones
    const { error: errSanc } = await supabase.from('sanciones').update({ entidad_id: toId }).eq('entidad_id', fromId).eq('tipo_entidad', 'club')
    if (errSanc) console.error('Error en sanciones:', errSanc.message)
    else console.log('  Sanciones migradas')
  }

  console.log('\n--- Eliminando los clubes antiguos/duplicados disasociados ---')
  for (const { fromId, label } of mappings) {
    console.log(`Eliminando: ${label} (ID: ${fromId})`)
    const { error: delErr } = await supabase.from('clubes').delete().eq('id', fromId)
    if (delErr) console.error(`Error al borrar ${label}:`, delErr.message)
    else console.log(`  ✅ ${label} eliminado.`)
  }

  console.log('\n--- Actualizando la serie y los datos de todos los clubes restantes ---')
  // Asegurar que los 16 equipos de Serie A y 10 de Serie B tengan la configuración correcta.
  // (Este paso limpia los campos en caso de que quedaran desalineados)

  const serieA_teams = [
    { nombre_comercial: 'Aucas', serie: 'A' },
    { nombre_comercial: 'Barcelona SC', serie: 'A' },
    { nombre_comercial: 'Cumbayá FC', serie: 'A' },
    { nombre_comercial: 'Delfín SC', serie: 'A' },
    { nombre_comercial: 'Deportivo Cuenca', serie: 'A' },
    { nombre_comercial: 'El Nacional', serie: 'A' },
    { nombre_comercial: 'Emelec', serie: 'A' },
    { nombre_comercial: 'Imbabura SC', serie: 'A' },
    { nombre_comercial: 'Independiente del Valle', serie: 'A' },
    { nombre_comercial: 'LDU Quito', serie: 'A' },
    { nombre_comercial: 'Libertad FC', serie: 'A' },
    { nombre_comercial: 'Macará', serie: 'A' },
    { nombre_comercial: 'Mushuc Runa', serie: 'A' },
    { nombre_comercial: 'Orense SC', serie: 'A' },
    { nombre_comercial: 'Técnico Universitario', serie: 'A' },
    { nombre_comercial: 'Universidad Católica', serie: 'A' }
  ]

  for (const team of serieA_teams) {
    const { error } = await supabase.from('clubes').update({ serie: 'A' }).eq('nombre_comercial', team.nombre_comercial)
    if (error) console.error(`Error en serie A para ${team.nombre_comercial}:`, error.message)
  }

  const { data: bClubs } = await supabase.from('clubes').select('id, nombre_comercial')
  console.log('\nCLUBES ACTUALES RESTANTES EN LA DB:')
  console.log(JSON.stringify(bClubs, null, 2))
}

runMigration()
