# SPEC-005: Historial de Sesiones y Calendario Visual

## Objetivo
Permitir al apoderado consultar el registro histórico de cepillados, revisar la evidencia fotográfica y visualizar días cumplidos.

## Reglas de Negocio
- Listar las sesiones ordenadas por fecha descendente (`completedAt`) filtradas por `parentUid` y `childId`.
- Mostrar vista de detalle con fecha, hora, duración total en segundos y fotografía de evidencia capturada.
- Presentar un calendario visual mensual que destaque los días con al menos una sesión completada.
