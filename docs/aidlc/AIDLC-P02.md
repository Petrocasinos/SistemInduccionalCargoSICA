# Plan de proyecto AIDLC — SICA · Sistema de Inducción al Cargo

*AIDLC-P02 · Basado en AIDLC-M01 v0.3 — Flujo Maestro de Desarrollo*

> **Guía de lectura (borrar al aprobar el plan)**
>
> - Origen de cada sección: **[M]** lo exige el manual v0.3; **[P]** es una decisión de este plan; **[v0.4]** es una práctica opcional adoptada.
> - Precedencia: el manual AIDLC-M01 v0.3 es la norma. Si este plan lo contradice, prevalece el manual.
> - Los `{{pendiente: ...}}` son datos que nadie ha confirmado todavía. Lo marcado como *Propuesta* lo redactó el asistente de IA y requiere decisión humana.

---

## 0 Control documental

| Campo | Valor |
| --- | --- |
| Código | AIDLC-P02 |
| Proyecto | SICA · Sistema de Inducción al Cargo · Repositorio: https://github.com/Petrocasinos/SistemInduccionalCargoSICA |
| Modalidad | Nuevo |
| Base metodológica | AIDLC-M01 v0.3 |
| Prácticas v0.4 adoptadas | C-06 registro IA |
| Versión y fecha | 0.1 · 2026-12-14 |
| Estado | Borrador |
| Elaboró | Área de Sistemas · Auxiliar de Sistemas (desarrollador) {{pendiente: nombre}}, con apoyo de Claude (Claude Code) |
| Revisó | Líder técnico: {{pendiente: nombre}} · Representante de negocio (Bienestar): {{pendiente: nombre}} |
| Aprobó | Líder de Sistemas: {{pendiente: nombre del Coordinador de Sistemas y Desarrollo}} · Fecha: {{pendiente}} · Evidencia: {{pendiente: enlace}} |

---

## 1 Iniciativa · G0 Idea, G1 Alcance [M]

| Campo | Valor |
| --- | --- |
| Necesidad o problema | Cuando una persona nueva llega a la oficina principal, las áreas le explican qué hacen en la empresa (inducción al cargo). Hoy falta coordinación: no hay una agenda clara de qué área explica, cuándo y quién lo hace, y la programación se improvisa. |
| Solicitante | Bienestar · {{pendiente: nombre}} |
| Dueño funcional | Bienestar · {{pendiente: nombre}} |
| Objetivo | Programar y controlar la ruta de inducción por áreas de cada persona que ingresa a la oficina principal. |
| Resultado esperado | Cada ingreso tiene una agenda de inducción programada con las áreas que le corresponden, y cada área deja registro de la inducción dada. Bienestar ve en un solo lugar en qué va cada persona. |
| Alcance | *Propuesta según lo conversado:* (1) ingreso al sistema con cuentas corporativas de Google Workspace; (2) usuarios de Bienestar y responsables de área; (3) catálogo de áreas de la oficina principal y sus responsables; (4) registro manual de nuevos ingresos por parte de Bienestar; (5) programación de la agenda de inducción por áreas (fecha, hora, área, responsable); (6) consulta de la agenda por cada responsable de área; (7) registro de asistencia o cumplimiento por área; (8) seguimiento del estado de la inducción de cada ingreso; (9) avisos por correo o Google Calendar a los responsables. |
| Exclusiones y límites | *Propuesta, a confirmar con Bienestar:* inducción en sedes y casinos; material o contenido de cada área; evaluaciones, certificados y encuestas de satisfacción; integración con nómina u otro sistema de RR. HH. (los ingresos se registran a mano); acceso de la persona nueva y del jefe inmediato; datos sensibles (fotos, firma manuscrita, huella u otra biometría). Las exclusiones que Bienestar quiera para más adelante se tratan como candidatas para una línea base posterior. |
| Prioridad | {{pendiente: Alta / Media / Baja, con justificación de Bienestar}} |
| Riesgo inicial | Medio (preliminar · ver sección 3) |
| Criterios de éxito | Todo ingreso a la oficina principal tiene su agenda de inducción programada en SICA y la asistencia registrada en cada área de su ruta. Indicador: ingresos del periodo con inducción completa registrada / ingresos del periodo × 100. Meta: {{pendiente: % y periodo, los define Bienestar}}. |
| Línea base | LBV-SICA-001 · Estado: preliminar · Enlace: este documento, sección 1 |

