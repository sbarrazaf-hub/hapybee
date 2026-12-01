# SPEC-004: Captura de Evidencia Fotográfica Real

## Objetivo
Validar el término de la rutina mediante captura fotográfica real desde la cámara nativa del dispositivo Android.

## Reglas de Negocio
- Uso exclusivo del hardware de cámara (`camera` plugin); prohibida la selección desde galería o imágenes estáticas.
- Solicitar y validar permisos de cámara mediante `permission_handler`, mostrando mensaje claro si son denegados.
- Permitir previsualizar la foto capturada y confirmar o repetir la toma antes de guardar la sesión en Firestore.
