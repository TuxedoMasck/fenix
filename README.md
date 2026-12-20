# Fénix | Sistema de Gestión y Notificación Universitaria

> proyecto creado para la **UAM Cuajimalpa**.

Fénix es una plataforma móvil diseñada para resolver la fragmentación de la comunicación institucional. El sistema centraliza la gestión de cursos, notificaciones académicas y acceso a servicios estudiantiles en una sola interfaz segura y eficiente.

## Galería de la Aplicación (MVP)

| Acceso Seguro | Panel Principal | Interacción Social |
| :---: | :---: | :---: |
| ![Login](docs/login.png) | ![Principal](docs/principal.png) | ![Redes](docs/redes.png) |

## Logro Técnico e Integración
Este proyecto representa un ciclo de desarrollo completo (Full-Stack), desde el diseño de la base de datos relacional hasta la implementación de la interfaz móvil. 

**Características principales:**
- **Autenticación Robusta:** Flujo de inicio de sesión seguro vinculado a perfiles de usuario.
- **Arquitectura de Base de Datos:** Implementación en Supabase con lógica de seguridad a nivel de fila (RLS).
- **Gestión de Cursos:** Sistema dinámico para que profesores emitan notificaciones y alumnos consulten su oferta académica.
- **Enfoque en UX:** Interfaz limpia con acceso rápido a herramientas esenciales (Calendario, Credencial Digital).

## Stack Tecnológico
- **Frontend:** Flutter & Dart (Arquitectura desacoplada).
- **Backend:** Supabase (PostgreSQL).
- **Gestión de Estado:** `Provider` para una reactividad eficiente.
- **Seguridad:** Manejo de variables de entorno para protección de credenciales.

## Contexto, Lecciones Aprendidas y Deuda Técnica

Fénix es un **MVP Full-Stack desarrollado en solitario en ~3 semanas** (37 de 40 commits) como uno de mis primeros proyectos con **Dart y Flutter**, priorizando resolver un flujo real de comunicación para la **UAM Cuajimalpa** bajo las restricciones del plan gratuito de Supabase.

Tras una auditoría técnica posterior de cara a producción, estos son los puntos de mejora identificados:

- **Privacidad de credenciales (Storage):** El bucket `registration-pdfs` actualmente utiliza `getPublicUrl`. En producción debe migrarse a un **bucket privado con URLs firmadas** de corta expiración y validación de tamaño/MIME real en servidor.
- **Separación de capas y repositorios:** Varias clases `ChangeNotifier` repiten consultas a `Perfiles` y `courses`, y algunos métodos reciben `BuildContext` para navegar. El siguiente refactor natural es extraer una capa de `Repositories` y mover la navegación fuera de la lógica de estado.
- **Fuente única de verdad:** Unificar `avatar_url` (actualmente en `userMetadata`) con el resto de datos de perfil en la tabla `Perfiles`.
- **Seguridad en filtros de consultas:** Reemplazar la interpolación de strings en `.or(...)` dentro de `NotificacionesLogic` por filtros parametrizados o una función RPC/RLS en PostgreSQL.
- **Módulos en roadmap / stub:** `InterfazCredencial` (visor PDF/QR) y el envío de tickets en `AyudaLogic` / `InterfazCrearReporte` se mantienen como prototipos visuales/simulados.
- **Validación institucional:** El alta de profesores/alumnos contempla validación manual vía correo como reemplazo temporal ante la falta de acceso a Servicios Escolares; en producción se integraría SSO institucional.
---