**Aceptación del alcance (cierre de G1):** negocio {{pendiente: nombre de Bienestar, fecha}} · Sistemas {{pendiente: nombre, fecha}}.

> G1 no está cerrado hasta que Bienestar y Sistemas acepten este alcance y sus exclusiones.

---

## 3 Clasificación de riesgo [M]

> *Propuesta preliminar del asistente de IA.* Según el manual (§4), el líder técnico propone el nivel y el dueño funcional confirma el impacto. Se aplica el mayor riesgo de los factores.

| Factor | Descripción en este proyecto | Nivel |
| --- | --- | --- |
| Datos (personales, sensibles, biometría) | Datos personales de quien ingresa: nombre, número de documento, correo, teléfono, cargo, área, jefe y fecha de ingreso. Datos de usuarios internos (Bienestar y responsables). No hay datos sensibles ni biométricos. Se alojan en un VPS de un tercero. | Medio |
| Dinero (valores económicos, reglas de cobro) | No aplica: el sistema no maneja valores económicos. | Bajo |
| Permisos y autorizaciones | Dos perfiles con alcances distintos: Bienestar administra ingresos y agendas; cada responsable de área ve y registra solo lo de su área. Autenticación delegada en Google Workspace. | Medio |
| Continuidad del servicio | Si el sistema no está disponible, la inducción puede coordinarse a mano mientras se recupera. | Bajo |
| Integraciones | Inicio de sesión con Google Workspace (OAuth) y avisos por correo o Google Calendar. | Medio |
| Dificultad de recuperación | Perder la base de datos borra la evidencia de las inducciones. Se mitiga con respaldos verificados del VPS. | Medio |
| **Nivel del proyecto** | | **Medio (preliminar)** |

Propuso: {{pendiente: líder técnico, fecha}} · Confirmó: {{pendiente: dueño funcional, fecha}} · Seguridad: no obligatoria en nivel Medio (§4).

**Controles adicionales al mínimo común, según el manual:**

| Nivel | Controles |
| --- | --- |
| Bajo | Nota breve de impacto, pruebas focalizadas y revisión par. |
| Medio | Diseño de impacto, pruebas de integración y regresión del flujo afectado. |
| Alto | Validación independiente, pruebas negativas, de concurrencia cuando procedan y recuperación ensayada; aceptación del responsable del proceso. |
| Crítico | Revisión de Seguridad y privacidad, decisiones jurídicas aplicables y autorización expresa del líder de Sistemas para liberar. |

> Las tarjetas pueden tener un nivel distinto al del proyecto. Si en algún momento se agregan fotos, firma manuscrita o biometría, el nivel pasa a **Crítico** y se requiere concepto de Jurídica antes de construir ese tratamiento.

---

## 4 Roles y responsables [M]

> Este plan no adopta C-03, así que no se usa la tabla de titular y suplente. Asignación habitual del Área de Sistemas, confirmada por el desarrollador el 2026-12-14; los nombres están pendientes.

| Rol | Responsable | Restricción (manual §4) |
| --- | --- | --- |
| Dueño funcional | Bienestar · {{pendiente: nombre}} | Su aceptación funcional no sustituye la revisión técnica, ni al revés. |
| Líder de Sistemas | Coordinador de Sistemas y Desarrollo · {{pendiente: nombre}} | Aprueba iniciativas y liberaciones; puede delegar por escrito las de riesgo bajo y medio. |
| Líder técnico | Auxiliar de Sistemas · {{pendiente: nombre}} | Define el diseño suficiente y propone el riesgo. Si escribe código, lo revisa otra persona. |
| Equipo de desarrollo | Auxiliar de Sistemas (desarrollador) · {{pendiente: nombre}} | Un revisor distinto del autor valida cada cambio antes de integrarlo. |
| Revisor de código | El auxiliar que no es autor del cambio, o el Coordinador | Nunca es el autor del cambio. |
| Responsable de pruebas | {{pendiente: nombre}} | En nivel Medio puede ser el equipo; en tarjetas Alto o Crítico, distinto del autor. |
| Operación y soporte | Área de Sistemas · {{pendiente: nombre}} | Puede ser un rol del equipo si conserva la autorización independiente. |
| Seguridad | Área de Sistemas | Obligatoria en tarjetas Alto y Crítico. |
| Privacidad y Jurídica | Área jurídica de Petrocasinos | Interviene por el tratamiento de datos personales (sección 9). Las decisiones jurídicas pendientes bloquean el tratamiento. |
| Finanzas | No aplica: el sistema no tiene impacto económico. | — |

