# Modelo de Datos — Cloud Firestore

## Colecciones Principales

### 1. `users/{uid}`
- `name` (String): Nombre del apoderado.
- `email` (String): Correo electrónico registrado.
- `createdAt` (Timestamp): Fecha de creación de la cuenta.

### 2. `children/{childId}`
- `parentUid` (String): UID del apoderado propietario (clave de seguridad).
- `name` (String): Nombre o apodo del niño/a.
- `age` (Number): Edad entre 3 y 12 años.
- `ageGroup` (String): Rango etario (`"3-5"`, `"6-8"` o `"9-12"`).
- `createdAt` / `updatedAt` (Timestamp): Marcas de tiempo.

### 3. `brushing_sessions/{sessionId}`
- `parentUid` (String): UID del apoderado propietario.
- `childId` (String): ID del perfil infantil asociado.
- `childName` (String): Nombre del niño/a al momento de la sesión.
- `durationSeconds` (Number): Duración efectiva del cepillado en segundos.
- `status` (String): Estado de la sesión (`"completed"`).
- `photoBase64` (String): Evidencia fotográfica real capturada por cámara nativa codificada en Base64.
- `completedAt` (Timestamp): Fecha y hora exacta de finalización.
