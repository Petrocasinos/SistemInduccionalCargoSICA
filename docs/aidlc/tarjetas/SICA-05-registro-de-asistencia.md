# [TARJETA] SICA-05 · Agenda del área y registro de asistencia

> Como responsable de área, quiero ver las sesiones de mi área y registrar si la inducción se dio para dejar constancia.

## Fuente
AIDLC-P02 §1, alcance 6 y 7 · §12, R-01 · §13, historia 5

## Clasificación de riesgo
- Nivel: Medio (propuesta, sin confirmar)
- Factor determinante: permisos e integridad: el registro es la evidencia de la inducción.
- Propuso (líder técnico): {{pendiente}}
- Confirmó (dueño funcional): {{pendiente}}

## Criterios de aceptación
- [ ] CA1. El responsable ve las sesiones de sus áreas, con las que tienen registro pendiente de primero.
- [ ] CA2. De cada persona ve nombre, cargo, área de destino y horario; no ve documento, correo ni teléfono.
- [ ] CA3. Al abrir la URL de una sesión de otra área recibe un 404 y no se revela ningún dato.
- [ ] CA4. Marca una sesión como «realizada» o «no realizada». Para «no realizada» la observación es obligatoria.
- [ ] CA5. No puede registrar el resultado antes de la hora de inicio de la sesión.
- [ ] CA6. El registro guarda quién lo hizo y cuándo, aunque sea un responsable distinto del programado.
- [ ] CA7. Una vez registrado, el responsable no puede cambiar el resultado.
- [ ] CA8. Bienestar puede corregir un resultado indicando el motivo; el resultado original queda en el historial.
- [ ] CA9. Si dos responsables registran la misma sesión a la vez, solo vale el primero y el segundo recibe un aviso.

## Nota de impacto y diseño (propuesta para el líder técnico)
- Las consultas se filtran siempre por las áreas del usuario en el servidor.
- El registro bloquea la fila de la sesión (`select_for_update`) y comprueba que siga «programada».
- La corrección de Bienestar usa la auditoría de SICA-02.
- **Pruebas:** Integración de aislamiento entre áreas, con pruebas negativas; unitarias de estados y horas; concurrencia de dos registros.
- **Fuera de esta tarjeta:** Confirmación o firma de la persona nueva (excluida en el plan §1) y adjuntos.
- **Dependencias:** SICA-04.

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
| SICA-05.a | ¿Puede registrar cualquier responsable del área o solo el programado? | Cualquiera del área, para que una ausencia no frene el registro | Bienestar | {{pendiente}} |
| SICA-05.b | ¿Quién puede corregir un registro equivocado? | Solo Bienestar, con motivo | Bienestar | {{pendiente}} |