**Combinaciones no permitidas:** autor y revisor de un mismo cambio; autor y validador de una tarjeta Alto o Crítico.

**Delegaciones escritas del líder de Sistemas:** {{pendiente: ninguna / riesgo bajo y medio a: nombre · enlace}}

---

## 5 Forma de trabajo [M] [P]

| Aspecto | Definición del proyecto |
| --- | --- |
| Herramienta de tablero | GitHub Projects sobre los Issues del repositorio |
| Estados (manual) | Pendiente → Listo → En curso → En validación → Terminado |
| Marca Bloqueado | Etiqueta con causa, dueño y próxima acción. Un bloqueo alto o crítico se escala el mismo día. |
| Límite de trabajo activo (incluye validación) | {{pendiente: N tarjetas}} |
| Duración del objetivo | 2 semanas (valor de partida del manual) |
| Coordinación diaria | Actualización asíncrona en el tablero de GitHub |
| Revisión del tablero e indicadores | Semanal · {{pendiente: día}} |
| Demostración y retrospectiva | Al cierre de cada objetivo, con Bienestar · una mejora con responsable |
| Repositorio y estrategia de ramas | GitHub · ramas de ambiente `dev`, `qa` y `prod` (creadas el 2026-12-16). *Propuesta de flujo:* ramas cortas por tarjeta (`feature/<id>-<slug>`) desde `dev`, integración a `dev` por pull request con revisión; promoción `dev` → `qa` → `prod` por pull request; a `prod` solo entra lo que tiene autorización P. {{pendiente: protección de ramas en GitHub}} |
| Integración continua | GitHub Actions · instalación, `ruff` (estilo), `python manage.py check` y pruebas automatizadas en cada pull request |
| Stack | Python / Django · PostgreSQL en desarrollo, CI y producción (decidido el 2026-12-15 por el equipo de desarrollo) |
| Ambientes | Desarrollo: equipos del área · Pruebas: {{pendiente: definir dónde}} · Producción: VPS contratado {{pendiente: proveedor y ubicación}} |
| Seguimiento de liberaciones | Preparada → Autorizada → Desplegada → Estable |

---

## 6 Ready y Done del proyecto [M]

### 6.1 Ready: listo para construir (control R)

- [ ] Necesidad y origen identificados; dueño, prioridad y alcance del incremento claros.
- [ ] Criterios de aceptación observables, con reglas y escenarios relevantes de error acordados.
- [ ] Riesgo e impacto en datos, permisos, seguridad y operación evaluados.
- [ ] Dependencias y decisiones que condicionan la solución resueltas; la investigación pendiente delimitada como tarea de exploración.
- [ ] Diseño suficiente, enfoque de pruebas y datos de prueba previstos; estrategia de migración y recuperación si aplica.
- [ ] Tamaño compatible con un incremento corto y capacidad del equipo confirmada.

Ajustes del proyecto: ninguno.

### 6.2 Done: terminado (control Q)

- [ ] Código integrado con revisión de otro profesional, sin autoaprobación; compilación y pruebas automatizadas aprobadas sobre la versión resultante.
- [ ] Criterios de aceptación comprobados con resultados enlazados; integración y regresión del flujo afectado según el riesgo.
- [ ] Análisis de seguridad pertinentes ejecutados; hallazgos resueltos o con aceptación válida de riesgo; sin bloqueos obligatorios.
- [ ] Documentación, configuración, auditoría y observabilidad actualizadas; migraciones verificadas cuando existan.
- [ ] Criterios funcionales validados con el mecanismo acordado con negocio; evidencias, revisiones IA aplicables y trazabilidad completas.

**Mecanismo de aceptación funcional acordado:** {{pendiente: demostración al cierre del objetivo / validación delegada en: nombre de Bienestar}}

Ajustes del proyecto: ninguno.

---

## 7 Liberación y operación · G7, G8 [M]

> El manual exige definir estos parámetros, pero no fija valores. Este plan no adopta C-05, así que el equipo los define.

