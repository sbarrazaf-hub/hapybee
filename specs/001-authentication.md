# SPEC-001: Autenticación de Apoderado

## Objetivo
Permitir el registro, inicio de sesión y cierre de sesión seguro de apoderados utilizando Firebase Authentication.

## Reglas de Negocio
- El acceso se realiza mediante correo electrónico válido y contraseña de mínimo 6 caracteres.
- Se debe validar formato de correo y campos vacíos antes de enviar la petición a Firebase.
- Mostrar mensajes de error comprensibles en español ante credenciales inválidas, correo en uso o fallos de red.
- Redirigir automáticamente al flujo principal si existe sesión activa (`StreamBuilder` sobre `authStateChanges()`).
- Bloquear el acceso a rutas protegidas si el usuario no está autenticado.
