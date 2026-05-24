# 🏆 LIGAPRO – Sistema de Automatización

Sistema web de automatización de la Liga Profesional de Fútbol del Ecuador. Construido con **React 18 + TypeScript + Vite + TailwindCSS + Supabase**.

---

## 📋 Requisitos Previos

1. **Node.js 18+** – [Descargar aquí](https://nodejs.org/en/download/)
2. **Cuenta Supabase** – Ya configurada (proyecto: `teivjvyusjtqeriejayd`)

---

## 🚀 Instalación y Ejecución Local

```bash
# 1. Instalar dependencias
npm install

# 2. Iniciar servidor de desarrollo
npm run dev

# La app se abrirá en http://localhost:3000
```

---

## 🗄️ Configurar Base de Datos Supabase

1. Ve a **https://supabase.com/dashboard/project/teivjvyusjtqeriejayd**
2. Clic en **SQL Editor**
3. Copia y ejecuta todo el contenido del archivo `supabase_schema.sql`
4. Verifica que las tablas se crearon en **Table Editor**

---

## 🔐 Configurar Google OAuth

Para habilitar el login con Google:

1. Ve al [Google Cloud Console](https://console.cloud.google.com)
2. Crea un proyecto o selecciona uno existente
3. Habilita **Google+ API** y **Google Identity**
4. Crea credenciales **OAuth 2.0** (tipo: Web application)
5. En **Authorized redirect URIs** agrega:
   ```
   https://teivjvyusjtqeriejayd.supabase.co/auth/v1/callback
   https://TU-DOMINIO.netlify.app/auth/callback  (después del deploy)
   http://localhost:3000/auth/callback  (para desarrollo local)
   ```
6. Copia el **Client ID** y **Client Secret**
7. En Supabase → **Authentication → Providers → Google**:
   - Pega el Client ID y Client Secret
   - Guarda los cambios

---

## 🌐 Deploy en Netlify

```bash
# 1. Build de producción
npm run build

# 2. La carpeta 'dist' es la que subirás a Netlify
```

### Opción A: Drag & Drop (más fácil)
1. Ejecuta `npm run build`
2. Ve a [netlify.com/drop](https://app.netlify.com/drop)
3. Arrastra la carpeta `dist` al navegador

### Opción B: GitHub + Netlify
1. Sube el proyecto a GitHub
2. En Netlify: **Add new site → Import from Git**
3. Selecciona tu repositorio
4. En **Build settings**:
   - Build command: `npm run build`
   - Publish directory: `dist`
5. En **Environment variables** agrega:
   ```
   VITE_SUPABASE_URL = https://teivjvyusjtqeriejayd.supabase.co
   VITE_SUPABASE_ANON_KEY = tu_anon_key_aqui
   ```

---

## 📁 Estructura del Proyecto

```
ProyectoLigaPro/
├── src/
│   ├── components/
│   │   ├── layout/          # Sidebar, Header, Footer, MainLayout
│   │   └── ui/              # LoadingScreen y componentes reutilizables
│   ├── lib/
│   │   ├── supabase.ts      # Cliente de Supabase
│   │   ├── types.ts         # Tipos TypeScript globales
│   │   └── database.types.ts # Tipos de la BD
│   ├── pages/
│   │   ├── Login.tsx
│   │   ├── Dashboard.tsx
│   │   ├── clubes/          # Módulo: Clubes
│   │   ├── competiciones/   # Módulo: Competiciones
│   │   ├── programaciones/  # Módulo: Programaciones
│   │   ├── partidos/        # Módulo: Partidos y Planillas
│   │   ├── jugadores/       # Módulo: Jugadores
│   │   ├── arbitros/        # Módulo: Árbitros y Oficiales
│   │   ├── tablas/          # Módulo: Tablas de Posiciones
│   │   ├── disciplina/      # Módulo: Disciplina (tarjetas, multas)
│   │   ├── indumentaria/    # Módulo: Indumentaria y Parches
│   │   ├── escenarios/      # Módulo: Estadios
│   │   ├── salud/           # Módulo: Salud y Dopaje
│   │   ├── var/             # Módulo: VAR
│   │   ├── seguridad/       # Módulo: Seguridad
│   │   ├── medios/          # Módulo: Medios de Comunicación
│   │   ├── marketing/       # Módulo: Marketing y Patrocinio
│   │   ├── reportes/        # Módulo: Reportes y Estadísticas
│   │   └── admin/           # Módulo: Administración
│   ├── store/
│   │   └── authStore.ts     # Estado global de autenticación (Zustand)
│   ├── App.tsx              # Router principal
│   └── main.tsx             # Punto de entrada
├── supabase_schema.sql      # Schema completo de la BD
├── netlify.toml             # Configuración de Netlify
└── .env                     # Variables de entorno (no subir a Git)
```

---

## 🎨 Diseño

- **Colores LIGAPRO**: Azul marino `#0A1628` + Amarillo `#FFD700` + Blanco
- **Tipografía**: Inter (Google Fonts)
- **Layout**: Dashboard con sidebar colapsable + header + footer
- **Responsive**: Funciona en escritorio, tablet y móvil

---

## 📊 Módulos Implementados

| Módulo | Estado |
|--------|--------|
| Autenticación (Google OAuth) | ✅ |
| Dashboard con KPIs | ✅ |
| Clubes (CRUD) | ✅ |
| Competiciones Serie A y B | ✅ |
| Programaciones (Fixture) | ✅ |
| Partidos + Planilla Digital | ✅ |
| Jugadores + Control de Tarjetas | ✅ |
| Árbitros y Oficiales | ✅ |
| Tabla de Posiciones (Fase 1, 2, Acumulada, Serie B) | ✅ |
| Disciplina (Tarjetas, Multas, Suspensiones) | ✅ |
| Indumentaria (Uniformes, Parches) | ✅ |
| Escenarios Deportivos (Estadios) | ✅ |
| Salud y Dopaje | ✅ |
| VAR (Infraestructura) | ✅ |
| Seguridad (Planes) | ✅ |
| Medios de Comunicación | ✅ |
| Marketing y Patrocinio | ✅ |
| Reportes y Estadísticas (PDF/Excel) | ✅ |
| Administración (Usuarios, Roles) | ✅ |

---

## 🔒 Variables de Entorno

Crea un archivo `.env` con:

```env
VITE_SUPABASE_URL=https://teivjvyusjtqeriejayd.supabase.co
VITE_SUPABASE_ANON_KEY=tu_anon_key_aqui
```

**NUNCA subas el `.env` a GitHub.** Ya está en `.gitignore`.

---

*Sistema basado en el Reglamento de Competiciones LIGAPRO – Versión Julio 2023*
*Versión 1.0.0 – Mayo 2026*