| Parámetro | Valor en este proyecto |
| --- | --- |
| Ventana de observación tras liberar | {{pendiente}} |
| Recuperación antes de liberar | {{pendiente: p. ej., reversión probada en ambiente de pruebas para nivel Medio}} |
| Aviso a usuarios afectados (Bienestar y responsables de área) | {{pendiente}} |
| Ventana de atribución (indicador Fallos de cambio) | {{pendiente}} |

- **Responsable de despliegue:** {{pendiente: nombre}}
- **Verificaciones de salud:** {{pendiente: p. ej., página de inicio de sesión responde, inicio de sesión con Google funciona, agenda de un ingreso de prueba visible}}
- **Umbrales para detener o revertir:** {{pendiente: p. ej., falla el inicio de sesión o no se puede registrar asistencia}}
- **Respaldo previo:** {{pendiente: copia de la base de datos antes de cada despliegue; dónde se guarda y cómo se verifica}}
- **Canal de comunicación a usuarios:** correo corporativo (Google Workspace) {{pendiente: confirmar}}
- **Cierre de G8:** lo cierra Operación con conformidad funcional; los pendientes pasan al backlog con dueño.

**Cambios urgentes:** se vinculan al incidente y llevan revisión independiente, prueba focalizada, autorización y recuperación antes de desplegar. El análisis de causa y la documentación se completan en 2 días hábiles (referencia del manual). La urgencia no elimina bloqueos de seguridad, privacidad ni integridad.

---

## 8 Uso de IA [M] [v0.4: C-06]

| Aspecto | Definición del proyecto |
| --- | --- |
| Herramientas autorizadas por Sistemas | Claude (Claude Code) · {{pendiente: plan o licencia}} |
| Finalidad autorizada | Análisis, generación de código, revisión y documentación |
| Datos permitidos | Sintéticos o contexto minimizado: código, esquemas, nombres de áreas y datos de prueba inventados |
| Datos prohibidos (manual) | Secretos, credenciales, documentos de identidad, imágenes y plantillas biométricas. En SICA: no usar números de documento, correos ni teléfonos reales de empleados; no compartir el archivo `.env` ni las credenciales OAuth de Google o del VPS. |
| Acceso, retención y condiciones del proveedor verificadas | {{pendiente: Sí · fecha · enlace}} |
| Privilegio de los asistentes | No autorizan ni ejecutan cambios en producción por iniciativa propia; no tienen acceso al VPS de producción. |
| Revisión IA en R, Q y P | En una ejecución separada de la generación; la disposición la decide un revisor humano. |

Registro por revisión IA: ver Anexo C (formato C-06). Si la IA no está disponible o no es apropiada, se hace una revisión manual equivalente y se deja constancia.

---

## 9 Datos y cumplimiento [M] [P]

| Pregunta | Respuesta |
| --- | --- |
| ¿Trata datos personales? | Sí: nombre, número de documento, correo, teléfono, cargo, área, jefe inmediato y fecha de ingreso de la persona nueva; nombre y correo corporativo de los usuarios internos. |
| ¿Trata datos sensibles o biométricos? | No. |
| ¿Requiere concepto de Jurídica? | {{pendiente: confirmar}} · *Propuesta:* sí, por tratar datos personales de empleados y alojarlos en un VPS de un tercero (posible encargado del tratamiento). |
| Autorización de titulares y finalidad | {{pendiente: Jurídica confirma si la autorización del contrato laboral cubre esta finalidad}} |
| Decisiones jurídicas pendientes | Concepto sobre el tratamiento y sobre el VPS de un tercero → bloquea cargar datos reales en producción mientras esté pendiente. |
| Retención y acceso a datos del sistema | {{pendiente: cuánto tiempo se conservan los registros de inducción y quién puede consultarlos}} |

> Marco de referencia en Colombia: régimen general de protección de datos personales (Ley 1581 de 2012 y su reglamentación). Jurídica confirma su aplicación.

---

## 10 Trazabilidad y registros [M]

| Registro | Dónde vive | Plantilla |
| --- | --- | --- |
| 1 Iniciativa | Este plan, sección 1 · `docs/aidlc/AIDLC-P02.md` | — |
| 2 Tarjeta de cambio | Issues de GitHub en el tablero del proyecto | Anexo A |
| 3 Liberación | GitHub Releases + issue de liberación | Anexo B |

