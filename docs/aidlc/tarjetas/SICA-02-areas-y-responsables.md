# [TARJETA] SICA-02 · Áreas y responsables

> Como Bienestar, quiero administrar las áreas de la oficina principal y sus responsables para saber a quién programar en cada inducción.

## Fuente
AIDLC-P02 §1, alcance 3 · §13, historia 2

## Clasificación de riesgo
- Nivel: Medio (propuesta, sin confirmar)
- Factor determinante: permisos. Asignar un responsable le da acceso a las sesiones de esa área.
- Propuso (líder técnico): {{pendiente}}
- Confirmó (dueño funcional): {{pendiente}}

## Criterios de aceptación
- [ ] CA1. Bienestar crea un área con nombre y la ve en el listado.
- [ ] CA2. No se permiten dos áreas con el mismo nombre, sin distinguir mayúsculas ni espacios sobrantes.
- [ ] CA3. Bienestar asigna y retira responsables de un área. Solo puede elegir usuarios activos con perfil Responsable de área.
- [ ] CA4. Un área sin responsables se muestra marcada como «sin responsable».
- [ ] CA5. Bienestar desactiva un área: deja de ofrecerse para sesiones nuevas y conserva sus sesiones e historial.
- [ ] CA6. Un área con sesiones no se puede eliminar, solo desactivar.
- [ ] CA7. Al retirar a un responsable, deja de ver las sesiones de esa área; lo que ya registró conserva su nombre.
- [ ] CA8. Un responsable de área no puede ver ni modificar este catálogo (403).
- [ ] CA9. Cada creación, cambio o desactivación guarda quién lo hizo y cuándo.

## Nota de impacto y diseño (propuesta para el líder técnico)
- Nueva aplicación `induction` con el modelo `Area` (nombre, activa) y una relación de varios a varios con `User`.
- Unicidad del nombre garantizada en la base de datos, no solo en el formulario.
- Aquí se define el mecanismo de auditoría (quién, qué y cuándo) que reutilizan SICA-03 a SICA-05.
- **Pruebas:** Unitarias de las reglas de nombre y desactivación; integración de permisos por perfil. Datos: áreas y usuarios ficticios.
- **Fuera de esta tarjeta:** Rutas predefinidas por cargo o área de destino (incremento 2).
- **Dependencias:** Perfiles de SICA-01. D-05 (listado real) hace falta para cargar los datos, no para construir.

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
| SICA-02.a | ¿Un área puede tener varios responsables? ¿Una persona puede responder por varias áreas? | Sí a ambas | Bienestar | {{pendiente}} |
| SICA-02.b | ¿Quién mantiene el catálogo? | Bienestar | Bienestar | {{pendiente}} |
