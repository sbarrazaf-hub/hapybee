# SPEC-002: Gestión de Perfil Infantil

## Objetivo
Permitir al apoderado crear y editar el perfil del niño asociado a su cuenta en Cloud Firestore (`children`).

## Reglas de Negocio
- Campos obligatorios: `name` (nombre del niño), `age` (edad entre 3 y 12 años) y `ageGroup` (`3-5`, `6-8` o `9-12`).
- Cada perfil queda vinculado exclusivamente al `parentUid` del apoderado autenticado.
- Si el apoderado aún no tiene perfil creado, se muestra un estado vacío guiado para crearlo.