- **Cadena mínima**, recorrible en ambos sentidos: necesidad o sección de alcance → tarjeta y criterios → cambio de código → prueba y ejecución → versión → despliegue.
- **Convenciones de enlace:** commits y pull requests citan `#<issue>`; cada pull request enlaza su tarjeta y la ejecución de CI; cada release lista las tarjetas incluidas y la versión (etiqueta `vX.Y.Z`).
- **Retención y acceso al historial:** {{pendiente}}
- **Excepciones y riesgos aceptados:** se registran en la tarjeta o en la iniciativa con motivo, mitigación, aprobador competente y vencimiento.

---

## 11 Seguimiento [M]

**Vista consolidada (Control Tower):** GitHub Projects del repositorio · actualizada de forma asíncrona y revisada semanalmente.

| Indicador | Fuente | Responsable | Frecuencia |
| --- | --- | --- | --- |
| Tiempo de ciclo (mediana En curso → Terminado; tiempo bloqueado aparte) | GitHub Projects | {{pendiente}} | Semanal |
| Entrega aceptada (% de requisitos de LBV-SICA-001 aceptados) | Tarjetas y aceptación funcional | {{pendiente}} | Semanal |
| Fallos de cambio (% de despliegues con incidente o recuperación no planificada) | Releases e incidentes | {{pendiente}} | Por periodo |
| Restauración del servicio (mediana por severidad) | Incidentes | {{pendiente}} | Por incidente |
| Control y trazabilidad (% de tarjetas terminadas con controles y evidencia) | Tarjetas y pull requests | {{pendiente}} | Semanal |

> Un bloqueo obligatorio se muestra en rojo aunque los demás indicadores sean favorables. Las métricas describen el sistema de trabajo, no califican a las personas.

---

## 12 Riesgos, dependencias y decisiones abiertas [P]

| ID | Tipo | Descripción | Impacto | Responsable | Fecha límite | Estado |
| --- | --- | --- | --- | --- | --- | --- |
| D-01 | Decisión | Confirmar el nivel de riesgo del proyecto. La propuesta inicial es Medio, pero el manual (§4) clasifica como Alto lo que afecta autorizaciones, y la tarjeta SICA-01 se propone en Alto: definir si el factor «Permisos» y el proyecto suben a Alto. | Define los controles de cada tarjeta. | Líder técnico propone · Bienestar confirma | {{pendiente}} | Abierta |
| D-02 | Decisión | Concepto de Jurídica sobre el tratamiento de datos personales y el alojamiento en un VPS de un tercero. | Bloquea cargar datos reales en producción. | Jurídica | {{pendiente}} | Abierta |
| D-03 | Dependencia | Datos del VPS contratado: proveedor, ubicación del servidor, respaldos, acceso y quién lo administra. | Define despliegue, recuperación y la consulta a Jurídica. | Líder de Sistemas | {{pendiente}} | Abierta |
| D-04 | Dependencia | Autorización del administrador de Google Workspace para crear el cliente OAuth y enviar avisos por correo o Calendar. | Bloquea el inicio de sesión. | Área de Sistemas | {{pendiente}} | Abierta |
| D-05 | Dependencia | Listado de áreas de la oficina principal, sus responsables y la ruta de inducción por cargo o área de destino. | Bloquea la programación de agendas. | Bienestar | {{pendiente}} | Abierta |
| D-06 | Decisión | Valores de liberación (sección 7), meta del criterio de éxito (sección 1), prioridad y exclusiones definitivas. | Necesarios para cerrar G1 y para la primera liberación. | Bienestar y Líder de Sistemas | {{pendiente}} | Abierta |
| D-07 | Decisión | Motor de base de datos: **PostgreSQL** en todos los ambientes (decidido el 2026-12-15 por el equipo de desarrollo; versión de producción por definir con el VPS). Sigue abierto: dónde vive el ambiente de pruebas. | Afecta CI, pruebas y despliegue. | Líder técnico | {{pendiente}} | Motor decidido · ambiente de pruebas abierto |
| R-01 | Riesgo | Las áreas no registran la inducción en el sistema y se pierde la evidencia. | No se cumple el criterio de éxito. | Bienestar | — | Abierto · mitigación: avisos y vista de pendientes por área |

---

## 13 Primer incremento [P]

