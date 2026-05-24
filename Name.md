# Especificación de Requisitos del Sistema (SRS)
## Sistema de Automatización de la Liga Profesional de Fútbol del Ecuador (LIGAPRO)

---

| Campo               | Detalle                                              |
|---------------------|------------------------------------------------------|
| **Versión**         | 1.0.0                                                |
| **Fecha**           | Mayo 2026                                            |
| **Estado**          | Borrador                                             |
| **Clasificación**   | Confidencial                                         |
| **Basado en**       | Reglamento de Competiciones LIGAPRO – Julio 2023     |

---

## Tabla de Contenidos

1. [Introducción](#1-introducción)
2. [Descripción General del Sistema](#2-descripción-general-del-sistema)
3. [Arquitectura de la Interfaz de Usuario](#3-arquitectura-de-la-interfaz-de-usuario)
4. [Autenticación y Control de Acceso](#4-autenticación-y-control-de-acceso)
5. [Módulos del Sistema y Requisitos Funcionales](#5-módulos-del-sistema-y-requisitos-funcionales)
   - 5.1 [Módulo: Dashboard](#51-módulo-dashboard)
   - 5.2 [Módulo: Clubes](#52-módulo-clubes)
   - 5.3 [Módulo: Competiciones](#53-módulo-competiciones)
   - 5.4 [Módulo: Programaciones y Partidos](#54-módulo-programaciones-y-partidos)
   - 5.5 [Módulo: Árbitros y Oficiales](#55-módulo-árbitros-y-oficiales)
   - 5.6 [Módulo: Jugadores y Cuerpo Técnico](#56-módulo-jugadores-y-cuerpo-técnico)
   - 5.7 [Módulo: Tabla de Posiciones](#57-módulo-tabla-de-posiciones)
   - 5.8 [Módulo: Indumentaria y Equipamiento](#58-módulo-indumentaria-y-equipamiento)
   - 5.9 [Módulo: Escenarios Deportivos / Estadios](#59-módulo-escenarios-deportivos--estadios)
   - 5.10 [Módulo: Control de Dopaje y Salud](#510-módulo-control-de-dopaje-y-salud)
   - 5.11 [Módulo: Disciplina y Sanciones](#511-módulo-disciplina-y-sanciones)
   - 5.12 [Módulo: VAR (Video Assistant Referee)](#512-módulo-var-video-assistant-referee)
   - 5.13 [Módulo: Seguridad](#513-módulo-seguridad)
   - 5.14 [Módulo: Medios de Comunicación](#514-módulo-medios-de-comunicación)
   - 5.15 [Módulo: Marketing y Patrocinio](#515-módulo-marketing-y-patrocinio)
   - 5.16 [Módulo: Reportes y Estadísticas](#516-módulo-reportes-y-estadísticas)
   - 5.17 [Módulo: Administración del Sistema](#517-módulo-administración-del-sistema)
6. [Requisitos No Funcionales](#6-requisitos-no-funcionales)
7. [Requisitos de Interfaz](#7-requisitos-de-interfaz)
8. [Modelo de Datos](#8-modelo-de-datos)
9. [Restricciones y Reglas de Negocio](#9-restricciones-y-reglas-de-negocio)
10. [Glosario](#10-glosario)
11. [Apéndices](#11-apéndices)

---

## 1. Introducción

### 1.1 Propósito

El presente documento constituye la Especificación de Requisitos del Sistema (SRS) para la **Aplicación Web de Automatización de la Liga Profesional de Fútbol del Ecuador (LIGAPRO)**. Su objetivo es describir de manera exhaustiva y sin ambigüedades todos los requisitos funcionales, no funcionales, de interfaz, de datos y de negocio que debe cumplir el sistema para ser aceptado por los stakeholders.

Este documento está dirigido a:
- Equipo de desarrollo de software
- Arquitectos de soluciones
- Analistas de calidad (QA)
- Directivos de LIGAPRO y responsables de la toma de decisiones
- Auditores y revisores externos

### 1.2 Alcance del Producto

La aplicación web automatizará los procesos operativos, administrativos y de gestión de la Liga Profesional de Fútbol del Ecuador, incluyendo:

- **Gestión de competiciones**: Serie A y Serie B, sus fases (FASE UNO, FASE DOS y FASE FINAL), tablas de posiciones, criterios de desempate, ascensos y descensos.
- **Administración de clubes**: registro, habilitación, control económico, estadios y sanciones.
- **Gestión de partidos**: programación, planillas de juego, protocolos de ceremonia, suspensiones y reprogramaciones.
- **Control de oficiales**: árbitros, comisarios, delegados de seguridad, oficiales de patrocinio y VAR.
- **Registro de jugadores y cuerpos técnicos**: habilitaciones, tarjetas, expulsiones, suspensiones y dopaje.
- **Gestión de escenarios deportivos**: calificación de estadios, condiciones de césped, infraestructura VAR.
- **Disciplina y sanciones**: multas, tarjetas, suspensiones, recursos disciplinarios.
- **Seguridad y medios**: control de acreditaciones y transmisiones televisivas.
- **Reportes y estadísticas**: generación de informes en tiempo real.

### 1.3 Definiciones, Acrónimos y Abreviaturas

| Término         | Significado                                                           |
|-----------------|-----------------------------------------------------------------------|
| SRS             | Software Requirements Specification (Especificación de Requisitos)   |
| LIGAPRO         | Liga Profesional de Fútbol del Ecuador                                |
| FEF             | Federación Ecuatoriana de Fútbol                                      |
| FIFA            | Federación Internacional de Asociaciones de Fútbol                   |
| CONMEBOL        | Confederación Sudamericana de Fútbol                                  |
| IFAB            | International Football Association Board                              |
| WADA            | World Anti-Doping Agency                                              |
| VAR             | Video Assistant Referee (Árbitro Asistente de Video)                  |
| AVAR            | Assistant Video Assistant Referee                                     |
| VOR             | Video Operation Room (Sala de Operaciones de Video)                   |
| EPTS            | Electronic Performance and Tracking Systems                           |
| SBU             | Salario Básico Unificado                                              |
| UDM             | Unidad Deportiva de Multa                                             |
| RF              | Requisito Funcional                                                   |
| RNF             | Requisito No Funcional                                                |
| JWT             | JSON Web Token                                                        |
| OAuth           | Open Authorization Protocol                                           |
| CRUD            | Create, Read, Update, Delete                                          |
| API             | Application Programming Interface                                     |
| REST            | Representational State Transfer                                       |
| SSO             | Single Sign-On                                                        |
| MFA             | Multi-Factor Authentication                                           |
| RBAC            | Role-Based Access Control                                             |

### 1.4 Referencias

- Reglamento de Competiciones LIGAPRO – Versión Julio 2023
- Reglas de Juego IFAB – Edición vigente publicada por FIFA
- Reglamento Antidopaje CONMEBOL y Código Mundial Antidopaje WADA
- Reglamento de Infracciones y Sanciones LIGAPRO
- Reglamento de Marketing y Patrocinio LIGAPRO
- Reglamento de Inscripción de Clubes LIGAPRO
- Resoluciones del Consejo de Presidentes (2019–2023)
- Google Identity Platform – Documentación oficial OAuth 2.0

### 1.5 Descripción del Documento

El documento se organiza de la siguiente manera: la sección 2 describe el sistema en términos generales; la sección 3 detalla la arquitectura de la interfaz (menú lateral izquierdo y sus categorías); la sección 4 especifica el sistema de autenticación con Google; la sección 5 desglosa en profundidad cada módulo funcional; las secciones 6 y 7 cubren los requisitos no funcionales y de interfaz; la sección 8 describe el modelo de datos; y las secciones 9 a 11 cubren restricciones, glosario y apéndices.

---

## 2. Descripción General del Sistema

### 2.1 Perspectiva del Producto

El sistema es una aplicación web **nueva**, independiente y centralizada, que reemplaza o complementa procesos manuales (hojas de cálculo, correos electrónicos, documentos físicos) actualmente empleados por la LIGAPRO para administrar sus campeonatos. No se integra con sistemas externos preexistentes de LIGAPRO en esta versión inicial, salvo las APIs externas indicadas (Google OAuth, correo electrónico, generación de PDF).

### 2.2 Funciones del Producto (Resumen de Alto Nivel)

| Nro | Función Principal                                              |
|-----|----------------------------------------------------------------|
| F01 | Autenticación segura mediante Google OAuth 2.0                |
| F02 | Gestión de competiciones (Serie A y Serie B)                  |
| F03 | Gestión de clubes participantes y sus requisitos              |
| F04 | Programación, control y acta de partidos                      |
| F05 | Gestión de planillas de juego (sistema COMET digital)         |
| F06 | Registro y control de jugadores, cuerpos técnicos y staff     |
| F07 | Gestión de árbitros y oficiales de partido                    |
| F08 | Tablas de posiciones en tiempo real                           |
| F09 | Sistema de disciplina: tarjetas, multas y suspensiones        |
| F10 | Gestión de estadios y escenarios deportivos                   |
| F11 | Control de dopaje y asuntos médicos                           |
| F12 | Administración de infraestructura VAR                         |
| F13 | Módulo de seguridad y acreditaciones                          |
| F14 | Gestión de medios de comunicación y transmisión               |
| F15 | Marketing, patrocinio e indumentaria                          |
| F16 | Reportes, estadísticas y exportación de datos                 |
| F17 | Administración del sistema, usuarios y roles                  |

### 2.3 Características de los Usuarios

| Rol                          | Descripción                                                                                                            | Nivel Técnico |
|------------------------------|------------------------------------------------------------------------------------------------------------------------|---------------|
| **Super Administrador**      | Personal TI de LIGAPRO. Gestiona configuración global, roles y usuarios del sistema.                                  | Alto          |
| **Administrador LIGAPRO**    | Directivos de LIGAPRO. Acceso total a todos los módulos, aprobaciones y reportes.                                     | Medio         |
| **Dirección de Competiciones** | Gestiona programaciones, fixtures, postergaciones y resoluciones de dificultades.                                   | Medio         |
| **Dirección de Escenarios**  | Califica y gestiona estadios y escenarios deportivos.                                                                  | Medio         |
| **Dirección de Arbitraje**   | Administra la designación de árbitros, el sistema VAR y sus oficiales.                                                 | Medio         |
| **Comisario de Juego**       | Registra incidentes de partido, valida planillas y gestiona el protocolo de ceremonia.                                 | Bajo-Medio    |
| **Delegado de Seguridad**    | Reporta incidentes de seguridad en los estadios.                                                                       | Bajo-Medio    |
| **Oficial de Patrocinio**    | Verifica cumplimiento de indumentaria, parches e insignias de patrocinadores.                                          | Bajo          |
| **Delegado de Club**         | Representante de cada club. Gestiona planillas, registro de jugadores, cambios de estadio.                             | Bajo-Medio    |
| **Director Técnico**         | Firma planillas de juego y gestiona la nómina del partido de su equipo.                                                | Bajo          |
| **Árbitro**                  | Visualiza designaciones, registra incidentes, tarjetas y novedades del partido.                                       | Bajo          |
| **Médico de Club**           | Accede a información médica de sus jugadores habilitados; reporta novedades médicas.                                  | Bajo          |
| **Oficial VAR**              | Gestiona infraestructura y reportes relacionados con el sistema VAR.                                                   | Medio         |
| **Medios de Comunicación**   | Consulta fixtures, resultados, acreditaciones y estadísticas publicadas.                                               | Bajo          |
| **Público / Solo Lectura**   | Acceso a información pública (tablas, resultados, fixtures) sin autenticación.                                         | Ninguno       |

### 2.4 Restricciones Generales

- El sistema debe funcionar en navegadores modernos (Chrome ≥ 110, Firefox ≥ 110, Edge ≥ 110, Safari ≥ 16).
- La autenticación principal es **exclusivamente mediante Google OAuth 2.0**; no habrá login con usuario/contraseña propio, salvo el Super Administrador que podrá contar con credenciales de emergencia.
- El idioma principal de la interfaz es **español (Ecuador)**.
- Todas las multas económicas están denominadas en **dólares estadounidenses (USD)** o en **SBU** según corresponda al artículo reglamentario aplicable.
- El sistema debe adaptarse al calendario reglamentario: notificación de partidos con al menos **15 días de anticipación** (Art. 25), y cambios de estadio con **30 días de anticipación** (Disposición Sexta).

---

## 3. Arquitectura de la Interfaz de Usuario

### 3.1 Estructura General de la Interfaz

La aplicación web implementará un **layout de panel de control (dashboard)** compuesto por tres áreas principales:

```
+------------------+------------------------------------------+
|                  |           BARRA SUPERIOR (Header)        |
|   MENÚ LATERAL   +------------------------------------------+
|   IZQUIERDO      |                                          |
|   (Sidebar)      |         ÁREA DE CONTENIDO               |
|                  |         PRINCIPAL (Main Content)         |
|   - Logo         |                                          |
|   - Perfil       |                                          |
|   - Navegación   |                                          |
|   - Categorías   |                                          |
|   - Subcategorías|                                          |
|                  |                                          |
+------------------+------------------------------------------+
|                       PIE DE PÁGINA (Footer)                |
+-------------------------------------------------------------+
```

### 3.2 Menú Lateral Izquierdo – Estructura Completa

El menú lateral izquierdo es **colapsable** (hamburger toggle), **responsivo** y se organiza en categorías principales con subcategorías expandibles (accordion). Cada ítem de menú tiene un **ícono representativo** y una **etiqueta textual**.

---

```
┌─────────────────────────────────────────┐
│  🏆  LIGAPRO                    [≡] [×] │
│─────────────────────────────────────────│
│  👤  Juan Pérez (Administrador)         │
│  📧  juan.perez@ligapro.ec              │
│─────────────────────────────────────────│
│                                         │
│  🏠  DASHBOARD                          │
│                                         │
│  ▼ 🏅  COMPETICIONES                   │
│       ├─ Serie A                        │
│       ├─ Serie B                        │
│       ├─ Fases del Campeonato           │
│       ├─ Tabla Acumulada               │
│       └─ Clasificación / Descenso       │
│                                         │
│  ▼ 🏟️  CLUBES                          │
│       ├─ Lista de Clubes               │
│       ├─ Registro de Club              │
│       ├─ Habilitación de Club          │
│       ├─ Control Económico             │
│       └─ Clubes Filiales               │
│                                         │
│  ▼ 📅  PROGRAMACIONES                  │
│       ├─ Fixture (Calendario)          │
│       ├─ Programar Fecha               │
│       ├─ Postergaciones                │
│       ├─ Partidos con Horario Unificado│
│       └─ Historial de Partidos         │
│                                         │
│  ▼ ⚽  PARTIDOS                        │
│       ├─ Detalle de Partido            │
│       ├─ Planilla de Juego             │
│       ├─ Acta de Partido               │
│       ├─ Protocolo de Ceremonia        │
│       ├─ Control de Pasabolas          │
│       └─ Suspensiones y Reanudaciones  │
│                                         │
│  ▼ 👕  JUGADORES                       │
│       ├─ Registro de Jugadores         │
│       ├─ Habilitación de Jugadores     │
│       ├─ Transferencias                │
│       └─ Historial de Actuaciones      │
│                                         │
│  ▼ 🧑‍💼  CUERPO TÉCNICO                  │
│       ├─ Registro de Cuerpo Técnico    │
│       ├─ Directores Técnicos           │
│       ├─ Staff Técnico                 │
│       └─ Médicos de Club              │
│                                         │
│  ▼ 🧑‍⚖️  ÁRBITROS Y OFICIALES            │
│       ├─ Lista de Árbitros             │
│       ├─ Designación de Árbitros       │
│       ├─ Asesores de Árbitros          │
│       ├─ Comisarios de Juego           │
│       ├─ Delegados de Seguridad        │
│       ├─ Oficiales de Patrocinio       │
│       └─ Coordinadores de Partido      │
│                                         │
│  ▼ 📊  TABLAS DE POSICIONES            │
│       ├─ Tabla Fase Uno                │
│       ├─ Tabla Fase Dos                │
│       ├─ Tabla Acumulada              │
│       ├─ Tabla Serie B                 │
│       └─ Criterios de Desempate       │
│                                         │
│  ▼ 🎽  INDUMENTARIA                    │
│       ├─ Colores de Uniformes          │
│       ├─ Parches e Insignias           │
│       ├─ Numeración de Camisetas       │
│       └─ Chalecos LIGAPRO             │
│                                         │
│  ▼ 🏟️  ESCENARIOS DEPORTIVOS           │
│       ├─ Calificación de Estadios      │
│       ├─ Condiciones de Césped         │
│       ├─ Infraestructura Mínima        │
│       ├─ Sala de Dopaje               │
│       └─ Cambio de Estadio            │
│                                         │
│  ▼ 💊  SALUD Y DOPAJE                  │
│       ├─ Control de Dopaje            │
│       ├─ Personal Médico en Partido    │
│       ├─ Equipamiento Médico           │
│       └─ Historial de Dopaje           │
│                                         │
│  ▼ 🟥  DISCIPLINA                      │
│       ├─ Tarjetas Amarillas            │
│       ├─ Tarjetas Rojas / Expulsiones  │
│       ├─ Suspensiones                  │
│       ├─ Multas                        │
│       ├─ Recursos Disciplinarios       │
│       └─ Historial Disciplinario       │
│                                         │
│  ▼ 📹  VAR                             │
│       ├─ Infraestructura VAR           │
│       ├─ Certificación de Estadios VAR │
│       ├─ Oficial VAR                   │
│       ├─ Sala VOR                      │
│       └─ Incidencias VAR               │
│                                         │
│  ▼ 🔒  SEGURIDAD                       │
│       ├─ Plan de Seguridad             │
│       ├─ Acreditaciones               │
│       └─ Incidentes de Seguridad       │
│                                         │
│  ▼ 📺  MEDIOS DE COMUNICACIÓN          │
│       ├─ Canales Autorizados           │
│       ├─ Acreditaciones de Prensa      │
│       └─ Control de Transmisión        │
│                                         │
│  ▼ 🎯  MARKETING Y PATROCINIO          │
│       ├─ Patrocinadores                │
│       ├─ Protocolo Publicitario        │
│       └─ Cumplimiento de Imagen        │
│                                         │
│  ▼ 📈  REPORTES Y ESTADÍSTICAS         │
│       ├─ Estadísticas de Partidos      │
│       ├─ Goleadores                    │
│       ├─ Asistencias                   │
│       ├─ Informes de Comisarios        │
│       ├─ Informes Disciplinarios       │
│       ├─ Reportes Económicos           │
│       └─ Exportar Datos               │
│                                         │
│  ▼ ⚙️  ADMINISTRACIÓN                  │
│       ├─ Gestión de Usuarios           │
│       ├─ Roles y Permisos             │
│       ├─ Auditoría del Sistema         │
│       ├─ Configuración General         │
│       ├─ Temporadas                    │
│       └─ Parámetros Reglamentarios     │
│                                         │
│─────────────────────────────────────────│
│  🚪  Cerrar Sesión                      │
└─────────────────────────────────────────┘
```

### 3.3 Barra Superior (Header)

La barra superior contendrá los siguientes elementos de izquierda a derecha:

| Elemento                 | Descripción                                                                         |
|--------------------------|-------------------------------------------------------------------------------------|
| **Botón Hamburger**      | Colapsa/expande el menú lateral izquierdo                                           |
| **Breadcrumb**           | Ruta de navegación actual (ej: `Partidos > Planilla de Juego > Emelec vs Barcelona`) |
| **Buscador Global**      | Campo de búsqueda rápida de clubes, jugadores, árbitros, partidos                  |
| **Selector de Temporada**| Dropdown para seleccionar la temporada activa (ej: 2024, 2025, 2026)               |
| **Notificaciones**       | Campana con número de notificaciones pendientes (badge)                             |
| **Perfil de Usuario**    | Avatar, nombre y menú desplegable (Mi Perfil, Configuración, Cerrar Sesión)        |

### 3.4 Área de Contenido Principal

- Fondo: color neutro claro
- Padding interno: 24px
- Soporta vistas de: tablas de datos con paginación, formularios, gráficos, tarjetas de información (cards), modales de confirmación, y paneles de detalle.
- Todos los formularios incluyen **validación en tiempo real** (frontend) y **validación de negocio** (backend).

### 3.5 Pie de Página (Footer)

Contendrá:
- Logo de LIGAPRO
- Versión del sistema
- Año y derechos reservados
- Enlace a la política de privacidad y términos de uso

---

## 4. Autenticación y Control de Acceso

### 4.1 Autenticación con Google OAuth 2.0

#### 4.1.1 Descripción General

El sistema implementará autenticación mediante **Google OAuth 2.0 (OpenID Connect)**, usando el flujo de autorización de código (`Authorization Code Flow`). Los usuarios no crearán ni recordarán contraseñas propias; toda la autenticación delega a Google Identity Platform.

#### 4.1.2 Flujo de Autenticación Detallado

```
USUARIO                  APLICACIÓN WEB              GOOGLE OAUTH 2.0          BASE DE DATOS
   |                          |                              |                        |
   |-- Accede a la app ------>|                              |                        |
   |                          |-- Verifica sesión activa --->|                        |
   |                          |   (sin sesión)               |                        |
   |<-- Redirige a Login -----|                              |                        |
   |                          |                              |                        |
   |-- Click "Iniciar         |                              |                        |
   |   sesión con Google" --->|                              |                        |
   |                          |-- Genera state, nonce,       |                        |
   |                          |   code_verifier (PKCE) ----->|                        |
   |                          |-- Redirige a Google ---------►                        |
   |<-- Pantalla de Login     |                              |                        |
   |    Google                |                              |                        |
   |-- Ingresa credenciales   |                              |                        |
   |   Google ---------------->                              |                        |
   |                          |<-- Authorization Code --------|                        |
   |                          |                              |                        |
   |                          |-- POST /token (code,         |                        |
   |                          |   code_verifier, client_id, |                        |
   |                          |   client_secret) ----------->|                        |
   |                          |<-- {access_token,            |                        |
   |                          |    id_token, refresh_token} -|                        |
   |                          |                              |                        |
   |                          |-- Verifica id_token          |                        |
   |                          |   (JWT, firma, iss, aud,     |                        |
   |                          |    exp, nonce) ------------->|                        |
   |                          |                              |                        |
   |                          |-- Extrae: sub, email,        |                        |
   |                          |   name, picture              |                        |
   |                          |                              |                        |
   |                          |-- Busca usuario por email ----------------->|          |
   |                          |<-- {usuario encontrado / no encontrado} ----|          |
   |                          |                              |                        |
   |                          |   SI NO EXISTE:              |                        |
   |                          |   ¿Email en lista blanca? ----------------->|          |
   |                          |<-- {sí / no} --------------------------------|          |
   |                          |   SI NO: Acceso denegado     |                        |
   |                          |   SI SÍ: Crea usuario        |                        |
   |                          |         con rol "pendiente" ---------------->|          |
   |                          |                              |                        |
   |                          |   SI EXISTE:                 |                        |
   |                          |   Verifica estado (activo,   |                        |
   |                          |   suspendido, inactivo) ---->|                        |
   |                          |                              |                        |
   |                          |-- Genera JWT interno         |                        |
   |                          |   (contiene: userId, role,   |                        |
   |                          |    clubId, permisos, exp)    |                        |
   |                          |                              |                        |
   |                          |-- Crea sesión segura         |                        |
   |                          |   (httpOnly cookie / localStorage)                    |
   |<-- Redirige a Dashboard  |                              |                        |
```

#### 4.1.3 Requisitos Específicos de Autenticación con Google

| ID    | Requisito                                                                                                                                                              |
|-------|------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| AU-01 | El sistema **DEBE** usar Google OAuth 2.0 con el flujo `Authorization Code` y PKCE (Proof Key for Code Exchange) para prevenir ataques de intercepción de código.     |
| AU-02 | El `id_token` de Google **DEBE** ser verificado con la clave pública de Google (`https://www.googleapis.com/oauth2/v3/certs`) antes de crear cualquier sesión.         |
| AU-03 | El sistema **DEBE** verificar que el campo `iss` del id_token sea `accounts.google.com` o `https://accounts.google.com`.                                              |
| AU-04 | El sistema **DEBE** verificar que el campo `aud` del id_token coincida con el `client_id` de la aplicación registrada en Google Cloud Console.                        |
| AU-05 | El sistema **DEBE** verificar que el campo `exp` del id_token no haya expirado.                                                                                       |
| AU-06 | El sistema **DEBE** usar el parámetro `state` (nonce criptográfico) para prevenir ataques CSRF durante el flujo OAuth.                                                |
| AU-07 | El sistema **DEBE** mantener una **lista blanca de dominios y/o correos electrónicos** de Google autorizados. Solo los correos en la lista blanca (ej: `@ligapro.ec`, correos específicos de clubes afiliados) podrán acceder al sistema.                        |
| AU-08 | El token JWT interno generado por el sistema tendrá una expiración de **8 horas** para sesiones normales y **1 hora** para acciones administrativas críticas.         |
| AU-09 | El `refresh_token` de Google **DEBE** almacenarse cifrado en la base de datos y no en el cliente.                                                                     |
| AU-10 | El sistema **DEBE** soportar cierre de sesión global (revocación del refresh_token en Google y limpieza de cookies/localStorage).                                     |
| AU-11 | Al detectar un inicio de sesión desde una nueva IP o dispositivo, el sistema **DEBE** enviar un correo de notificación al usuario.                                    |
| AU-12 | El Super Administrador **DEBE** tener un mecanismo de acceso de emergencia (usuario/contraseña cifrado con bcrypt, almacenado offline) activable solo desde la consola del servidor.                                                                               |
| AU-13 | El sistema **DEBE** registrar en logs de auditoría: timestamp, IP, user-agent, userId y resultado de cada intento de autenticación (exitoso o fallido).               |
| AU-14 | Después de **5 intentos fallidos consecutivos** de autenticación desde la misma IP, el sistema **DEBE** aplicar un bloqueo temporal de 15 minutos y notificar al Super Administrador.                                                                             |
| AU-15 | El sistema **DEBE** soportar que un usuario pueda tener **múltiples cuentas de Google** asociadas a distintos roles (ej: un árbitro que también es delegado).        |

#### 4.1.4 Pantalla de Login

- URL: `/login`
- Accesible sin autenticación
- Contiene: logo de LIGAPRO, título del sistema, botón "**Iniciar sesión con Google**" (botón oficial de Google con branding requerido por políticas de Google), texto informativo sobre acceso restringido, enlace a política de privacidad.
- Redirige automáticamente al Dashboard si ya existe sesión activa y válida.
- En caso de error OAuth, muestra mensaje descriptivo y opción para reintentar.

#### 4.1.5 Scopes de Google Requeridos

| Scope                              | Justificación                                          |
|------------------------------------|--------------------------------------------------------|
| `openid`                           | Autenticación con OpenID Connect                      |
| `email`                            | Identificación del usuario en la lista blanca         |
| `profile`                          | Nombre y avatar para mostrar en la interfaz           |

No se solicitarán scopes adicionales (Drive, Calendar, etc.) para limitar la superficie de ataque y cumplir el principio de mínimo privilegio.

### 4.2 Control de Acceso Basado en Roles (RBAC)

#### 4.2.1 Matriz de Permisos por Módulo y Rol

| Módulo                    | Super Admin | Admin LIGAPRO | Dir. Competiciones | Comisario | Del. Club | Árbitro | Médico | Público |
|---------------------------|:-----------:|:-------------:|:------------------:|:---------:|:---------:|:-------:|:------:|:-------:|
| Dashboard                 | ✅ Full     | ✅ Full       | ✅ Full            | ✅ Parcial| ✅ Parcial| ✅ Parcial| ✅ Parcial| ✅ Lectura|
| Competiciones             | ✅ Full     | ✅ Full       | ✅ Full            | ❌        | ✅ Lectura| ✅ Lectura| ❌     | ✅ Lectura|
| Clubes                    | ✅ Full     | ✅ Full       | ✅ Lectura         | ❌        | ✅ Propio | ❌       | ❌     | ✅ Lectura|
| Programaciones            | ✅ Full     | ✅ Full       | ✅ Full            | ✅ Lectura| ✅ Lectura| ✅ Lectura| ❌     | ✅ Lectura|
| Partidos / Planilla       | ✅ Full     | ✅ Full       | ✅ Full            | ✅ Full   | ✅ Propio | ✅ Parcial| ✅ Parcial| ❌     |
| Jugadores                 | ✅ Full     | ✅ Full       | ✅ Lectura         | ✅ Lectura| ✅ Propio | ❌       | ✅ Propio| ✅ Lectura|
| Cuerpo Técnico            | ✅ Full     | ✅ Full       | ✅ Lectura         | ✅ Lectura| ✅ Propio | ❌       | ❌     | ❌       |
| Árbitros y Oficiales      | ✅ Full     | ✅ Full       | ✅ Full            | ✅ Lectura| ❌        | ✅ Propio | ❌     | ❌       |
| Tablas de Posiciones      | ✅ Full     | ✅ Full       | ✅ Full            | ✅ Lectura| ✅ Lectura| ✅ Lectura| ❌     | ✅ Lectura|
| Indumentaria              | ✅ Full     | ✅ Full       | ✅ Full            | ✅ Parcial| ✅ Propio | ❌       | ❌     | ❌       |
| Escenarios Deportivos     | ✅ Full     | ✅ Full       | ✅ Full            | ✅ Lectura| ✅ Parcial| ❌       | ❌     | ❌       |
| Salud y Dopaje            | ✅ Full     | ✅ Full       | ❌                 | ✅ Lectura| ❌        | ❌       | ✅ Propio| ❌      |
| Disciplina                | ✅ Full     | ✅ Full       | ✅ Full            | ✅ Lectura| ✅ Lectura| ✅ Lectura| ❌     | ❌       |
| VAR                       | ✅ Full     | ✅ Full       | ✅ Parcial         | ✅ Lectura| ❌        | ❌       | ❌     | ❌       |
| Seguridad                 | ✅ Full     | ✅ Full       | ❌                 | ✅ Full   | ❌        | ❌       | ❌     | ❌       |
| Medios de Comunicación    | ✅ Full     | ✅ Full       | ✅ Parcial         | ✅ Parcial| ❌        | ❌       | ❌     | ❌       |
| Marketing y Patrocinio    | ✅ Full     | ✅ Full       | ❌                 | ✅ Lectura| ❌        | ❌       | ❌     | ❌       |
| Reportes y Estadísticas   | ✅ Full     | ✅ Full       | ✅ Parcial         | ✅ Parcial| ✅ Parcial| ❌       | ❌     | ✅ Lectura|
| Administración            | ✅ Full     | ✅ Parcial    | ❌                 | ❌        | ❌        | ❌       | ❌     | ❌       |

> **Leyenda:** ✅ Full = CRUD completo | ✅ Parcial = acceso limitado definido en RF | ✅ Propio = solo datos de su club/persona | ✅ Lectura = solo consulta | ❌ = sin acceso

#### 4.2.2 Requisitos de Control de Acceso

| ID    | Requisito                                                                                                                                |
|-------|------------------------------------------------------------------------------------------------------------------------------------------|
| AC-01 | El sistema **DEBE** verificar permisos en cada petición HTTP (tanto en el frontend ocultando elementos, como en el backend validando el JWT). |
| AC-02 | El menú lateral izquierdo **DEBE** mostrar únicamente las categorías y subcategorías a las que el rol del usuario tiene acceso.          |
| AC-03 | Los delegados de club **SOLO PUEDEN** ver y editar información de su propio club (aislamiento de datos por `clubId`).                    |
| AC-04 | Los árbitros **SOLO PUEDEN** ver sus propias designaciones y registrar novedades de los partidos que tienen asignados.                   |
| AC-05 | El sistema **DEBE** permitir que un usuario tenga **múltiples roles simultáneos** (ej: Comisario + Delegado de Club para distintos clubes). |
| AC-06 | La revocación de acceso de un usuario **DEBE** surtir efecto en la siguiente petición HTTP (invalidación de sesión activa en el servidor). |
| AC-07 | Todas las rutas de la API REST **DEBEN** estar protegidas con middleware de autenticación y autorización, sin excepciones salvo endpoints públicos explícitamente marcados. |

---

## 5. Módulos del Sistema y Requisitos Funcionales

---

### 5.1 Módulo: Dashboard

#### 5.1.1 Descripción

Pantalla de inicio mostrada al usuario al autenticarse. Presenta un resumen visual del estado actual de la competición activa, adaptado al rol del usuario.

#### 5.1.2 Requisitos Funcionales

| ID     | Requisito                                                                                                                                   |
|--------|---------------------------------------------------------------------------------------------------------------------------------------------|
| RF-D01 | El dashboard **DEBE** mostrar el nombre de la temporada activa, la serie activa (A o B) y la fase actual (FASE UNO, FASE DOS, FASE FINAL).   |
| RF-D02 | El dashboard **DEBE** mostrar las próximas 5 programaciones en orden cronológico con: fecha, hora, equipo local, equipo visitante y estadio. |
| RF-D03 | El dashboard **DEBE** mostrar un resumen de las últimas 5 programaciones disputadas con sus resultados.                                     |
| RF-D04 | El dashboard **DEBE** mostrar un panel de alertas y notificaciones pendientes de acción para el rol del usuario (ej: planillas no enviadas, multas sin pagar, estadios no calificados). |
| RF-D05 | El dashboard **DEBE** mostrar un widget con la tabla de posiciones resumida (top 5) de la fase y serie activa.                              |
| RF-D06 | El dashboard **DEBE** mostrar indicadores clave (KPIs) relevantes: total de partidos jugados, goles marcados, tarjetas amarillas/rojas de la temporada. |
| RF-D07 | El dashboard del Comisario **DEBE** mostrar los partidos asignados a él en las próximas 48 horas con acceso directo a la planilla.          |
| RF-D08 | El dashboard del Delegado de Club **DEBE** mostrar el estado de habilitación de sus jugadores y alertas de suspensión por tarjetas.         |
| RF-D09 | El dashboard **DEBE** ser actualizable en tiempo real (WebSocket o polling cada 60 segundos) para reflejar cambios de marcador en partidos en curso. |
| RF-D10 | Los widgets del dashboard **DEBEN** ser configurables por el usuario (drag & drop, ocultar/mostrar), con la configuración persistida en base de datos. |

---

### 5.2 Módulo: Clubes

#### 5.2.1 Descripción

Gestiona el ciclo de vida completo de los clubes afiliados a LIGAPRO, incluyendo su registro, habilitación, control de requisitos del Art. 7 del Reglamento y estado de participación.

#### 5.2.2 Requisitos Funcionales

| ID      | Requisito                                                                                                                                                                             |
|---------|---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| RF-C01  | El sistema **DEBE** permitir registrar un club con los datos: nombre oficial, nombre comercial, ciudad, provincia, RUC, correo electrónico oficial (Art. 6), logo, colores institucionales, estadio(s) asociado(s) y serie de participación (A o B). |
| RF-C02  | El sistema **DEBE** gestionar el estado de habilitación de cada club (habilitado, suspendido, descalificado) con fecha de cambio y motivo.                                            |
| RF-C03  | El sistema **DEBE** verificar automáticamente los requisitos del **Art. 7** del Reglamento: aprobación de control económico (a), habilitación de jugadores y cuerpo técnico (c), ausencia de sanciones activas (d). El sistema mostrará un semáforo de cumplimiento por cada requisito. |
| RF-C04  | El sistema **DEBE** registrar y mostrar si el club tiene **participación en torneos CONMEBOL** (Art. 7e) como factor para postergaciones.                                            |
| RF-C05  | El sistema **DEBE** gestionar la lista de **canales de televisión autorizados** para cada club local (Art. 7f), con alerta cuando un canal no autorizado intenta transmitir.         |
| RF-C06  | El sistema **DEBE** registrar si un club está clasificado como **filial** (Art. 19) y aplicar las restricciones de ascenso correspondientes.                                         |
| RF-C07  | El sistema **DEBE** permitir registrar múltiples **correos electrónicos de contacto** por área (competiciones, legal, médico, prensa) para comunicaciones oficiales.                  |
| RF-C08  | El sistema **DEBE** mantener un historial de temporadas en las que cada club ha participado, con su posición final y serie.                                                           |
| RF-C09  | El sistema **DEBE** mostrar la deuda acumulada de un club por multas no pagadas, con capacidad de aplicar descuentos automáticos de los derechos económicos (Disposición Novena).    |
| RF-C10  | El sistema **DEBE** generar un informe de estado de cada club exportable en PDF y Excel, con todos sus datos reglamentarios.                                                          |

---

### 5.3 Módulo: Competiciones

#### 5.3.1 Descripción

Gestiona la estructura y configuración de los campeonatos Serie A y Serie B, sus fases, y los mecanismos de clasificación y descenso según los Arts. 8 al 22.

#### 5.3.2 Requisitos Funcionales – Serie A (Arts. 8–14)

| ID      | Requisito                                                                                                                                                                             |
|---------|---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| RF-CA01 | El sistema **DEBE** configurar el campeonato de Serie A con exactamente **16 clubes** en 3 fases: FASE UNO, FASE DOS y FASE FINAL (Art. 8).                                          |
| RF-CA02 | El sistema **DEBE** generar automáticamente el fixture de la FASE UNO: todos contra todos, partidos de ida (15 partidos por equipo) (Art. 9a).                                       |
| RF-CA03 | El sistema **DEBE** identificar automáticamente al club en primera posición de la FASE UNO al término de sus 15 partidos, como clasificado a la FASE FINAL (Art. 9b).                |
| RF-CA04 | El sistema **DEBE** aplicar los criterios de desempate de la FASE UNO en orden: 1) saldo de goles, 2) mayor número de goles marcados, 3) performance en enfrentamiento directo, 4) sorteo público (Art. 9c). El sistema notificará cuando se requiera un sorteo. |
| RF-CA05 | Al inicio de la FASE DOS, el sistema **DEBE** reiniciar los puntos a cero, conservando solo los de la Tabla Acumulada (Art. 10a).                                                    |
| RF-CA06 | El sistema **DEBE** generar automáticamente el fixture de la FASE DOS: todos contra todos, partidos de vuelta (15 partidos por equipo) (Art. 10b).                                   |
| RF-CA07 | El sistema **DEBE** identificar automáticamente al club en primera posición de la FASE DOS como clasificado a la FASE FINAL (Art. 10c), con los mismos criterios de desempate.       |
| RF-CA08 | El sistema **DEBE** detectar automáticamente si el mismo club gana FASE UNO y FASE DOS, para declararlo campeón directo sin disputar FASE FINAL (Art. 12).                          |
| RF-CA09 | El sistema **DEBE** verificar si algún clasificado a la FASE FINAL ocupa las posiciones 15° o 16° de la Tabla Acumulada, y en ese caso reemplazarlo por el siguiente mejor ubicado (Art. 13). |
| RF-CA10 | En la FASE FINAL, el sistema **DEBE** asignar la localía del partido de vuelta al club con mejor posición en la Tabla Acumulada (Art. 11b).                                         |
| RF-CA11 | Si la FASE FINAL termina igualada, el sistema **DEBE** indicar que se resolverá por tiros penales; **no hay tiempo extra** (Art. 11c).                                              |
| RF-CA12 | Al término de los 30 partidos de la Serie A, el sistema **DEBE** identificar automáticamente a los 2 equipos en posiciones 15° y 16° de la Tabla Acumulada y marcarlos como **descendidos** a Serie B (Art. 14). |
| RF-CA13 | El sistema **DEBE** aplicar los criterios de desempate de la Tabla Acumulada en orden: 1) saldo de goles, 2) mayor número de goles, 3) mayor número de goles como visitante, 4) performance en enfrentamientos directos, 5) sorteo público (Art. (…) agregado por resolución del 9 de febrero de 2021). |

#### 5.3.3 Requisitos Funcionales – Serie B (Arts. 15–22)

| ID      | Requisito                                                                                                                                                                             |
|---------|---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| RF-CB01 | El sistema **DEBE** configurar la Serie B con exactamente **10 equipos** en una sola fase de clasificación (Art. 15-16).                                                             |
| RF-CB02 | El sistema **DEBE** generar el fixture de Serie B: **2 ruedas** (ida y vuelta), todos contra todos, resultando en **36 partidos por equipo** (Art. 16).                             |
| RF-CB03 | El sistema **DEBE** aplicar los criterios de desempate de la Serie B en orden: saldo de goles, mayor número de goles, mayor número de goles como visitante, performance en enfrentamientos directos, sorteo (Art. 17). |
| RF-CB04 | El sistema **DEBE** identificar automáticamente al campeón y vicecampeón de la Serie B (primer y segundo lugar) al término de los 36 partidos (Art. 18).                            |
| RF-CB05 | El sistema **DEBE** marcar automáticamente al Campeón y Vicecampeón de Serie B como **ascendidos** a Serie A (Art. 19), respetando la restricción de no ascenso para clubes filiales. |
| RF-CB06 | El sistema **DEBE** identificar a los equipos en posiciones 9° y 10° de la Serie B al término de los 36 partidos y marcarlos como **descendidos** a Segunda Categoría (Art. (…)).   |
| RF-CB07 | En caso de clubs filiales que ocupen posiciones de ascenso, el sistema **DEBE** automáticamente promover al siguiente club mejor ubicado (Art. 22).                                   |

---

### 5.4 Módulo: Programaciones y Partidos

#### 5.4.1 Descripción

Gestiona la programación del calendario de partidos (fixture), postergaciones, horarios unificados y toda la logística pre-partido. Basado en los Arts. 23 a 32.

#### 5.4.2 Requisitos Funcionales

| ID      | Requisito                                                                                                                                                                             |
|---------|---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| RF-P01  | La Dirección de Competiciones **DEBE** poder crear, modificar y publicar programaciones de partidos (Art. 23). Cada programación incluye: fecha, hora, club local, club visitante, estadio, árbitros y oficiales. |
| RF-P02  | El sistema **DEBE** validar que los partidos se notifiquen a los clubes con al menos **15 días de anticipación** (Art. 25). Si la fecha de notificación es menor, el sistema emitirá una alerta de advertencia. |
| RF-P03  | El sistema **DEBE** bloquear automáticamente la programación de partidos de **Serie A** durante jornadas FIFA internacionales (Art. 26). Para Serie B, se permitirá siempre.         |
| RF-P04  | El sistema **DEBE** identificar automáticamente las **dos últimas fechas** de cada fase cuyos resultados puedan incidir en clasificación o descenso, y marcarlas como **horario unificado** (Art. 27). |
| RF-P05  | En los partidos con horario unificado, el sistema **DEBE** generar una alerta de 5 minutos de espera sincronizada (Art. 27). Además, el sistema **DEBE** registrar si se exhibieron resultados de otros partidos simultáneos en el estadio. |
| RF-P06  | El sistema **DEBE** gestionar solicitudes de **postergación** (Art. 28): solo para partidos internacionales CONMEBOL/FIFA dentro de las 48 horas, con un máximo de 24 horas de traslado. La Dirección de Competiciones aprueba o rechaza con firma digital. |
| RF-P07  | El sistema **DEBE** gestionar postergaciones automáticas para clubes en **semifinales y finales de torneos internacionales** CONMEBOL/FIFA (Art. 28b), con reasignación a fecha definida por la Dirección. |
| RF-P08  | El sistema **DEBE** registrar que el equipo visitante debe estar en la plaza con **12 horas de anticipación** (Art. 41) y el estadio con **90 minutos** antes del inicio (Art. 42), emitiendo alertas si no se confirma la llegada. |
| RF-P09  | El sistema **DEBE** generar y publicar la **cuenta regresiva del partido** para los vestuarios y el cuerpo arbitral (Art. 60).                                                       |
| RF-P10  | El sistema **DEBE** registrar suspensiones de partido (por lluvia, falta de energía, incidentes) con el minuto exacto de suspensión, resultado al momento, y disparar el flujo de **reprogramación** (Art. 79a: al día siguiente a las 19h00 o 12h00). |
| RF-P11  | Al reanudarse un partido suspendido, el sistema **DEBE** restaurar: jugadores en cancha, suplentes disponibles, número de sustituciones restantes, tarjetas y sanciones previas, y el marcador exacto al momento de la suspensión (Art. 79b-g). |
| RF-P12  | Si un equipo no se presenta, el sistema **DEBE** permitir al árbitro/Comisario registrar la ausencia y generar automáticamente la **pérdida del partido (3-0)** tras el tiempo de espera correspondiente (Art. 62 y 81). |
| RF-P13  | El sistema **DEBE** registrar el protocolo de **irrigación del campo** (inicio -2h, inicio -20 min) según indicaciones del Comisario (Art. 52).                                     |
| RF-P14  | El sistema **DEBE** permitir registrar **paradas de hidratación** (Art. 71) con el minuto de inicio, duración (máx. 1 min) y las condiciones climáticas que las motivaron.          |

---

### 5.5 Módulo: Árbitros y Oficiales

#### 5.5.1 Descripción

Gestiona el registro, designación y evaluación de todos los oficiales de partido establecidos en el Art. 24 del Reglamento.

#### 5.5.2 Requisitos Funcionales

| ID      | Requisito                                                                                                                                                                             |
|---------|---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| RF-AO01 | El sistema **DEBE** registrar árbitros con: nombres completos, número de licencia FEF, categoría arbitral, disponibilidad geográfica, historial de designaciones y estado (activo/inactivo). |
| RF-AO02 | La designación de árbitros **DEBE** ser gestionada por la **Comisión Nacional de Árbitros de la FEF** a través del sistema (Art. 24a). Los árbitros designados generan una notificación automática por email. |
| RF-AO03 | El sistema **DEBE** registrar y designar: Comisario de Juego (Art. 24c), Delegado de Seguridad (Art. 24d) y Oficial de Patrocinio (Art. 24f) por LIGAPRO para cada programación. |
| RF-AO04 | El sistema **DEBE** emitir **credenciales digitales** (PDF con QR) para cada oficial designado (Art. 24). La credencial incluye: foto, nombre, cargo, partido asignado, fecha y código de verificación. |
| RF-AO05 | El sistema **DEBE** permitir a los oficiales registrar sus **informes de partido** (Comisario, Delegado de Seguridad, Oficial de Patrocinio) con la misma validez disciplinaria que el informe arbitral (Art. 5). Los informes son confidenciales y solo accesibles por LIGAPRO. |
| RF-AO06 | El sistema **DEBE** registrar al Coordinador de Partido y al Médico de Campo cuando sean designados, con sus funciones específicas (Art. 24). |
| RF-AO07 | Si el árbitro no se presenta a una programación, el sistema **DEBE** registrar la inasistencia y calcular el **descuento de honorarios** correspondiente con cargo a ambos clubes (Art. 79 último párrafo). |
| RF-AO08 | El sistema **DEBE** permitir a los clubes solicitar **árbitros extranjeros** (Disposición Octava). La solicitud es enviada a LIGAPRO → FEF. El sistema registra el estado de la solicitud y los honorarios a cargo del club solicitante. |

---

### 5.6 Módulo: Jugadores y Cuerpo Técnico

#### 5.6.1 Descripción

Gestiona el registro, habilitación, transferencias y control de actuaciones de jugadores, directores técnicos, médicos y staff de los clubes participantes, según el Art. 7c y reglamentación de inscripción.

#### 5.6.2 Requisitos Funcionales – Jugadores

| ID      | Requisito                                                                                                                                                                             |
|---------|---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| RF-J01  | El sistema **DEBE** permitir a los Delegados de Club registrar jugadores con: nombre completo, fecha de nacimiento, nacionalidad, pasaporte/cédula, fotografía, posición, número de camiseta y tipo (titular/suplente). |
| RF-J02  | El sistema **DEBE** gestionar el estado de habilitación de cada jugador (habilitado, suspendido, inhabilitado, lesionado) con su historial de cambios de estado y fecha.             |
| RF-J03  | El sistema **DEBE** impedir que un jugador no habilitado por LIGAPRO aparezca en una planilla de juego (Art. 7c).                                                                    |
| RF-J04  | El sistema **DEBE** validar que el número de camiseta del jugador: no exceda 2 dígitos, no tenga ceros a la izquierda, y sea único dentro del equipo en una misma programación (Art. 33). |
| RF-J05  | El sistema **DEBE** registrar y mostrar el **historial completo de actuaciones** del jugador: partidos jugados, goles, asistencias, tarjetas amarillas, tarjetas rojas, suspensiones por dopaje. |
| RF-J06  | El sistema **DEBE** alertar automáticamente al Delegado de Club cuando un jugador acumule **4 tarjetas amarillas** (próxima suspensión a la 5ª) (Art. 91).                          |
| RF-J07  | El sistema **DEBE** marcar automáticamente como **suspendido para el siguiente partido** al jugador que acumule su **quinta tarjeta amarilla** (Art. 91).                             |
| RF-J08  | Las tarjetas amarillas se **DEBEN** borrar automáticamente al inicio de cada nueva FASE (FASE UNO → FASE DOS y FASE DOS → FASE FINAL) (Art. 91).                                    |
| RF-J09  | El sistema **DEBE** prohibir la alineación de un jugador expulsado en el partido siguiente, según los partidos de suspensión indicados por el Comité Disciplinario.                  |
| RF-J10  | El sistema **DEBE** identificar y documentos de identidad válidos aceptados: DNI, pasaporte, licencia de conducir, en formato físico o digital (Disposición General adicional del 21 de diciembre de 2022). |

#### 5.6.3 Requisitos Funcionales – Planilla de Juego (Arts. 45–48)

| ID      | Requisito                                                                                                                                                                             |
|---------|---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| RF-PJ01 | El sistema **DEBE** reemplazar el sistema COMET con una planilla digital web. La planilla incluye: hasta **23 jugadores** (11 titulares + 12 suplentes) y hasta **10 integrantes** del cuerpo/staff técnico (Art. 45). |
| RF-PJ02 | La planilla **DEBE** ser generada y enviada al Comisario de Juego con al menos **70 minutos de anticipación** al inicio del partido. El sistema **NO** aceptará planillas enviadas después de ese límite sin justificación de la Dirección de Competiciones. |
| RF-PJ03 | La planilla **DEBE** incluir obligatoriamente: 1 médico y 1 director técnico (o su representante). Sin estos, el sistema **NO** debe permitir enviar la planilla (Art. 45).          |
| RF-PJ04 | La planilla **DEBE** ser firmada digitalmente por el Director Técnico antes de su envío. Sin firma digital válida, el Comisario no la recibirá (Art. 45, párrafo 3).                 |
| RF-PJ05 | Una vez enviada y recibida la planilla, **NO** se admiten modificaciones de ningún tipo (Art. 45, párrafo 2). El sistema bloqueará cualquier intento de edición posterior.          |
| RF-PJ06 | El sistema **DEBE** gestionar el proceso de identificación digital de jugadores: el Comisario marca a cada jugador como "identificado" o "no identificado" en el sistema.            |
| RF-PJ07 | El sistema **DEBE** permitir al árbitro autorizar el ingreso de jugadores que llegan con retraso (Arts. 47 y 15b), verificando que estén en la planilla original.                   |
| RF-PJ08 | El sistema **DEBE** controlar las **sustituciones** durante el partido: máximo **5 sustituciones** en máximo **3 momentos** por equipo (Disposición Cuarta).                        |
| RF-PJ09 | El sistema **DEBE** registrar al capitán de cada equipo e indicar que debe portar el distintivo en la manga izquierda (Art. 48).                                                    |
| RF-PJ10 | La planilla finalizada **DEBE** generar automáticamente el acta de partido, incluyendo: resultado, goles (minuto, jugador, tipo), tarjetas, sustituciones y observaciones del Comisario. |

---

### 5.7 Módulo: Tabla de Posiciones

#### 5.7.1 Descripción

Calcula y muestra en tiempo real las tablas de posiciones de cada fase y la tabla acumulada, con todos los criterios de desempate reglamentarios.

#### 5.7.2 Requisitos Funcionales

| ID      | Requisito                                                                                                                                                                             |
|---------|---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| RF-TP01 | El sistema **DEBE** calcular automáticamente la tabla de posiciones de cada fase: puntos (V=3, E=1, D=0), partidos jugados, ganados, empatados, perdidos, goles a favor, goles en contra, diferencia de goles. |
| RF-TP02 | El sistema **DEBE** mantener y mostrar por separado: Tabla FASE UNO, Tabla FASE DOS y Tabla Acumulada (FASE UNO + FASE DOS) para la Serie A. |
| RF-TP03 | El sistema **DEBE** aplicar los criterios de desempate automáticamente en el orden reglamentario y mostrar claramente el criterio que fue aplicado para desempatar.                  |
| RF-TP04 | La tabla **DEBE** actualizarse automáticamente al registrarse el resultado de cada partido, sin necesidad de intervención manual.                                                    |
| RF-TP05 | El sistema **DEBE** resaltar visualmente: la zona de clasificación (fondos verdes), la zona de descenso (fondos rojos), y los clasificados a FASE FINAL (banda especial).           |
| RF-TP06 | El sistema **DEBE** mostrar la tabla con indicador de posición relativa (subió/bajó/igual) respecto a la jornada anterior.                                                          |
| RF-TP07 | Cuando exista empate de puntos y criterios hasta el punto 3, el sistema **DEBE** notificar automáticamente a la Dirección de Competiciones que se requiere un **sorteo público** y bloquear la posición hasta que el resultado del sorteo sea ingresado. |
| RF-TP08 | La tabla de posiciones **DEBE** ser visible para el público sin autenticación, actualizada en tiempo real durante los partidos.                                                      |

---

### 5.8 Módulo: Indumentaria y Equipamiento

#### 5.8.1 Descripción

Gestiona el registro de colores de uniformes, asignación de uniformes para partidos, control de parches e insignias, y cumplimiento de las normas de indumentaria de los Arts. 29 al 39.

#### 5.8.2 Requisitos Funcionales

| ID      | Requisito                                                                                                                                                                             |
|---------|---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| RF-I01  | El sistema **DEBE** permitir a los clubes registrar hasta **3 uniformes** (principal y alternos) con: descripción de colores (camiseta, pantaloneta, medias), fotografía digital y fecha de registro (Art. 29). |
| RF-I02  | Para cambiar colores de uniformes, el Delegado de Club **DEBE** enviar solicitud digital a la Dirección de Competiciones. La Dirección aprueba o rechaza con justificación. El nuevo uniforme solo puede usarse **7 días después** de la aprobación (Art. 29). |
| RF-I03  | El sistema **DEBE** generar automáticamente la **reunión virtual de asignación de uniformes** para cada partido, convocada con mínimo **48 horas de anticipación** (Art. 30). La reunión incluye: árbitro designado, representantes de ambos clubes y Dirección de Competiciones. |
| RF-I04  | El sistema **DEBE** registrar el acuerdo de uniformes de la reunión previa (qué uniforme usa cada equipo y el árbitro). Si el día del partido un club incumple el acuerdo, el sistema permite al Comisario registrar la infracción y generar la multa de **US$500** (Art. 30). |
| RF-I05  | El sistema **DEBE** controlar el cumplimiento de numeración de camisetas (Art. 33): mínimo 25cm en espalda, 10cm en pantaloneta, máximo 2 dígitos, sin ceros a la izquierda. Incumplimiento genera multa automática de **US$500** (máximo **US$1,500**). |
| RF-I06  | El sistema **DEBE** controlar que las camisetas incluyan el **parche de competición LIGAPRO** en la manga derecha (6x6cm) (Art. 36). El club campeón **DEBE** lucir el parche de campeón en la siguiente temporada (Art. 37). |
| RF-I07  | El no uso del parche **DEBE** generar automáticamente una multa de **US$500** por parche no utilizado (Art. 38). El sistema lleva un conteo por partido. |
| RF-I08  | El sistema **DEBE** controlar la distribución de **400 parches por temporada por club** (Art. 36), con inventario de parches entregados y alerta cuando queden menos de 50. |
| RF-I09  | El sistema **DEBE** controlar que los jugadores usen ropa térmica del mismo color principal de su camiseta o pantaloneta (Art. 34), y que las medias adhesivas sean del mismo color. Infracción: multa **US$500** por inobservancia. |
| RF-I10  | El sistema **DEBE** verificar que el nombre/apellido/apodo en la camiseta no supere **7cm de altura** (Art. 35) y que los apodos estén previamente aprobados por LIGAPRO.           |

---

### 5.9 Módulo: Escenarios Deportivos / Estadios

#### 5.9.1 Descripción

Gestiona la calificación, condiciones y mantenimiento de los estadios donde se disputarán los partidos de LIGAPRO, según el Art. 40, Art. 51, Disposiciones Sexta y Séptima.

#### 5.9.2 Requisitos Funcionales

| ID      | Requisito                                                                                                                                                                             |
|---------|---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| RF-E01  | La Dirección de Escenarios **DEBE** poder registrar estadios con: nombre, ciudad, capacidad total, coordenadas geográficas, tipo de césped (natural/artificial), fotografías del campo, datos del propietario y contacto de mantenimiento. |
| RF-E02  | El sistema **DEBE** gestionar el estado de calificación del estadio: calificado, condicionado, suspendido, descalificado, con registro de fecha y motivo. |
| RF-E03  | Para estadios con **césped artificial**, el sistema **DEBE** registrar y verificar el certificado **FIFA QUALITY PRO** vigente (Art. 51). El sistema enviará alertas con **30 días** de anticipación a la expiración del certificado y bloqueará el uso del estadio si el certificado caduca durante la temporada. |
| RF-E04  | El sistema **DEBE** registrar el cumplimiento de estándares de césped: altura entre **20mm y 25mm**, corte en líneas rectas perpendiculares a la línea lateral (Art. 51). El Comisario verifica y registra el cumplimiento antes de cada partido. Incumplimiento: multa **US$500**. |
| RF-E05  | El sistema **DEBE** gestionar solicitudes de **cambio de estadio local** (Disposición Sexta): solicitud con **30 días de anticipación** para cambios planificados, y con verificación de motivo de fuerza mayor para cambios urgentes. LIGAPRO aprueba o rechaza. |
| RF-E06  | Cuando un club **no pueda usar su estadio por sanción**, el sistema **DEBE** obligarlo a registrar el estadio alternativo (Disposición Séptima). Bajo ningún concepto se permite ceder la localía. |
| RF-E07  | El sistema **DEBE** verificar que el estadio alternativo esté calificado por la Dirección de Escenarios antes de aprobar cualquier cambio. |
| RF-E08  | El sistema **DEBE** registrar la **sala de dopaje** del estadio con su equipamiento (Art. 88): aire acondicionado, 4 sillones, escritorio, heladera, ducha, baño, TV con señal oficial. La sala debe estar identificada con señalética. |
| RF-E09  | El sistema **DEBE** verificar la disponibilidad de **ambulancia de alta complejidad** (mínimo 1) y la cercanía a hospital de alta complejidad (máximo 15 minutos) para cada partido (Art. 87a). |
| RF-E10  | El sistema **DEBE** llevar un historial de incidentes ocurridos en cada estadio (invasiones, bengalas, objetos lanzados) para el análisis de riesgo de seguridad. |

---

### 5.10 Módulo: Control de Dopaje y Salud

#### 5.10.1 Descripción

Gestiona el proceso de control antidopaje y los requisitos de infraestructura médica en cada partido, según el Art. 87–89 del Reglamento.

#### 5.10.2 Requisitos Funcionales

| ID      | Requisito                                                                                                                                                                             |
|---------|---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| RF-DO01 | El sistema **DEBE** registrar al Oficial de Control de Dopaje designado por la Comisión Médica de la FEF para cada partido (Art. 24b).                                              |
| RF-DO02 | El sistema **DEBE** permitir registrar el sorteo de jugadores para control de dopaje, con: número de jugadores sorteados, nombres, club y resultado del control (negativo/positivo/sospechoso). Los resultados positivos son confidenciales y solo accesibles por LIGAPRO y la FEF. |
| RF-DO03 | El sistema **DEBE** generar alertas cuando se detecte un resultado positivo en dopaje, iniciando automáticamente el flujo disciplinario correspondiente (Reglamento Antidopaje CONMEBOL/FIFA/WADA). |
| RF-DO04 | El sistema **DEBE** verificar y registrar que el equipo local cuenta con el **equipamiento médico requerido** en cancha (Art. 87b): desfibrilador, camilla rígida, inmovilizador, bolsa ALS. |
| RF-DO05 | El sistema **DEBE** verificar que el **médico del club** permanece en la banca de suplentes durante todo el partido. Si se ausenta, el Comisario registra la ausencia en el sistema (Art. 45 último párrafo). Ausencia no notificada = multa. |
| RF-DO06 | El sistema **DEBE** registrar y controlar el **botiquín de medicamentos** del equipo local (Art. 87d): ubicación en mesa de control, contenido básico requerido. Ausencia: multa **US$500**. |
| RF-DO07 | El sistema **DEBE** verificar que el club local provea **camilleros certificados** para cada partido (Art. 87e). El Comisario o Delegado de Seguridad confirma su presencia. Ausencia: multa **US$500**. |
| RF-DO08 | El sistema **DEBE** registrar el historial de sanciones por dopaje de cada jugador, incluyendo la transferencia de suspensiones entre campeonatos (Disposición Transitoria Tercera). |

---

### 5.11 Módulo: Disciplina y Sanciones

#### 5.11.1 Descripción

Gestiona el sistema de amonestaciones, expulsiones, suspensiones, multas y recursos disciplinarios, según los Arts. 90–91 y el Reglamento de Infracciones y Sanciones de LIGAPRO.

#### 5.11.2 Requisitos Funcionales

| ID      | Requisito                                                                                                                                                                             |
|---------|---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| RF-DS01 | El sistema **DEBE** registrar cada tarjeta amarilla emitida por el árbitro, con: jugador, minuto, partido, motivo y número de acumulación en la fase (Art. 91).                     |
| RF-DS02 | El sistema **DEBE** generar automáticamente la multa de **USD 20** por cada tarjeta amarilla en Serie A y **USD 10** en Serie B (Art. 91).                                         |
| RF-DS03 | El sistema **DEBE** generar automáticamente la multa de **USD 100** por cada expulsión en Serie A y **USD 50** en Serie B (Art. 91).                                               |
| RF-DS04 | El sistema **DEBE** calcular y notificar automáticamente cuando un jugador es **suspendido por acumulación de 5 tarjetas amarillas**, independientemente de la fase en que se deba cumplir (Art. 91). |
| RF-DS05 | El sistema **DEBE** procesar todas las multas de **US$500** establecidas en el Reglamento (uniforme, parches, pasabolas, protocolo, etc.) generadas automáticamente desde cada módulo correspondiente. |
| RF-DS06 | En caso de reincidencia en infracciones sancionadas con US$500, el sistema **DEBE** escalar automáticamente la multa a **US$2,000** para clubes de Serie A y **US$1,000** para Serie B (Disposición Quinta). |
| RF-DS07 | El sistema **DEBE** mantener un historial completo de sanciones por club y por jugador, con estado de pago (pendiente, pagado, en recurso).                                         |
| RF-DS08 | El sistema **DEBE** registrar los recursos disciplinarios presentados ante el Comité Disciplinario y de Apelaciones de LIGAPRO, con su estado (recibido, en revisión, resuelto) y la resolución final. |
| RF-DS09 | El sistema **DEBE** permitir el cobro de multas mediante descuento automático de los **derechos económicos y audiovisuales** del club (Disposición Novena). El sistema genera el comprobante de descuento. |
| RF-DS10 | El sistema **DEBE** gestionar sanciones de **prohibición de uso de estadio**: registrar la sanción, las fechas de aplicación y el estadio alternativo donde el club deberá jugar. |
| RF-DS11 | Los clubes son los **únicos responsables** del control de tarjetas de sus jugadores (Art. 91). El sistema generará un reporte de tarjetas accesible para el Delegado de Club, pero no admitirá recursos por desconocimiento. |
| RF-DS12 | El sistema **DEBE** registrar y gestionar las sanciones impuestas por actos de espectadores (invasión de cancha, lanzamiento de objetos, bengalas), con el proceso escalonado de advertencias descrito en los Arts. 75–77. |

---

### 5.12 Módulo: VAR (Video Assistant Referee)

#### 5.12.1 Descripción

Gestiona la infraestructura, certificación, operación y control del sistema VAR implementado desde la FASE DOS de la temporada 2023, según el Título IX (Arts. 92–98).

#### 5.12.2 Requisitos Funcionales

| ID      | Requisito                                                                                                                                                                             |
|---------|---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| RF-V01  | El sistema **DEBE** registrar los requisitos de infraestructura VAR por estadio: conexión de internet **100 Mbps** en zona de móviles, conexión **220V**, andamios/torres con altura mínima **7 metros** para cámaras (Art. 92). |
| RF-V02  | El sistema **DEBE** gestionar el proceso de **certificación de estadios para VAR**: registro de inspección por Dirección de Arbitraje + Dirección de Escenarios + empresa de televisión + empresa VAR, con emisión del certificado digital (Art. 92). |
| RF-V03  | Si un estadio no cuenta con infraestructura VAR certificada, el sistema **DEBE** bloquearlo automáticamente para partidos que requieran VAR y notificar a las partes (Art. 92). |
| RF-V04  | El sistema **DEBE** designar y registrar al **Oficial VAR** con al menos **4 horas de anticipación** al partido. El Oficial VAR recibe notificación y credencial digital (Art. 94). |
| RF-V05  | Los informes del Oficial VAR **DEBEN** tener la misma validez disciplinaria que los del árbitro (Art. 94). El sistema les da el mismo tratamiento que a los informes arbitrales. |
| RF-V06  | El sistema **DEBE** registrar incidentes en la **Sala VOR**: si se detectan personas no autorizadas, se genera la sanción de **3 SBU** (primera vez) o prohibición del estadio (reincidencia) (Art. 96). |
| RF-V07  | Si el sistema VAR falla el día del partido, el sistema **DEBE** registrar el incidente, pero el partido **NO** se suspende (Art. 97). Si la falla se debe a infraestructura del club, se genera multa de **3 SBU** y posible prohibición del estadio en caso de reincidencia. |
| RF-V08  | El sistema **DEBE** mantener un mapa de posicionamiento de cámaras VAR por estadio (Goal Line, offside, reversas, principal) con validación de alturas mínimas. |
| RF-V09  | Las disposiciones VAR son **obligatorias desde el inicio de la FASE DOS de Serie A temporada 2023** (Disposición Transitoria Sexta). El sistema debe validar la aplicabilidad por temporada y fase. |

---

### 5.13 Módulo: Seguridad

#### 5.13.1 Descripción

Gestiona los planes de seguridad, acreditaciones e incidentes de seguridad en cada programación de partido, según el Título IV (Art. 84) y artículos relacionados.

#### 5.13.2 Requisitos Funcionales

| ID      | Requisito                                                                                                                                                                             |
|---------|---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| RF-S01  | El sistema **DEBE** permitir al Delegado de Seguridad registrar el **plan de seguridad** para cada partido, incluyendo: jefe del operativo policial, número de efectivos, zonas de cobertura y protocolos de emergencia. |
| RF-S02  | El sistema **DEBE** gestionar las **acreditaciones de acceso al campo de juego**: registro de personas autorizadas (árbitros, jugadores, cuerpo técnico, prensa, oficiales) con sus credenciales digitales verificables por QR. |
| RF-S03  | El Delegado de Seguridad **DEBE** poder registrar **incidentes de seguridad** en tiempo real durante el partido: tipo de incidente (invasión, objetos, bengalas, agresión), minuto, sector del estadio y acción tomada. |
| RF-S04  | El sistema **DEBE** registrar las tres advertencias progresivas por lanzamiento de objetos (Arts. 75–77): primera advertencia, segunda advertencia con amenaza de sanción, advertencia final con posible suspensión del partido. |
| RF-S05  | El sistema **DEBE** registrar el proceso de suspensión por bengalas/explosivos (Art. 76): inicio de incidente → intervención policial → tiempo de espera (30 min) → suspensión definitiva. |
| RF-S06  | El Comisario **DEBE** poder registrar la prohibición de personas (incluidos jugadores con niños) en el campo antes y después del partido (Art. 59), con registro del incidente y la multa correspondiente (**US$500**). |
| RF-S07  | El sistema **DEBE** registrar si la autoridad local (jefe policial) garantiza el desarrollo seguro del espectáculo, como condición para el inicio o continuación del partido (Art. 73). |

---

### 5.14 Módulo: Medios de Comunicación

#### 5.14.1 Descripción

Gestiona los canales de televisión autorizados, las acreditaciones de prensa y el control de transmisión en cada partido, según el Título V (Art. 85) y el Art. 7f.

#### 5.14.2 Requisitos Funcionales

| ID      | Requisito                                                                                                                                                                             |
|---------|---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| RF-MC01 | El sistema **DEBE** registrar los canales de televisión **autorizados** para transmitir los partidos de LIGAPRO, con sus datos: nombre del canal, contrato vigente, fechas de autorización. |
| RF-MC02 | El sistema **DEBE** gestionar **acreditaciones de prensa**: periodistas, fotógrafos y equipos de televisión autorizados, con credencial digital verificable por QR.                  |
| RF-MC03 | El Comisario **DEBE** poder retirar acreditaciones a medios que incumplan la reglamentación (Art. 85), con registro del motivo y notificación inmediata.                             |
| RF-MC04 | El sistema **DEBE** registrar si un canal no autorizado intentó instalar equipos en el estadio (Art. 7f), generando un alerta inmediata y el proceso de rechazo con fuerza policial si es necesario. |
| RF-MC05 | El sistema **DEBE** registrar el cumplimiento de la **prohibición de replay** en pantallas del estadio (Art. 65). El Comisario registra si se evidenció incumplimiento. |
| RF-MC06 | El sistema **DEBE** controlar que los marcadores electrónicos del estadio **solo muestren hasta el minuto 45** reglamentario (Art. 66), y que no exhiban resultados de otros partidos durante horarios unificados (Art. 27). |

---

### 5.15 Módulo: Marketing y Patrocinio

#### 5.15.1 Descripción

Gestiona el cumplimiento del Reglamento de Marketing y Patrocinio de LIGAPRO (Art. 86), incluyendo patrocinadores, protocolo publicitario y control de imagen.

#### 5.15.2 Requisitos Funcionales

| ID      | Requisito                                                                                                                                                                             |
|---------|---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| RF-MK01 | El sistema **DEBE** registrar los **patrocinadores oficiales** de LIGAPRO y sus categorías (principal, oficial, aliado estratégico), con los derechos publicitarios de cada uno.    |
| RF-MK02 | El sistema **DEBE** gestionar los **actos institucionales** previos a los partidos (Art. 50): los clubes envían solicitud por correo electrónico `competiciones@ligapro.ec` con **72 horas de anticipación**. LIGAPRO aprueba o rechaza. Actos autorizados solo hasta **75 minutos** antes del partido. |
| RF-MK03 | El sistema **DEBE** registrar el cumplimiento del uso de **lonas, banderas y elementos de patrocinio** en el campo de juego (Art. 57b), verificado por el Oficial de Patrocinio. |
| RF-MK04 | El Oficial de Patrocinio **DEBE** poder registrar infracciones al Reglamento de Marketing y Patrocinio, con generación automática de la multa correspondiente.                       |
| RF-MK05 | El sistema **DEBE** gestionar la distribución de **chalecos de LIGAPRO** a los equipos al inicio de la temporada (Art. 39), con registro de cantidades entregadas y control de uso obligatorio. |

---

### 5.16 Módulo: Reportes y Estadísticas

#### 5.16.1 Descripción

Genera informes, estadísticas y reportes exportables para los distintos stakeholders del sistema.

#### 5.16.2 Requisitos Funcionales

| ID      | Requisito                                                                                                                                                                             |
|---------|---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| RF-R01  | El sistema **DEBE** generar estadísticas en tiempo real de cada partido: marcador, goles por minuto, tarjetas, sustituciones, posesión (si se integra con data externa).            |
| RF-R02  | El sistema **DEBE** generar el ranking de **goleadores** de cada fase y temporada, con filtros por club, posición y nacionalidad.                                                    |
| RF-R03  | El sistema **DEBE** generar los **informes del Comisario de Juego** en formato PDF, con sello digital. El informe incluye: incidentes, cumplimiento de protocolo, planilla, indumentaria, canchas y observaciones. |
| RF-R04  | El sistema **DEBE** generar informes de **sanciones y multas** por club, filtrables por temporada, fase, tipo de infracción y estado de pago.                                       |
| RF-R05  | El sistema **DEBE** generar un **reporte de asistencia de público** por partido (cuando el dato sea provisto por el club local).                                                     |
| RF-R06  | El sistema **DEBE** permitir exportar cualquier tabla de datos en formatos: **PDF, Excel (.xlsx) y CSV**.                                                                            |
| RF-R07  | El sistema **DEBE** generar el **acta oficial de cada partido** en formato PDF con firma digital del Comisario, incluyendo todos los datos reglamentarios.                           |
| RF-R08  | El sistema **DEBE** generar al final de la temporada un **reporte ejecutivo** de cada serie con: campeón, vicecampeón, clasificados, descendidos, máximo goleador, jugador más amonestado y club más sancionado. |
| RF-R09  | La Dirección de Competiciones **DEBE** poder acceder a un panel de **indicadores de gestión operativa**: porcentaje de planillas enviadas en tiempo, porcentaje de multas pagadas, estadios sin calificación. |
| RF-R10  | El sistema **DEBE** comunicar los resultados finales a la FEF por escrito (a través del sistema) para su reconocimiento y validez ante FIFA y CONMEBOL (Disposición Segunda). |

---

### 5.17 Módulo: Administración del Sistema

#### 5.17.1 Descripción

Gestiona la configuración global del sistema, usuarios, roles, auditoría y parámetros reglamentarios.

#### 5.17.2 Requisitos Funcionales

| ID      | Requisito                                                                                                                                                                             |
|---------|---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| RF-ADM01| El Super Administrador **DEBE** poder crear, editar, activar y desactivar usuarios del sistema, asignando roles y clubes asociados.                                                  |
| RF-ADM02| El sistema **DEBE** permitir definir roles personalizados adicionales a los predefinidos, con una granularidad de permisos por módulo y por acción (ver, crear, editar, eliminar, aprobar). |
| RF-ADM03| El sistema **DEBE** mantener un **log de auditoría completo** e inmutable: usuario, acción, módulo, timestamp, IP, datos anteriores y datos nuevos (para cualquier cambio en datos críticos). |
| RF-ADM04| El sistema **DEBE** permitir configurar **temporadas** con sus fechas de inicio y fin, y la cantidad de equipos por serie. Una temporada es el contexto global de todos los campeonatos. |
| RF-ADM05| El sistema **DEBE** gestionar los **parámetros reglamentarios** configurables: valor del SBU, valor de la UDM, montos de multas, número de tarjetas para suspensión. Cambios requieren aprobación de dos administradores. |
| RF-ADM06| El sistema **DEBE** permitir gestionar la **lista blanca de correos/dominios** autorizados para autenticarse con Google.                                                             |
| RF-ADM07| El sistema **DEBE** enviar **notificaciones automáticas por correo electrónico** (Gmail API o SMTP) a los destinatarios correspondientes para: designaciones de árbitros, aprobación/rechazo de solicitudes, sanciones, suspensiones de jugadores, vencimiento de certificados. |
| RF-ADM08| El sistema **DEBE** permitir configurar el correo oficial de competiciones `competiciones@ligapro.ec` como remitente de notificaciones automáticas (Art. 6).                         |
| RF-ADM09| El sistema **DEBE** soportar **copias de seguridad automáticas** diarias de la base de datos, con retención de 90 días, y restauración verificable.                                 |
| RF-ADM10| El sistema **DEBE** mantener un estado de **salud del sistema** visible para el Super Administrador: uptime, consumo de recursos, errores críticos en tiempo real.                  |

---

## 6. Requisitos No Funcionales

### 6.1 Rendimiento

| ID     | Requisito                                                                                                                                               |
|--------|---------------------------------------------------------------------------------------------------------------------------------------------------------|
| RNF-01 | El tiempo de respuesta de cualquier página o endpoint de la API **NO DEBE** superar **2 segundos** bajo carga normal (hasta 200 usuarios concurrentes). |
| RNF-02 | Las tablas de posiciones y estadísticas en tiempo real **DEBEN** actualizarse con un retraso máximo de **5 segundos** desde el registro del evento.      |
| RNF-03 | La generación de reportes PDF complejos (actas de partido, informes de temporada) **NO DEBE** superar **10 segundos**.                                   |
| RNF-04 | El sistema **DEBE** soportar un pico de **500 usuarios concurrentes** (ej: durante la FASE FINAL) sin degradación significativa del rendimiento.         |
| RNF-05 | El tiempo de carga inicial de la aplicación (First Contentful Paint) **NO DEBE** superar **3 segundos** en una conexión de 10 Mbps.                     |

### 6.2 Disponibilidad y Confiabilidad

| ID     | Requisito                                                                                                                                               |
|--------|---------------------------------------------------------------------------------------------------------------------------------------------------------|
| RNF-06 | El sistema **DEBE** garantizar una disponibilidad del **99.5%** mensual (equivalente a máximo 3.6 horas de inactividad mensual).                        |
| RNF-07 | El sistema **DEBE** contar con un plan de recuperación ante desastres con un **RTO (Recovery Time Objective) de 4 horas** y un **RPO (Recovery Point Objective) de 1 hora**. |
| RNF-08 | El sistema **DEBE** implementar redundancia en la capa de base de datos (replicación primario/secundario) y en la capa de aplicación (al menos 2 instancias). |
| RNF-09 | Los logs de auditoría **DEBEN** ser almacenados en un sistema separado e inmutable, con retención mínima de **5 años**.                                 |

### 6.3 Seguridad

| ID     | Requisito                                                                                                                                               |
|--------|---------------------------------------------------------------------------------------------------------------------------------------------------------|
| RNF-10 | Toda la comunicación entre el cliente y el servidor **DEBE** estar cifrada con **TLS 1.3** o superior.                                                 |
| RNF-11 | Las contraseñas de emergencia del Super Administrador **DEBEN** ser almacenadas con hash **bcrypt** (factor de coste mínimo 12).                        |
| RNF-12 | El sistema **DEBE** implementar protección contra las vulnerabilidades del **OWASP Top 10**: inyección SQL, XSS, CSRF, IDOR, etc.                       |
| RNF-13 | Todos los endpoints de la API **DEBEN** implementar **rate limiting**: máximo 100 peticiones por minuto por usuario autenticado; máximo 20 por minuto para endpoints de autenticación por IP. |
| RNF-14 | Los datos personales de jugadores, médicos y staff **DEBEN** ser tratados conforme a la **Ley Orgánica de Protección de Datos Personales** del Ecuador. |
| RNF-15 | El sistema **DEBE** implementar **Content Security Policy (CSP)** estricto para prevenir ataques XSS.                                                  |
| RNF-16 | Los tokens JWT internos **DEBEN** usar el algoritmo **RS256** (clave asimétrica). Las claves privadas se rotan cada 90 días.                            |

### 6.4 Usabilidad

| ID     | Requisito                                                                                                                                               |
|--------|---------------------------------------------------------------------------------------------------------------------------------------------------------|
| RNF-17 | El sistema **DEBE** ser **responsivo**: funcionar correctamente en pantallas de escritorio (≥1280px), tablet (768–1279px) y móvil (320–767px).          |
| RNF-18 | El sistema **DEBE** cumplir con el estándar **WCAG 2.1 nivel AA** de accesibilidad web.                                                                |
| RNF-19 | El sistema **DEBE** implementar confirmaciones de acción para operaciones irreversibles (eliminar, cancelar partidos, aplicar sanciones) mediante modales de confirmación. |
| RNF-20 | Los mensajes de error **DEBEN** ser descriptivos y en español, indicando la causa del error y la acción correctiva recomendada.                         |
| RNF-21 | El sistema **DEBE** implementar un sistema de notificaciones in-app (toast notifications) para confirmaciones de acciones exitosas y alertas de error. |

### 6.5 Mantenibilidad

| ID     | Requisito                                                                                                                                               |
|--------|---------------------------------------------------------------------------------------------------------------------------------------------------------|
| RNF-22 | El código fuente **DEBE** estar documentado con comentarios técnicos en español o inglés, siguiendo los estándares del lenguaje empleado.               |
| RNF-23 | El sistema **DEBE** implementar un pipeline de CI/CD con pruebas automáticas (unitarias, integración, e2e) que se ejecuten en cada push al repositorio. |
| RNF-24 | La cobertura de pruebas unitarias **DEBE** ser mínimo del **80%** en la capa de lógica de negocio (backend).                                           |
| RNF-25 | El sistema **DEBE** contar con variables de entorno externalizadas (sin secretos en código fuente), gestionadas con un servicio de gestión de secretos. |

---

## 7. Requisitos de Interfaz

### 7.1 Interfaces de Usuario

- **Framework Frontend**: React.js (o Vue.js) con TypeScript.
- **Componentes UI**: Sistema de diseño personalizado basado en tokens de color de LIGAPRO (azul marino, amarillo, blanco), con componentes accesibles.
- **Tablas de datos**: Paginación del lado del servidor, filtros por columna, ordenamiento, búsqueda global.
- **Formularios**: Validación en tiempo real con mensajes de error inline.
- **Gráficos**: Biblioteca de gráficos (Chart.js o Recharts) para estadísticas y KPIs.
- **Exportación**: Generación de PDF en el servidor (pdfmake o Puppeteer); Excel con ExcelJS.

### 7.2 Interfaces de Software (APIs Externas)

| Sistema Externo              | Tipo de Interfaz     | Propósito                                                    |
|------------------------------|----------------------|--------------------------------------------------------------|
| Google OAuth 2.0             | REST/OIDC            | Autenticación de usuarios                                    |
| Google Gmail API             | REST                 | Envío de notificaciones por correo                           |
| Servicio de SMS (opcional)   | REST (Twilio/AWS SNS)| Notificaciones urgentes a árbitros y oficiales               |
| Almacenamiento en la nube    | REST (AWS S3/GCS)    | Almacenamiento de fotos, PDFs, certificados y credenciales   |
| FEF (futuro)                 | REST API             | Intercambio de datos de árbitros y resultados oficiales      |

### 7.3 Interfaces de Hardware

No se requieren interfaces de hardware específicas. El sistema es accedido desde cualquier dispositivo con navegador web compatible.

### 7.4 Interfaces de Comunicación

- **Protocolo**: HTTPS (TLS 1.3) para todas las comunicaciones.
- **API Backend**: REST API con respuestas en JSON.
- **Tiempo real**: WebSockets para actualizaciones de marcador y notificaciones in-app.
- **Email**: SMTP o Gmail API para notificaciones automáticas.

---

## 8. Modelo de Datos

### 8.1 Entidades Principales

```
┌─────────────────────────────────────────────────────────────────────┐
│                     MODELO DE ENTIDADES (Simplificado)              │
│                                                                     │
│  Usuario (id, googleId, email, nombre, foto, estado)                │
│     │                                                               │
│     ├── tiene muchos ──> Rol (id, nombre, descripción)              │
│     └── pertenece a ──> Club (en caso de Delegado)                  │
│                                                                     │
│  Temporada (id, año, fechaInicio, fechaFin, estado)                 │
│     │                                                               │
│     └── tiene muchas ──> Competición (id, serie, temporadaId)       │
│                               │                                     │
│                               └── tiene muchas ──> Fase (id, nombre,│
│                                                        puntos=0,    │
│                                                        estado)      │
│                                                                     │
│  Club (id, nombre, ruc, ciudad, logoUrl, estado, esFilial)          │
│     │                                                               │
│     ├── tiene muchos ──> Jugador (id, nombre, cedula, posición,     │
│     │                             estado, clubId)                   │
│     ├── tiene muchos ──> CuerpoTecnico (id, nombre, rol, estado)    │
│     └── tiene muchos ──> UniformeRegistrado (id, tipo, colores,     │
│                                               fotoUrl)              │
│                                                                     │
│  Estadio (id, nombre, ciudad, capacidad, tipoCesped,                │
│           certificadoVAR, estadoCalificacion)                       │
│                                                                     │
│  Partido (id, fechaHora, clubLocalId, clubVisitanteId,              │
│           estadioId, faseId, estado, minutoSuspension)              │
│     │                                                               │
│     ├── tiene una ──> PlanillaJuego (id, firmadoPor, enviadaEn,     │
│     │                                estado)                       │
│     │      │                                                        │
│     │      └── tiene muchos ──> PlanillaJugador (titular/suplente)  │
│     │                                                               │
│     ├── tiene uno ──> Resultado (id, golesLocal, golesVisitante,    │
│     │                            estado)                            │
│     │                                                               │
│     ├── tiene muchos ──> Tarjeta (id, jugadorId, tipo, minuto,      │
│     │                              multa)                           │
│     ├── tiene muchos ──> Gol (id, jugadorId, minuto, tipo)          │
│     ├── tiene muchos ──> Sustitucion (id, sale, entra, minuto)      │
│     └── tiene muchos ──> Incidente (id, tipo, minuto, descripción)  │
│                                                                     │
│  Arbitro (id, nombre, licencia, categoria, estado)                  │
│  Designacion (id, partidoId, arbitroId, rol, estado)                │
│                                                                     │
│  Sancion (id, clubId/jugadorId, tipo, monto, estado, recurso)       │
│  AuditLog (id, userId, accion, modulo, timestamp, ip, datos)        │
└─────────────────────────────────────────────────────────────────────┘
```

### 8.2 Consideraciones de Integridad de Datos

- Todas las entidades incluyen campos `creadoEn`, `actualizadoEn` y `creadoPor` (userId).
- Los registros de sanciones, tarjetas e incidentes son **inmutables** una vez confirmados por el Comisario; solo la Dirección de Competiciones puede modificarlos con trazabilidad.
- Los resultados de partidos validados por el Comisario no pueden ser alterados sin un proceso de rectificación formal, que queda registrado en el log de auditoría.

---

## 9. Restricciones y Reglas de Negocio

| ID    | Regla de Negocio                                                                                                                                 | Fuente Reglamentaria |
|-------|--------------------------------------------------------------------------------------------------------------------------------------------------|----------------------|
| RN-01 | Un partido de la FASE FINAL solo puede disputarse si los clasificados no están en las posiciones 15° o 16° de la Tabla Acumulada.                 | Art. 13              |
| RN-02 | Si el mismo club gana la FASE UNO y la FASE DOS, es automáticamente campeón sin disputar FASE FINAL.                                             | Art. 12              |
| RN-03 | Una planilla de juego no puede ser modificada una vez entregada al Comisario.                                                                    | Art. 45              |
| RN-04 | Un club filial no puede ascender; el ascenso pasa al siguiente mejor ubicado.                                                                    | Art. 19              |
| RN-05 | Los tarjetas amarillas no se transfieren entre fases de la Serie A y Serie B.                                                                    | Art. 91              |
| RN-06 | Un estadio con césped artificial debe tener el FIFA QUALITY PRO vigente para ser calificado.                                                     | Art. 51              |
| RN-07 | No puede haber replay en las pantallas del estadio durante un partido.                                                                           | Art. 65              |
| RN-08 | El árbitro no puede iniciar el partido sin que todos los equipos del horario unificado estén en cancha (espera máxima 5 min).                    | Art. 27              |
| RN-09 | Si falta el sistema VAR durante el partido, el partido continúa sin VAR, no se suspende.                                                         | Art. 97              |
| RN-10 | Un jugador expulsado antes de la suspensión de un partido no puede ser sustituido en la reanudación.                                             | Art. 79f             |
| RN-11 | Ningún club puede ceder su localía bajo ninguna circunstancia.                                                                                   | Disp. Sexta/Séptima  |
| RN-12 | Las multas por incumplimientos reiterados escalan automáticamente (Serie A: US$2,000; Serie B: US$1,000).                                        | Disp. Quinta         |
| RN-13 | Solo pueden estar en el banco de suplentes máximo 22 personas (12 jugadores + 10 staff) (Art. 63).                                              | Art. 63              |
| RN-14 | La planilla debe contener obligatoriamente 1 médico y 1 director técnico con su firma (Art. 45).                                                 | Art. 45              |

---

## 10. Glosario

| Término                  | Definición en el contexto del sistema                                                                    |
|--------------------------|----------------------------------------------------------------------------------------------------------|
| **Temporada**            | Año calendario del campeonato (ej: temporada 2024, 2025).                                                |
| **Fase**                 | Subdivisión del campeonato Serie A: FASE UNO, FASE DOS, FASE FINAL.                                    |
| **Programación**         | Conjunto de partidos programados para una fecha determinada en el fixture.                               |
| **Planilla de juego**    | Documento digital con la nómina de jugadores (23) y staff (10) inscritos para un partido específico.    |
| **Tabla Acumulada**      | Tabla que suma los puntos de la FASE UNO y FASE DOS para determinar clasificación, descenso y localía.  |
| **Tabla de Posiciones**  | Clasificación de clubes por puntos, diferencia de goles y demás criterios para cada fase.               |
| **Club Filial**          | Club satélite de otro club, que no puede ascender aunque ocupe posición de ascenso.                     |
| **Comisario de Juego**   | Oficial de LIGAPRO que supervisa todos los aspectos operativos de una programación.                     |
| **VAR**                  | Video Assistant Referee; sistema de revisión de jugadas controvertidas por árbitro asistente de video.  |
| **VOR**                  | Video Operation Room; sala donde opera el equipo de VAR durante el partido.                             |
| **SBU**                  | Salario Básico Unificado; unidad de multa para ciertas sanciones reglamentarias.                        |
| **UDM**                  | Unidad Deportiva de Multa; importe fijado por el Comité Directivo de LIGAPRO.                           |
| **Credencial Digital**   | Documento PDF con QR emitido por el sistema que autoriza el acceso a un oficial o medio de comunicación.|
| **Horario Unificado**    | Formato en que todos los partidos que pueden afectar clasificación/descenso se juegan simultáneamente.  |
| **EPTS**                 | Dispositivos electrónicos de seguimiento del rendimiento del jugador (permitidos para jugadores).       |

---

## 11. Apéndices

### Apéndice A: Flujo Completo del Ciclo de Vida de un Partido

```
[1. Configuración]
    Temporada activa → Serie → Fase → Fixture generado

[2. Programación]
    Dirección de Competiciones asigna fecha/hora/estadio
    → Notificación a clubes (≥15 días antes)
    → Designación de árbitros (FEF) y oficiales (LIGAPRO)

[3. Pre-Partido (72h antes)]
    → Solicitud de actos institucionales (si aplica)
    → Reunión virtual de uniformes (48h antes)
    → Acuerdo de colores registrado en sistema

[4. Pre-Partido (Día del partido)]
    → Club visitante confirma llegada (12h antes)
    → Equipos en estadio (90 min antes)
    → Planilla generada y enviada (70 min antes)
    → Identificación de jugadores en camerino
    → Protocolo de irrigación registrado
    → Revisión de césped (Comisario + Árbitro)
    → Reunión de coordinación (si aplica, Art. 83)

[5. Calentamiento (45 min antes)]
    → Equipos en cancha con chalecos LIGAPRO
    → Pasabolas en posición
    → Equipos se retiran a vestuarios (20 min antes)

[6. Ceremonia (9 min 20 seg antes – inicio)]
    → Canción oficial → Himno oficial → Ingreso árbitros
    → Ingreso equipos → Saludo → Foto oficial

[7. Partido]
    → Registro en tiempo real: goles, tarjetas, sustituciones
    → Control de banco de suplentes (máx. 22 personas)
    → Hidratación (si aplica, min ~30 y ~75)
    → Descanso (15 min + 5 min tolerancia)
    → Incidentes: suspensiones, bengalas, objetos

[8. Post-Partido]
    → Devolución de camerinos (acta de recepción)
    → Control de dopaje (jugadores sorteados)
    → Informes de Comisario, Delegado de Seguridad, Oficial de Patrocinio
    → Acta oficial firmada digitalmente
    → Actualización automática de: tabla de posiciones, tarjetas, multas, suspensiones

[9. Disciplina Post-Partido]
    → Revisión de infracciones del informe del Comisario
    → Generación automática de multas aplicables
    → Notificación a clubes infractores
    → Plazo para recurso disciplinario (según Reglamento)
```

### Apéndice B: Multas Automáticas Generadas por el Sistema

| Infracción                                               | Monto         | Artículo |
|----------------------------------------------------------|---------------|----------|
| Incumplimiento acuerdo de uniformes (por parte)         | US$500        | Art. 30  |
| Club sin uniformes el día del partido                   | Pérdida 3-0 + multa | Art. 30 |
| Número de camiseta incorrecto (máx. US$1,500)          | US$500 c/u   | Art. 33  |
| Ropa térmica color incorrecto                           | US$500 c/u   | Art. 34  |
| Nombre/apodo incorrecto en camiseta (máx. US$1,500)    | US$500 c/u   | Art. 35  |
| No uso de parche LIGAPRO                                | US$500 c/u   | Art. 38  |
| Condición de césped incumplida                          | US$500        | Art. 51  |
| Balón oficial no utilizado                              | US$500 c/u   | Art. 53  |
| Pasabolas insuficientes o incumplimiento                | US$500 c/u   | Art. 54  |
| Chaleco incorrecto / tiempo de calentamiento            | US$500 c/u   | Art. 55  |
| Incumplimiento protocolo de ceremonia                   | US$500 c/u   | Art. 58  |
| Ingreso de personas no autorizadas al campo             | US$500 c/u   | Art. 59  |
| Acto institucional sin autorización                     | US$500 c/u   | Art. 50  |
| No asistencia a reunión de coordinación                 | US$500        | Art. 83  |
| Sin botiquín médico                                     | US$500        | Art. 87d |
| Sin camilleros certificados                             | US$500        | Art. 87e |
| Tarjeta amarilla (Serie A)                              | USD 20        | Art. 91  |
| Tarjeta amarilla (Serie B)                              | USD 10        | Art. 91  |
| Expulsión (Serie A)                                     | USD 100       | Art. 91  |
| Expulsión (Serie B)                                     | USD 50        | Art. 91  |
| Infracción reincidente Serie A                          | US$2,000 c/u | Disp. 5ª |
| Infracción reincidente Serie B                          | US$1,000 c/u | Disp. 5ª |
| Acceso no autorizado a Sala VOR                         | 3 SBU         | Art. 96  |
| Falla VAR por infraestructura del club                  | 3 SBU         | Art. 97  |
| Infraestructura VAR adicional incumplida                | 2 SBU         | Art. 95  |

### Apéndice C: Pila Tecnológica Recomendada

| Capa                | Tecnología Recomendada                                                   |
|---------------------|--------------------------------------------------------------------------|
| **Frontend**        | React 18 + TypeScript + Vite + TailwindCSS + React Query + Zustand      |
| **Backend**         | Node.js + Express (o NestJS) + TypeScript                               |
| **Base de Datos**   | PostgreSQL 15 (relacional, transacciones ACID)                          |
| **ORM**             | Prisma ORM                                                               |
| **Autenticación**   | Google OAuth 2.0 (openid-client) + JWT (jsonwebtoken) + Passport.js     |
| **Tiempo Real**     | Socket.IO o Server-Sent Events (SSE)                                    |
| **Email**           | Nodemailer + Gmail API o Amazon SES                                     |
| **Almacenamiento**  | Google Cloud Storage o Amazon S3 (fotos, PDFs, credenciales)            |
| **PDF**             | Puppeteer (server-side rendering) o PDFKit                              |
| **Excel**           | ExcelJS                                                                 |
| **Infraestructura** | Docker + Docker Compose + Nginx (reverse proxy)                         |
| **CI/CD**           | GitHub Actions                                                          |
| **Monitoreo**       | Sentry (errores) + Grafana + Prometheus (métricas)                      |
| **Testing**         | Jest + Supertest (backend) + Vitest + Testing Library (frontend)        |

---

*Documento generado el Mayo 2026. Versión 1.0.0.*
*Basado en el Reglamento de Competiciones LIGAPRO – Versión Julio 2023.*
*Toda modificación a este documento debe ser aprobada por la Dirección de Tecnología y la Dirección de Competiciones de LIGAPRO.*
