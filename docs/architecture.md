# Arquitectura del Sistema — HappyBee

## 1. Visión General
HappyBee está desarrollada en **Flutter** (Dart) bajo una arquitectura modular por capas (`core`, `services`, `screens`) conectada a servicios cloud reales de **Firebase**.

## 2. Capas del Proyecto
- **`lib/core/theme/`:** Centraliza la identidad visual oficial (paleta de colores, temas Material 3 y tipografías `Heatwood` y `LouisGeorgeCafe`).
- **`lib/services/`:** Encapsula la comunicación con `FirebaseAuth` (`auth_service.dart`) y `CloudFirestore` (`firestore_service.dart`).
- **`lib/screens/`:** Vistas organizadas por dominio funcional (`auth`, `home`, `profile`, `brushing`, `history`).

## 3. Decisión Técnica sobre Almacenamiento de Evidencia Fotográfica
Dado que **Firebase Storage** requiere actualmente actualizar a un plan de facturación de pago (Blaze), y con el objetivo de mantener la arquitectura 100% operativa en el plan gratuito **Spark**, las fotografías reales capturadas desde la cámara nativa se comprimen en resolución optimizada (`ResolutionPreset.low`) y se serializan en formato **Base64** directamente dentro del documento de sesión en **Cloud Firestore**, manteniendo el aislamiento y seguridad mediante Firebase Security Rules.
