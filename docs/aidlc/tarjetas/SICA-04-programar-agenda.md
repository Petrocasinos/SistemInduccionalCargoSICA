# [TARJETA] SICA-04 · Programar la agenda de inducción

> Como Bienestar, quiero programar las sesiones de inducción de un ingreso por área, con fecha, hora y responsable, para que cada área sepa cuándo le corresponde.

## Fuente
AIDLC-P02 §1, alcance 5 · §13, historia 4

## Clasificación de riesgo
- Nivel: Medio (propuesta, sin confirmar)
- Factor determinante: cambio funcional central: de la agenda dependen la asistencia y el seguimiento.
- Propuso (líder técnico): {{pendiente}}
- Confirmó (dueño funcional): {{pendiente}}

## Criterios de aceptación
- [ ] CA1. Desde un ingreso, Bienestar agrega sesiones con área, responsable, fecha, hora de inicio y hora de fin, y ve la agenda completa en orden cronológico.
- [ ] CA2. Solo se ofrecen áreas activas y, en cada una, sus responsables activos.
- [ ] CA3. No se guarda una sesión cuya hora de fin no sea posterior a la de inicio, ni una que empiece en el pasado.
- [ ] CA4. No se guarda una sesión que se cruce con otra de la misma persona; el mensaje indica con cuál.
- [ ] CA5. Si la sesión se cruza con otra del mismo responsable, el sistema lo advierte y Bienestar decide si la guarda.
- [ ] CA6. Dos sesiones seguidas (una termina a las 10:00 y la otra empieza a las 10:00) no se consideran cruce.
- [ ] CA7. Bienestar cambia la fecha, hora o responsable de una sesión, o la quita, mientras no tenga resultado registrado.
- [ ] CA8. Si un área quedó como «no realizada», Bienestar puede programarle otra sesión, y la anterior se conserva.
- [ ] CA9. Un responsable de área no puede crear, cambiar ni quitar sesiones (403).
- [ ] CA10. Cada cambio guarda quién lo hizo y cuándo. Las horas se muestran en hora de Colombia.

## Nota de impacto y diseño (propuesta para el líder técnico)
- Modelo `SesionInduccion`: ingreso, área, responsable, inicio, fin, estado (programada, realizada o no realizada) y observación.
- El cruce de la persona se controla en la base de datos (restricción de exclusión de PostgreSQL, que requiere la extensión `btree_gist`) para que dos usuarios a la vez no puedan crearlo.
- Las sesiones «no realizadas» no cuentan para los cruces.
- **Pruebas:** Unitarias de cruces y límites de hora; integración del flujo completo; concurrencia con dos sesiones cruzadas guardadas a la vez.
- **Fuera de esta tarjeta:** Avisos por correo o Calendar y rutas predefinidas (incremento 2).
- **Dependencias:** SICA-02 y SICA-03.

## Ready (R · Listo para construir)
- [ ] Necesidad, dueño, prioridad y alcance del incremento claros
- [ ] Criterios observables y escenarios de error acordados
- [ ] Riesgo e impacto en datos, permisos, seguridad y operación evaluados
- [ ] Dependencias y decisiones bloqueantes resueltas
- [ ] Diseño suficiente, enfoque de pruebas y datos de prueba previstos (migración y recuperación si aplica)
- [ ] Tamaño compatible con un incremento corto

## Done (Q · Validado)
- [ ] Integrado con revisión de otro profesional, sin autoaprobación; CI aprobada
- [ ] Criterios comprobados con resultados enlazados; regresión según riesgo
- [ ] Análisis de seguridad pertinentes; sin bloqueos obligatorios
- [ ] Documentación, configuración, auditoría y observabilidad actualizadas
- [ ] Aceptación funcional con el mecanismo acordado; revisiones IA y trazabilidad completas

## Enlaces
- Diseño o nota de impacto: 
- PR: 
- Pruebas: 
- Aceptación:

## Decisiones y excepciones
Cada propuesta aplica solo si la acepta quien decide.

| ID | Pregunta | Propuesta | Decide | Decisión y fecha |
| --- | --- | --- | --- | --- |
| SICA-04.a | ¿Un responsable puede atender a varias personas nuevas a la vez? | Sí; por eso el cruce del responsable advierte y no bloquea | Bienestar | {{pendiente}} |
| SICA-04.b | ¿Hay áreas obligatorias para todo ingreso? | No en este incremento: Bienestar elige las áreas de cada persona | Bienestar | {{pendiente}} |
| SICA-04.c | ¿Se limita a un horario laboral? | No limitar | Bienestar | {{pendiente}} |
