# SPEC-003: Experiencia de Cepillado Guiada

## Objetivo
Ejecutar una rutina de cepillado dental con temporizador real dividido en 4 cuadrantes y mensajes adaptados al rango etario.

## Reglas de Negocio
- Rutina estructurada en 4 cuadrantes (Superior Derecho, Superior Izquierdo, Inferior Izquierdo, Inferior Derecho) de 30 segundos cada uno (2 minutos total).
- Controles funcionales para iniciar, pausar, reanudar y finalizar sesión.
- Mensajes motivacionales y lenguaje visual adaptados al `ageGroup` (`3-5`, `6-8`, `9-12`).
- Al completarse los 4 cuadrantes, habilitar obligatoriamente el paso de captura fotográfica.
