# Tarjetas del incremento 1 · Agenda y asistencia

Borradores redactados con apoyo de Claude (Claude Code) el 2026-12-28 a partir del plan [AIDLC-P02](../AIDLC-P02.md). **Ninguna cumple Ready todavía.**

| Tarjeta | Riesgo propuesto | Depende de |
| --- | --- | --- |
| [SICA-01 · Ingreso con Google Workspace y perfiles](SICA-01-ingreso-google-y-perfiles.md) | Alto | D-04 (cliente OAuth autorizado por el administrador de Google Workspace). |
| [SICA-02 · Áreas y responsables](SICA-02-areas-y-responsables.md) | Medio | Perfiles de SICA-01. D-05 (listado real) hace falta para cargar los datos, no para construir. |
| [SICA-03 · Registro de nuevo ingreso](SICA-03-registro-de-ingreso.md) | Medio | SICA-01 y SICA-02. D-02 (Jurídica) no impide construir, pero bloquea cargar datos reales en producción. |
| [SICA-04 · Programar la agenda de inducción](SICA-04-programar-agenda.md) | Medio | SICA-02 y SICA-03. |
| [SICA-05 · Agenda del área y registro de asistencia](SICA-05-registro-de-asistencia.md) | Medio | SICA-04. |
| [SICA-06 · Seguimiento de Bienestar](SICA-06-seguimiento-de-bienestar.md) | Medio | SICA-05. |

## Qué falta para Ready

- Cerrar G1: alcance aceptado por Bienestar y Sistemas (plan §1).
- Confirmar el riesgo de cada tarjeta: lo propone el líder técnico y Bienestar confirma el impacto. En SICA-01, además, interviene Seguridad si queda en Alto.
- Responder las decisiones que están al final de cada tarjeta.
- Revisar la nota de diseño (líder técnico) y confirmar que el tamaño cabe en el objetivo de dos semanas (equipo).

## Cómo pasarlas a GitHub

1. Crear un issue con la plantilla «Tarjeta de cambio (AIDLC)».
2. Usar la primera línea del archivo como título, sin el `#`, y reemplazar el cuerpo por el resto.
3. Desde ese momento la fuente es el issue: borrar aquí el archivo para no mantener dos versiones (manual §2).
