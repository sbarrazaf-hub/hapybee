# Plan de Pruebas — HappyBee MVP (Dispositivo Físico Android)

| ID | Caso de Prueba | Resultado Esperado | Estado |
| :--- | :--- | :--- | :--- |
| **CP-01** | Registro e inicio de sesión válido con Firebase Auth | Acceso concedido al Home y persistencia de sesión | Aprobado |
| **CP-02** | Validación de errores en Login (correo inválido / clave corta) | Mensaje de error claro en español sin cierre inesperado | Aprobado |
| **CP-03** | Protección de ruta sin sesión activa | Redirección automática a pantalla de Bienvenida | Aprobado |
| **CP-04** | Creación y edición de perfil infantil (edad 3 a 12 años) | Almacenamiento en Firestore y asignación de `ageGroup` | Aprobado |
| **CP-05** | Ejecución de temporizador por 4 cuadrantes (pausa/reanudar) | Cambio dinámico de cuadrante y mensaje según edad | Aprobado |
| **CP-06** | Captura de fotografía con cámara real del Galaxy A07 | Solicitud de permiso, vista previa real y guardado en Firestore | Aprobado |
| **CP-07** | Visualización de historial, detalle con foto y calendario | Renderizado correcto de foto capturada y días cumplidos | Aprobado |
