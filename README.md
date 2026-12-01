# 🐝 HappyBee — MVP Móvil Android

Aplicación móvil nativa desarrollada en **Flutter** y **Firebase** para acompañar, guiar y registrar la rutina diaria de cepillado dental en niños de 3 a 12 años bajo la supervisión de sus apoderados.

---

## 📱 Funcionalidades Principales

- **Autenticación segura y protección de rutas:** Registro, inicio y cierre de sesión de apoderados mediante **Firebase Authentication**, con redirección automática mediante `StreamBuilder` sobre `authStateChanges()`.
- **Gestión de perfil infantil:** Creación y edición del perfil del niño (nombre, edad entre 3 y 12 años y cálculo automático de rango etario `3–5`, `6–8` o `9–12`) almacenado en **Cloud Firestore**.
- **Experiencia de cepillado guiada por 4 cuadrantes:** Temporizador real de 2 minutos dividido en 4 cuadrantes dentales (30 segundos cada uno), con controles de inicio, pausa, reanudación y mensajes motivacionales adaptados a la etapa del niño.
- **Evidencia fotográfica real:** Integración nativa con la cámara del dispositivo Android (`camera` + `permission_handler`) para capturar una fotografía real de validación al finalizar el cepillado.
- **Historial y calendario de logros:** Listado de sesiones completadas por usuario, vista de detalle con fecha, duración y fotografía capturada, además de un calendario mensual visual que destaca los días cumplidos.

---

## 🏗️ Arquitectura y Decisiones Técnicas

El proyecto sigue una arquitectura modular organizada por responsabilidades:

- **`lib/core/theme/`:** Paleta de colores oficial (*Amarillo Abeja*, *Miel Dorada*, *Marrón Café*, *Crema Suave* y *Verde Menta*) y tipografías de marca (`Heatwood` y `Louis George Cafe Bold`).
- **`lib/services/`:** Servicios desacoplados para autenticación (`auth_service.dart`) y operaciones en tiempo real con Cloud Firestore (`firestore_service.dart`).
- **`lib/screens/`:** Vistas divididas por dominio funcional (`auth`, `home`, `profile`, `brushing`, `history`).

> **Nota sobre almacenamiento de evidencia:** Para mantener el proyecto 100% operativo bajo el plan gratuito *Spark* de Firebase (sin requerir plan de facturación *Blaze* para Cloud Storage), las fotografías reales capturadas con la cámara nativa se optimizan en baja resolución y se serializan en formato Base64 dentro del documento de sesión en Cloud Firestore, protegidas mediante Firebase Security Rules.

---

## 📂 Documentación SDD del Proyecto

- [Requisitos Funcionales y No Funcionales](requirements.md)
- [Especificaciones Funcionales (SPEC 001–005)](specs/)
- [Plan de Implementación](tasks/implementation-plan.md)
- [Plan de Pruebas](tasks/test-plan.md)
- [Arquitectura del Sistema](docs/architecture.md)
- [Modelo de Base de Datos](docs/database-model.md)
- [Guía de Instalación y Ejecución](docs/installation.md)
- [Manual de Usuario](docs/user-manual.md)
- [Ficha de Publicación Google Play Store](assets/play-store/store-listing.md)

---

## 🚀 Instalación y Ejecución Local

1. **Clonar el repositorio:**
   ```bash
   git clone https://github.com/sbarrazaf-hub/hapybee
   cd happybee
