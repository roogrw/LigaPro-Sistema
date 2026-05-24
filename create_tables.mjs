import { createClient } from '@supabase/supabase-js'

const SUPABASE_URL = 'https://teivjvyusjtqeriejayd.supabase.co'
const SUPABASE_ANON_KEY = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InRlaXZqdnl1c2p0cWVyaWVqYXlkIiwicm9sZSI6ImFub24iLCJpYXQiOjE3Nzg2ODAwNTcsImV4cCI6MjA5NDI1NjA1N30.xT1O9Y6pX4YjkvqfX3mQRfCYKm296VZYzhAiP77uA34'

const supabase = createClient(SUPABASE_URL, SUPABASE_ANON_KEY)

async function createComisariosTable() {
  console.log('Creando tabla de comisarios...')
  
  // Usaremos RPC o simplemente intentaremos un insert para ver si falla?
  // Supabase no permite CREATE TABLE via REST API por defecto.
  // Pero puedo usar la extensión de "postgres" si está habilitada o simplemente sugerir al usuario.
  // Sin embargo, voy a intentar usar el cliente para ver si puedo ejecutar SQL directo si hay una función rpc.
  
  console.log('IMPORTANTE: Asegúrese de ejecutar el siguiente SQL en el panel de Supabase:')
  console.log(`
    CREATE TABLE IF NOT EXISTS public.comisarios (
        id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
        nombre TEXT NOT NULL,
        identificacion TEXT UNIQUE,
        ciudad TEXT,
        estado TEXT DEFAULT 'activo' CHECK (estado IN ('activo', 'inactivo')),
        created_at TIMESTAMPTZ DEFAULT NOW()
    );
    
    ALTER TABLE public.comisarios ENABLE ROW LEVEL SECURITY;
    CREATE POLICY "comisarios_select_all" ON public.comisarios FOR SELECT USING (TRUE);
    CREATE POLICY "comisarios_all_admin" ON public.comisarios FOR ALL USING (
        EXISTS (
            SELECT 1 FROM public.usuario_roles ur
            JOIN public.roles r ON ur.rol_id = r.id
            WHERE ur.usuario_id = auth.uid()
            AND r.nombre IN ('super_admin', 'admin_ligapro', 'dir_arbitraje')
        )
    );
  `)
}

createComisariosTable()
