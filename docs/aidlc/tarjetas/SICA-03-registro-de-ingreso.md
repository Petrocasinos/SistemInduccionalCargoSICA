# [TARJETA] SICA-03 · Registro de nuevo ingreso

> Como Bienestar, quiero registrar a la persona que ingresa con sus datos y su área de destino para poder programar su inducción.

## Fuente
AIDLC-P02 §1, alcance 4 · §9 · §13, historia 3

## Clasificación de riesgo
- Nivel: Medio (propuesta, sin confirmar)
- Factor determinante: datos personales (documento, correo y teléfono), sin datos sensibles.
- Propuso (líder técnico): {{pendiente}}
- Confirmó (dueño funcional): {{pendiente}}

## Criterios de aceptación
- [ ] CA1. Bienestar registra un ingreso con nombre, documento, correo, teléfono, cargo, área de destino, jefe inmediato y fecha de ingreso, y lo ve en el listado.
- [ ] CA2. Si falta un dato obligatorio o el correo no es válido, el formulario señala el campo y no guarda nada.
- [ ] CA3. No se puede registrar un documento que ya tiene una inducción sin completar; el mensaje enlaza al registro existente.
- [ ] CA4. Una persona que reingresa a la empresa se puede registrar de nuevo, y su inducción anterior se conserva.
- [ ] CA5. El documento se compara sin puntos ni espacios: «1.234.567» y «1234567» son el mismo.
- [ ] CA6. Bienestar corrige los datos de un ingreso, y queda guardado quién cambió qué y cuándo.
- [ ] CA7. Bienestar busca ingresos por nombre o documento.
- [ ] CA8. Un responsable de área no puede ver el listado ni el documento, correo o teléfono de nadie (403 en la URL directa).
- [ ] CA9. El documento, el correo y el teléfono no aparecen en las direcciones URL ni en los registros técnicos del sistema.

## Nota de impacto y diseño (propuesta para el líder técnico)
- Modelo `Ingreso`, con el documento guardado sin puntos ni espacios.
- La URL usa el identificador interno, nunca el documento. La búsqueda se envía por POST para que el documento no quede en la URL.
- El estado de la inducción no se guarda aquí: se calcula a partir de las sesiones (SICA-06).
- **Pruebas:** Unitarias de normalización y duplicados; integración de permisos. Incluir dos registros simultáneos del mismo documento. Datos: solo personas ficticias.
- **Fuera de esta tarjeta:** Carga desde Excel o nómina, y eliminación de registros (depende de la retención que defina Jurídica).
- **Dependencias:** SICA-01 y SICA-02. D-02 (Jurídica) no impide construir, pero bloquea cargar datos reales en producción.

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
| SICA-03.a | ¿Qué datos son obligatorios? ¿Se necesitan de verdad el correo y el teléfono? | Todos obligatorios menos correo y teléfono; retirar los que no se usen | Bienestar, con Jurídica | {{pendiente}} |
| SICA-03.b | ¿Se registra el tipo de documento (cédula, cédula de extranjería, PPT, pasaporte)? | Sí. El plan hoy solo menciona el número | Bienestar | {{pendiente}} |
| SICA-03.c | ¿El jefe inmediato se escribe como texto o se elige de una lista? | Texto, porque los jefes no son usuarios de SICA | Bienestar | {{pendiente}} |
