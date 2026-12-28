# [TARJETA] SICA-01 · Ingreso con Google Workspace y perfiles

> Como usuario de Bienestar o responsable de área, quiero ingresar con mi cuenta corporativa de Google para usar SICA sin otra contraseña y ver solo lo que mi perfil permite.

## Fuente
AIDLC-P02 §1, alcance 1 y 2 · §13, historia 1

## Clasificación de riesgo
- Nivel: Alto (propuesta, sin confirmar)
- Factor determinante: permisos. Esta tarjeta define quién entra y qué puede hacer; el manual (§4) clasifica como Alto lo que afecta autorizaciones. El plan propone Medio para el proyecto: el líder técnico debe resolver la diferencia (D-01).
- Propuso (líder técnico): {{pendiente}}
- Confirmó (dueño funcional): {{pendiente}}

## Criterios de aceptación
- [ ] CA1. Un usuario registrado y activo ingresa con su cuenta de Google del dominio corporativo y llega a la página inicial de su perfil.
- [ ] CA2. Una cuenta de Google de otro dominio es rechazada, aunque su correo esté registrado en SICA.
- [ ] CA3. Una cuenta del dominio corporativo que no está registrada en SICA es rechazada con un mensaje que indica a quién pedir acceso. No se crea ningún usuario.
- [ ] CA4. Un usuario desactivado no puede ingresar, y si tenía una sesión abierta pierde el acceso en su siguiente petición.
- [ ] CA5. Existen dos perfiles: Bienestar y Responsable de área. Un usuario sin perfil no accede a ninguna función.
- [ ] CA6. Quien abre directamente la URL de una función que no es de su perfil recibe un 403; quien no ha ingresado va a la pantalla de ingreso.
- [ ] CA7. Si el usuario cancela en Google o Google falla, vuelve a la pantalla de ingreso con un mensaje claro y sin sesión abierta.
- [ ] CA8. Cerrar sesión termina la sesión de SICA.
- [ ] CA9. Cada ingreso exitoso y cada rechazo queda en el registro del sistema con fecha y motivo, sin tokens ni secretos.

## Nota de impacto y diseño (propuesta para el líder técnico)
- Biblioteca candidata: `django-allauth` con el proveedor Google. Antes de adoptarla, comprobar que soporta Django 6.1.
- El dominio se valida en el servidor con el dato `hd` que firma Google; no basta con mirar cómo termina el correo.
- El usuario se registra antes por correo y en el primer ingreso se vincula al identificador estable de Google (`sub`).
- Los perfiles son grupos de Django. La autorización se comprueba en el servidor en cada vista, no solo ocultando menús.
- El ID y el secreto del cliente OAuth van en variables de entorno.
- `/admin/` conserva ingreso con contraseña solo para la cuenta técnica de Sistemas.
- **Pruebas:** Integración con respuestas simuladas de Google para cada criterio, con énfasis en los rechazos; prueba manual con el cliente OAuth real. Por ser Alto: validación por alguien distinto del autor, revisión de Seguridad y recuperación ensayada.
- **Fuera de esta tarjeta:** Pantalla para administrar usuarios: en este incremento Sistemas los registra en `/admin/`.
- **Dependencias:** D-04 (cliente OAuth autorizado por el administrador de Google Workspace).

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
| SICA-01.a | ¿Cuál es el dominio corporativo autorizado? ¿Hay más de uno? | Un solo dominio | Administrador de Google Workspace | {{pendiente}} |
| SICA-01.b | ¿Quién pide y quién aprueba el acceso de un usuario nuevo? | Bienestar lo pide y Sistemas lo registra | Bienestar y Sistemas | {{pendiente}} |
| SICA-01.c | Si D-04 se demora, ¿se divide la tarjeta? | Sí: primero los perfiles con usuarios de prueba, para no frenar SICA-02 a SICA-06, y luego Google | Líder técnico | {{pendiente}} |