- **Objetivo del primer incremento:** Bienestar programa la agenda de inducción de un nuevo ingreso por las áreas de la oficina principal, y cada responsable de área registra que la dio.
- **Historias candidatas** (*propuesta*; el dueño funcional las ordena):
  1. Como usuario de Bienestar o responsable de área, ingreso con mi cuenta de Google Workspace y veo solo lo que mi perfil permite.
  2. Como Bienestar, administro el catálogo de áreas de la oficina principal y sus responsables.
  3. Como Bienestar, registro un nuevo ingreso con sus datos y su área de destino.
  4. Como Bienestar, programo la agenda de inducción del ingreso: áreas, fecha, hora y responsable de cada sesión.
  5. Como responsable de área, consulto mis sesiones programadas y registro si la inducción se dio.
  6. Como Bienestar, veo el estado de la inducción de cada ingreso (programada, en curso, completa) y las áreas pendientes.
  7. *(Siguiente incremento)* Los responsables reciben un aviso por correo o una invitación de Google Calendar al programarse una sesión.
- **Tarjetas:** borradores de las historias 1 a 6 en [docs/aidlc/tarjetas/](tarjetas/README.md), pendientes de Ready.
- **Fecha objetivo:** {{pendiente: AAAA-MM-DD, dos semanas desde el inicio del objetivo}}
- **Criterio de éxito del plan:** al cierre, Bienestar demuestra con datos de prueba el recorrido completo de un ingreso: registro, agenda programada, asistencia registrada por cada área e inducción marcada como completa.

---

## 14 Aprobación del plan [M]

| Rol | Nombre | Decisión | Fecha | Evidencia |
| --- | --- | --- | --- | --- |
| Líder técnico (revisión) | | | | |
| Representante de negocio · Bienestar (revisión) | | | | |
| Líder de Sistemas (aprobación) | | | | |

---

## Anexo A · Plantilla de tarjeta de cambio [M]

```markdown
### {{ID}} · {{Título}}
- Fuente: {{necesidad / sección de alcance / incidente}}
- Responsable: {{nombre}} · Revisor: {{nombre distinto del autor}}
- Riesgo: {{Bajo/Medio/Alto/Crítico}} · Propuso: {{líder técnico}} · Confirmó: {{dueño funcional}}
- Estado: {{Pendiente/Listo/En curso/En validación/Terminado}} · Bloqueado: {{No / causa · dueño · próxima acción}}

**Criterios de aceptación**
- [ ] {{criterio observable}}

**Ready (R)**: {{checklist 6.1 o enlace}} · Fecha: {{...}}
**Done (Q)**: {{checklist 6.2 o enlace}} · Fecha: {{...}}

**Enlaces**: diseño o nota de impacto {{...}} · código/PR {{...}} · pruebas {{...}} · aceptación {{...}}
**Decisiones y excepciones**: {{...}}
**Revisiones IA**: {{Anexo C}}
```

## Anexo B · Plantilla de liberación [M]

```markdown
### Liberación {{versión}} · {{AAAA-MM-DD}}
- Tarjetas incluidas: {{IDs}}
- Nivel de riesgo (el mayor de las tarjetas): {{...}}
- Autorizó (P): {{nombre}} · Responsable de despliegue: {{nombre}}
- Respaldo: {{verificado / no aplica}} · Recuperación: {{ensayada / documentada}}
- Aviso a usuarios: {{fecha · canal}}
- Verificaciones de salud: {{resultado}}
- Ventana de observación: {{inicio → fin}} · Umbrales de reversión: {{...}}
- Estado: Preparada → Autorizada → Desplegada → Estable
- Cierre G8: {{Operación · fecha · conformidad funcional}}
- Incidentes y aprendizajes: {{enlaces}}
```

## Anexo C · Registro de revisión asistida por IA [M] [v0.4: C-06]

```markdown
- Punto de control: {{R / Q / P}}
- Herramienta y modelo: {{...}}
- Versión de instrucciones: {{...}}
- Material revisado: {{commit / versión / enlace}} (ejecución separada de la generación)
- Fecha: {{AAAA-MM-DD}}
- Hallazgos (cada uno con su criterio, archivo o evidencia): {{...}}
- Disposición humana: {{aceptado / descartado / pendiente de verificar}} · Responsable: {{...}}
- Revisión manual equivalente (si no se usó IA): {{quién · motivo}}
```
