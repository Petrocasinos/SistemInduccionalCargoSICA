# [TARJETA] SICA-06 · Seguimiento de Bienestar

> Como Bienestar, quiero ver en qué va la inducción de cada ingreso y qué áreas faltan para hacer seguimiento a tiempo.

## Fuente
AIDLC-P02 §1, alcance 8 y criterio de éxito · §12, R-01 · §13, historia 6

## Clasificación de riesgo
- Nivel: Medio (propuesta, sin confirmar)
- Factor determinante: cambio funcional que consulta datos personales. No modifica información.
- Propuso (líder técnico): {{pendiente}}
- Confirmó (dueño funcional): {{pendiente}}

## Criterios de aceptación
- [ ] CA1. Bienestar ve todos los ingresos con su estado y su avance, por ejemplo «3 de 5 áreas».
- [ ] CA2. **Sin programar:** el ingreso no tiene sesiones.
- [ ] CA3. **Programada:** tiene sesiones y ninguna tiene resultado.
- [ ] CA4. **En curso:** alguna sesión tiene resultado y falta al menos un área por realizar.
- [ ] CA5. **Completa:** cada área de su agenda tiene una sesión realizada.
- [ ] CA6. Si un área tuvo una sesión «no realizada» y otra posterior «realizada», cuenta como realizada.
- [ ] CA7. Al abrir un ingreso, Bienestar ve por área el estado, la fecha, quién registró y la observación.
- [ ] CA8. Bienestar filtra por estado y por rango de fecha de ingreso.
- [ ] CA9. Las sesiones cuya hora ya pasó y no tienen resultado se destacan con su área y responsable.
- [ ] CA10. Si Bienestar agrega un área a una inducción completa, el estado vuelve a «en curso».
- [ ] CA11. Un responsable de área no accede a esta vista (403).

## Nota de impacto y diseño (propuesta para el líder técnico)
- El estado se calcula en la consulta a partir de las sesiones; no se guarda, para que no haya dos datos que se contradigan.
- Listado paginado, con un número de consultas a la base que no crece con la cantidad de ingresos.
- **Pruebas:** Unitarias de cada estado y sus cambios; integración de filtros y permisos; recorrido completo con datos ficticios, que sirve para la demostración del §13.
- **Fuera de esta tarjeta:** Exportar y reporte del indicador de éxito por periodo (incremento 2).
- **Dependencias:** SICA-05.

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
| SICA-06.a | ¿Son correctas las reglas de los cuatro estados? | Las de los criterios. «Sin programar» no está en el plan; se agrega para que ningún ingreso quede olvidado | Bienestar | {{pendiente}} |
