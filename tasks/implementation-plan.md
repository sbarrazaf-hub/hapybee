# Plan de Implementación — HappyBee MVP

## Hito 1: Fundación SDD, Marca y Firebase
- [x] Creación de estructura de carpetas del proyecto (`specs/`, `tasks/`, `docs/`, `assets/`, `screenshots/`).
- [x] Definición de requisitos (`requirements.md`) y especificaciones (`001` a `005`).
- [x] Integración de paleta cromática, logotipos y tipografías oficiales (`Heatwood` y `Louis George Cafe Bold`).
- [x] Configuración de Firebase (`Authentication` y `Cloud Firestore`) con protección de credenciales en `.gitignore`.

## Hito 2: Autenticación Real
- [x] Pantalla de bienvenida con identidad visual HappyBee.
- [x] Registro, inicio y cierre de sesión de apoderados con validaciones y mensajes de error en español.
- [x] Protección de rutas reactiva mediante `StreamBuilder` sobre `authStateChanges()`.

## Hito 3: Perfil Infantil y Rutina de Cepillado con Cámara Real
- [x] Creación y edición de perfil infantil (`children`) con cálculo automático de etapa (`3-5`, `6-8`, `9-12`).
- [x] Temporizador real dividido en 4 cuadrantes dentales con controles de inicio, pausa, reanudación y finalización.
- [x] Integración de cámara nativa real (`camera` + `permission_handler`) con previsualización y captura de evidencia.

## Hito 4: Historial, Calendario, Seguridad y Entrega
- [x] Listado histórico de sesiones, pantalla de detalle con fotografía y calendario mensual de días cumplidos.
- [x] Implementación de Firebase Security Rules para aislamiento de datos por apoderado.
- [x] Documentación técnica completa, capturas reales en dispositivo físico y recursos para Google Play Store.
