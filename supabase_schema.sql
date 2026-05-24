-- =====================================================
-- LIGAPRO Sistema de Automatización - Base de Datos
-- Ejecutar este SQL en el Editor de Supabase
-- Proyecto: teivjvyusjtqeriejayd
-- =====================================================

-- ===== EXTENSIONES =====
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- ===== TABLA: ROLES =====
CREATE TABLE IF NOT EXISTS public.roles (
    id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
    nombre TEXT UNIQUE NOT NULL,
    descripcion TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- ===== TABLA: USUARIOS =====
CREATE TABLE IF NOT EXISTS public.usuarios (
    id UUID PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
    email TEXT UNIQUE NOT NULL,
    nombre TEXT NOT NULL,
    foto_url TEXT,
    estado TEXT DEFAULT 'activo' CHECK (estado IN ('activo', 'suspendido', 'inactivo')),
    club_id UUID,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- ===== TABLA: USUARIO_ROLES =====
CREATE TABLE IF NOT EXISTS public.usuario_roles (
    id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
    usuario_id UUID NOT NULL REFERENCES public.usuarios(id) ON DELETE CASCADE,
    rol_id UUID NOT NULL REFERENCES public.roles(id) ON DELETE CASCADE,
    club_id UUID,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    UNIQUE(usuario_id, rol_id, club_id)
);

-- ===== TABLA: TEMPORADAS =====
CREATE TABLE IF NOT EXISTS public.temporadas (
    id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
    anio INTEGER NOT NULL,
    nombre TEXT NOT NULL,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NOT NULL,
    estado TEXT DEFAULT 'planificacion' CHECK (estado IN ('planificacion', 'activa', 'finalizada')),
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- ===== TABLA: CLUBES =====
CREATE TABLE IF NOT EXISTS public.clubes (
    id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
    nombre TEXT NOT NULL,
    nombre_comercial TEXT NOT NULL,
    ciudad TEXT NOT NULL,
    provincia TEXT NOT NULL,
    ruc TEXT UNIQUE,
    email_oficial TEXT NOT NULL,
    logo_url TEXT,
    colores TEXT,
    serie TEXT NOT NULL CHECK (serie IN ('A', 'B')),
    es_filial BOOLEAN DEFAULT FALSE,
    estado TEXT DEFAULT 'habilitado' CHECK (estado IN ('habilitado', 'suspendido', 'descalificado')),
    deuda_multas NUMERIC(10,2) DEFAULT 0,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- ===== TABLA: ESTADIOS =====
CREATE TABLE IF NOT EXISTS public.estadios (
    id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
    nombre TEXT NOT NULL,
    ciudad TEXT NOT NULL,
    capacidad INTEGER,
    tipo_cesped TEXT DEFAULT 'natural' CHECK (tipo_cesped IN ('natural', 'artificial')),
    certificado_fifa TEXT,
    certificado_fifa_vence DATE,
    certificado_var BOOLEAN DEFAULT FALSE,
    estado_calificacion TEXT DEFAULT 'calificado' CHECK (estado_calificacion IN ('calificado', 'condicionado', 'suspendido', 'descalificado')),
    club_id UUID REFERENCES public.clubes(id),
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- ===== TABLA: COMPETICIONES =====
CREATE TABLE IF NOT EXISTS public.competiciones (
    id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
    temporada_id UUID NOT NULL REFERENCES public.temporadas(id),
    serie TEXT NOT NULL CHECK (serie IN ('A', 'B')),
    num_equipos INTEGER NOT NULL DEFAULT 16,
    estado TEXT DEFAULT 'planificacion' CHECK (estado IN ('planificacion', 'activa', 'finalizada')),
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- ===== TABLA: FASES =====
CREATE TABLE IF NOT EXISTS public.fases (
    id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
    competicion_id UUID NOT NULL REFERENCES public.competiciones(id),
    nombre TEXT NOT NULL CHECK (nombre IN ('FASE UNO', 'FASE DOS', 'FASE FINAL')),
    orden INTEGER NOT NULL,
    fecha_inicio DATE,
    fecha_fin DATE,
    estado TEXT DEFAULT 'pendiente' CHECK (estado IN ('pendiente', 'activa', 'finalizada')),
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- ===== TABLA: JUGADORES =====
CREATE TABLE IF NOT EXISTS public.jugadores (
    id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
    club_id UUID NOT NULL REFERENCES public.clubes(id),
    nombre TEXT NOT NULL,
    fecha_nacimiento DATE,
    nacionalidad TEXT,
    cedula_pasaporte TEXT,
    foto_url TEXT,
    posicion TEXT,
    numero_camiseta INTEGER CHECK (numero_camiseta >= 1 AND numero_camiseta <= 99),
    estado TEXT DEFAULT 'habilitado' CHECK (estado IN ('habilitado', 'suspendido', 'inhabilitado', 'lesionado')),
    tarjetas_amarillas_fase INTEGER DEFAULT 0,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- ===== TABLA: CUERPO_TECNICO =====
CREATE TABLE IF NOT EXISTS public.cuerpo_tecnico (
    id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
    club_id UUID NOT NULL REFERENCES public.clubes(id),
    nombre TEXT NOT NULL,
    rol TEXT NOT NULL, -- director_tecnico, asistente, preparador_fisico, medico, kinesiologo, otro
    estado TEXT DEFAULT 'activo' CHECK (estado IN ('activo', 'inactivo')),
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- ===== TABLA: ARBITROS =====
CREATE TABLE IF NOT EXISTS public.arbitros (
    id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
    nombre TEXT NOT NULL,
    licencia_fef TEXT UNIQUE,
    categoria TEXT,
    estado TEXT DEFAULT 'activo' CHECK (estado IN ('activo', 'inactivo')),
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- ===== TABLA: PARTIDOS =====
CREATE TABLE IF NOT EXISTS public.partidos (
    id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
    fase_id UUID NOT NULL REFERENCES public.fases(id),
    club_local_id UUID NOT NULL REFERENCES public.clubes(id),
    club_visitante_id UUID NOT NULL REFERENCES public.clubes(id),
    estadio_id UUID REFERENCES public.estadios(id),
    fecha_hora TIMESTAMPTZ NOT NULL,
    numero_jornada INTEGER,
    estado TEXT DEFAULT 'programado' CHECK (estado IN ('programado', 'en_curso', 'finalizado', 'suspendido', 'postergado', 'cancelado')),
    goles_local INTEGER,
    goles_visitante INTEGER,
    minuto_suspension INTEGER,
    horario_unificado BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- ===== TABLA: DESIGNACIONES_ARBITROS =====
CREATE TABLE IF NOT EXISTS public.designaciones_arbitros (
    id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
    partido_id UUID NOT NULL REFERENCES public.partidos(id),
    arbitro_id UUID NOT NULL REFERENCES public.arbitros(id),
    rol TEXT NOT NULL, -- principal, asistente_1, asistente_2, cuarto, var, avar
    estado TEXT DEFAULT 'asignado' CHECK (estado IN ('asignado', 'confirmado', 'ausente')),
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- ===== TABLA: PLANILLAS_JUEGO =====
CREATE TABLE IF NOT EXISTS public.planillas_juego (
    id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
    partido_id UUID NOT NULL REFERENCES public.partidos(id),
    club_id UUID NOT NULL REFERENCES public.clubes(id),
    firmado_por TEXT, -- nombre del Director Técnico
    enviada_en TIMESTAMPTZ,
    estado TEXT DEFAULT 'borrador' CHECK (estado IN ('borrador', 'enviada', 'confirmada')),
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- ===== TABLA: PLANILLA_JUGADORES =====
CREATE TABLE IF NOT EXISTS public.planilla_jugadores (
    id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
    planilla_id UUID NOT NULL REFERENCES public.planillas_juego(id),
    jugador_id UUID NOT NULL REFERENCES public.jugadores(id),
    tipo TEXT NOT NULL CHECK (tipo IN ('titular', 'suplente')),
    identificado BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- ===== TABLA: GOLES =====
CREATE TABLE IF NOT EXISTS public.goles (
    id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
    partido_id UUID NOT NULL REFERENCES public.partidos(id),
    jugador_id UUID NOT NULL REFERENCES public.jugadores(id),
    club_id UUID NOT NULL REFERENCES public.clubes(id),
    minuto INTEGER NOT NULL,
    tipo TEXT DEFAULT 'normal' CHECK (tipo IN ('normal', 'penalti', 'autogol', 'cabeza')),
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- ===== TABLA: TARJETAS =====
CREATE TABLE IF NOT EXISTS public.tarjetas (
    id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
    partido_id UUID NOT NULL REFERENCES public.partidos(id),
    jugador_id UUID NOT NULL REFERENCES public.jugadores(id),
    tipo TEXT NOT NULL CHECK (tipo IN ('amarilla', 'roja', 'roja_doble_amarilla')),
    minuto INTEGER NOT NULL,
    multa_usd NUMERIC(10,2) DEFAULT 0,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- ===== TABLA: SUSTITUCIONES =====
CREATE TABLE IF NOT EXISTS public.sustituciones (
    id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
    partido_id UUID NOT NULL REFERENCES public.partidos(id),
    jugador_sale_id UUID NOT NULL REFERENCES public.jugadores(id),
    jugador_entra_id UUID NOT NULL REFERENCES public.jugadores(id),
    club_id UUID NOT NULL REFERENCES public.clubes(id),
    minuto INTEGER NOT NULL,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- ===== TABLA: SANCIONES =====
CREATE TABLE IF NOT EXISTS public.sanciones (
    id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
    tipo_entidad TEXT NOT NULL CHECK (tipo_entidad IN ('club', 'jugador', 'arbitro')),
    entidad_id UUID NOT NULL,
    tipo TEXT NOT NULL,
    descripcion TEXT,
    monto_usd NUMERIC(10,2),
    partidos_suspension INTEGER,
    estado TEXT DEFAULT 'pendiente' CHECK (estado IN ('pendiente', 'pagado', 'en_recurso', 'anulado')),
    articulo_reglamentario TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- ===== TABLA: UNIFORMES =====
CREATE TABLE IF NOT EXISTS public.uniformes (
    id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
    club_id UUID NOT NULL REFERENCES public.clubes(id),
    tipo TEXT NOT NULL CHECK (tipo IN ('principal', 'alterno_1', 'alterno_2')),
    descripcion_colores TEXT,
    foto_url TEXT,
    estado TEXT DEFAULT 'aprobado' CHECK (estado IN ('pendiente', 'aprobado', 'rechazado')),
    fecha_aprobacion DATE,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- ===== TABLA: CONTROL_PARCHES =====
CREATE TABLE IF NOT EXISTS public.control_parches (
    id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
    club_id UUID NOT NULL REFERENCES public.clubes(id),
    temporada_id UUID NOT NULL REFERENCES public.temporadas(id),
    parches_asignados INTEGER DEFAULT 400,
    parches_usados INTEGER DEFAULT 0,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- ===== TABLA: DOPAJE_CONTROLES =====
CREATE TABLE IF NOT EXISTS public.dopaje_controles (
    id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
    partido_id UUID NOT NULL REFERENCES public.partidos(id),
    jugador_id UUID NOT NULL REFERENCES public.jugadores(id),
    resultado TEXT CHECK (resultado IN ('negativo', 'positivo', 'sospechoso', 'pendiente')),
    oficial_id TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- ===== TABLA: INCIDENTES_SEGURIDAD =====
CREATE TABLE IF NOT EXISTS public.incidentes_seguridad (
    id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
    partido_id UUID NOT NULL REFERENCES public.partidos(id),
    tipo TEXT NOT NULL, -- invasion, objetos, bengalas, agresion
    minuto INTEGER,
    sector_estadio TEXT,
    descripcion TEXT,
    accion_tomada TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- ===== TABLA: ACREDITACIONES =====
CREATE TABLE IF NOT EXISTS public.acreditaciones (
    id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
    nombre TEXT NOT NULL,
    tipo TEXT NOT NULL, -- arbitro, prensa, oficial, club, medico
    entidad TEXT,
    partido_id UUID REFERENCES public.partidos(id),
    qr_code TEXT,
    estado TEXT DEFAULT 'activa' CHECK (estado IN ('activa', 'revocada', 'expirada')),
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- ===== TABLA: NOTIFICACIONES =====
CREATE TABLE IF NOT EXISTS public.notificaciones (
    id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
    usuario_id UUID NOT NULL REFERENCES public.usuarios(id) ON DELETE CASCADE,
    titulo TEXT NOT NULL,
    mensaje TEXT NOT NULL,
    tipo TEXT DEFAULT 'info' CHECK (tipo IN ('info', 'warning', 'success', 'error')),
    leida BOOLEAN DEFAULT FALSE,
    enlace TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- ===== TABLA: AUDIT_LOG =====
CREATE TABLE IF NOT EXISTS public.audit_log (
    id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
    usuario_id UUID NOT NULL,
    accion TEXT NOT NULL,
    modulo TEXT NOT NULL,
    datos_anteriores JSONB,
    datos_nuevos JSONB,
    ip TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- =====================================================
-- DATOS SEED: Roles del Sistema
-- =====================================================
INSERT INTO public.roles (nombre, descripcion) VALUES
('super_admin', 'Super Administrador – Acceso total al sistema'),
('admin_ligapro', 'Administrador LIGAPRO – Acceso completo operativo'),
('dir_competiciones', 'Director de Competiciones – Gestión de programaciones y resultados'),
('dir_escenarios', 'Director de Escenarios – Gestión de estadios'),
('dir_arbitraje', 'Director de Arbitraje – Gestión de árbitros y VAR'),
('comisario', 'Comisario de Juego – Control operativo de partidos'),
('delegado_seguridad', 'Delegado de Seguridad – Seguridad en estadios'),
('oficial_patrocinio', 'Oficial de Patrocinio – Control de indumentaria'),
('delegado_club', 'Delegado de Club – Representante de club'),
('director_tecnico', 'Director Técnico – Firma de planillas'),
('arbitro', 'Árbitro – Gestión de designaciones y actas'),
('medico_club', 'Médico de Club – Información médica'),
('oficial_var', 'Oficial VAR – Sistema de video arbitraje'),
('medios', 'Medios de Comunicación – Acceso a información pública'),
('publico', 'Público – Acceso de solo lectura')
ON CONFLICT (nombre) DO NOTHING;

-- =====================================================
-- DATOS SEED: Temporada 2026
-- =====================================================
INSERT INTO public.temporadas (anio, nombre, fecha_inicio, fecha_fin, estado) VALUES
(2026, 'Temporada 2026', '2026-01-15', '2026-10-31', 'activa')
ON CONFLICT DO NOTHING;

-- =====================================================
-- ROW LEVEL SECURITY (RLS)
-- =====================================================
ALTER TABLE public.usuarios ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.clubes ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.jugadores ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.partidos ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.sanciones ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.notificaciones ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.audit_log ENABLE ROW LEVEL SECURITY;

-- Política: Usuarios pueden ver su propio perfil
CREATE POLICY "usuarios_select_own" ON public.usuarios
    FOR SELECT USING (auth.uid() = id);

-- Política: Admins ven todos los usuarios
CREATE POLICY "usuarios_select_admin" ON public.usuarios
    FOR SELECT USING (
        EXISTS (
            SELECT 1 FROM public.usuario_roles ur
            JOIN public.roles r ON ur.rol_id = r.id
            WHERE ur.usuario_id = auth.uid()
            AND r.nombre IN ('super_admin', 'admin_ligapro')
        )
    );

-- Política: Clubes son públicos para lectura
CREATE POLICY "clubes_select_all" ON public.clubes
    FOR SELECT USING (TRUE);

-- Política: Solo admins pueden modificar clubes
CREATE POLICY "clubes_modify_admin" ON public.clubes
    FOR ALL USING (
        EXISTS (
            SELECT 1 FROM public.usuario_roles ur
            JOIN public.roles r ON ur.rol_id = r.id
            WHERE ur.usuario_id = auth.uid()
            AND r.nombre IN ('super_admin', 'admin_ligapro', 'dir_competiciones')
        )
    );

-- Política: Partidos son públicos para lectura
CREATE POLICY "partidos_select_all" ON public.partidos
    FOR SELECT USING (TRUE);

-- Política: Notificaciones propias
CREATE POLICY "notificaciones_own" ON public.notificaciones
    FOR SELECT USING (auth.uid() = usuario_id);

-- Política: Sanciones públicas para lectura básica
CREATE POLICY "sanciones_select" ON public.sanciones
    FOR SELECT USING (TRUE);

-- =====================================================
-- TRIGGER: Auto-actualizar updated_at
-- =====================================================
CREATE OR REPLACE FUNCTION public.handle_updated_at()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER update_usuarios_updated_at
    BEFORE UPDATE ON public.usuarios
    FOR EACH ROW EXECUTE FUNCTION public.handle_updated_at();

CREATE TRIGGER update_clubes_updated_at
    BEFORE UPDATE ON public.clubes
    FOR EACH ROW EXECUTE FUNCTION public.handle_updated_at();

CREATE TRIGGER update_partidos_updated_at
    BEFORE UPDATE ON public.partidos
    FOR EACH ROW EXECUTE FUNCTION public.handle_updated_at();

-- =====================================================
-- FUNCIÓN: Auto-crear perfil de usuario al registrarse
-- =====================================================
CREATE OR REPLACE FUNCTION public.handle_new_user()
RETURNS TRIGGER AS $$
BEGIN
    INSERT INTO public.usuarios (id, email, nombre, foto_url)
    VALUES (
        NEW.id,
        NEW.email,
        COALESCE(NEW.raw_user_meta_data->>'full_name', NEW.email),
        NEW.raw_user_meta_data->>'avatar_url'
    )
    ON CONFLICT (id) DO NOTHING;

    -- ASIGNACIÓN AUTOMÁTICA DE ADMIN PARA DESARROLLO
    INSERT INTO public.usuario_roles (usuario_id, rol_id)
    SELECT NEW.id, id FROM public.roles WHERE nombre = 'super_admin'
    ON CONFLICT DO NOTHING;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

-- Trigger para auto-crear usuario al hacer OAuth
DROP TRIGGER IF EXISTS on_auth_user_created ON auth.users;
CREATE TRIGGER on_auth_user_created
    AFTER INSERT ON auth.users
    FOR EACH ROW EXECUTE FUNCTION public.handle_new_user();

INSERT INTO public.usuario_roles (usuario_id, rol_id) SELECT id, (SELECT id FROM public.roles WHERE nombre = 'super_admin') FROM public.usuarios ON CONFLICT DO NOTHING;
