-- 11-new-courses.sql
-- New demo content built from 15 Grupo TSI videos (TSI Suite / TSI Oracle ERP), authorized by Grupo TSI:
--   modules 7 (Analytics y Reportes) and 8 (Declaraciones y Tributos),
--   courses/exams 10-13 (course 12 in module 1 RR HH, course 13 in module 5 Tesorería),
--   classes 1001-1399 and questions 1001-1399 (block of 100 per course, like 05-demo-content.sql).
-- Texts and exam questions follow what each video shows (Spanish subtitles).
-- Video source: a class plays the self-hosted copy (HOSTED + id_media_video) when its video is READY in
-- tbl_media_video (matched by source_url), otherwise YouTube (id_video). The last block switches the
-- remaining classes to HOSTED once their video is READY, so running the script again completes the switch.
-- Progress rows (tbl_user_course / tbl_user_class / tbl_user_module) are added only for the new courses,
-- for active users that already follow the academy; existing progress is never touched. Users without rows
-- get them on their next login (RegisterUserInit), and on a fresh database nothing is inserted.
-- Idempotent: fixed ids, ON CONFLICT and NOT EXISTS; content rows are refreshed only when the text changes.

-- ------------------------------------------------------------------ modules
INSERT INTO public.tbl_module (id_company, id_module, title, description, markdown_content, url_icon, url_logo, url_background, status, create_at) VALUES
(0, 7, 'Analytics y Reportes', 'ANALYTICS, REPORTES Y ALERTAS', 'Bienvenido al Módulo de Analytics y Reportes del sistema ERP TSI. Aquí aprenderás a consultar la información de tu empresa en reportes listos, a controlar quién puede verlos y a recibirlos automáticamente por correo. Algunos aspectos destacados del módulo incluyen:

- **TSI Analytics:** Reportes de ventas y cotizaciones ya preparados, sin costo adicional y controlados por permisos.

- **TSI Reportes:** Catálogo de reportes que se ejecutan y descargan en Excel, con accesos gestionados por grupos de usuarios.

- **TSI Alertas:** Envío automático de reportes por correo a los usuarios que designes.

¡Dedica menos tiempo a preparar reportes y más a tomar decisiones con ERP TSI!
', '/assets/images/platform/modules/analytics.svg', '', '/assets/images/platform/courses/analytics-reportes.jpg', 'Y', now()),
(0, 8, 'Declaraciones y Tributos', 'DECLARACIONES, TRIBUTOS Y DOCUMENTOS ELECTRÓNICOS', 'Bienvenido al Módulo de Declaraciones y Tributos del sistema ERP TSI. Aquí aprenderás a completar ante SUNAT la baja de los comprobantes electrónicos anulados y a resolver tareas frecuentes con documentos y registros tributarios. Algunos aspectos destacados del módulo incluyen:

- **Comunicación de Baja:** Anulación formal de facturas aceptadas por SUNAT, desde la generación hasta la actualización del CDR.

- **Resumen Diario:** El mismo procedimiento aplicado a la anulación de boletas de venta.

- **Documentos y Registros:** Desbloqueo de documentos en uso y carga masiva de recibos por honorarios con el archivo TXT de SUNAT.

¡Cumple con SUNAT sin complicaciones con ERP TSI!
', '/assets/images/platform/modules/tributos.svg', '', '/assets/images/platform/courses/declaraciones-tributos.jpg', 'Y', now())
ON CONFLICT (id_company, id_module) DO UPDATE SET
    title = EXCLUDED.title, description = EXCLUDED.description, markdown_content = EXCLUDED.markdown_content,
    url_icon = EXCLUDED.url_icon, url_logo = EXCLUDED.url_logo, url_background = EXCLUDED.url_background, update_at = now()
WHERE (tbl_module.title, tbl_module.description, tbl_module.markdown_content, tbl_module.url_icon, tbl_module.url_logo, tbl_module.url_background)
      IS DISTINCT FROM (EXCLUDED.title, EXCLUDED.description, EXCLUDED.markdown_content, EXCLUDED.url_icon, EXCLUDED.url_logo, EXCLUDED.url_background);

-- ------------------------------------------------------------------ exams (8 questions, same pass ratio as the 10-question exams)
INSERT INTO public.tbl_exam (id_company, id_exam, id_course, type_exam, title, description, markdown_content, number_questions, "time", min_score, max_attempts, status, create_at) VALUES
(0, 10, 10, 'QUIZ', 'Analytics y Reportes en TSI Suite', 'Evalúa tus conocimientos sobre TSI Analytics, el panel de control del usuario, los accesos a TSI Reportes y el envío automático de reportes con TSI Alertas.', '', 8, 12, 5, 3, 'Y', now()),
(0, 11, 11, 'QUIZ', 'Declaraciones y Tributos en ERP TSI', 'Evalúa tu dominio de la baja de facturas y boletas ante SUNAT, el desbloqueo de documentos y la carga masiva de recibos por honorarios.', '', 8, 12, 5, 3, 'Y', now()),
(0, 12, 12, 'QUIZ', 'Control de Asistencia y Solicitudes', 'Evalúa tus conocimientos sobre preferencias, enrolamiento facial, ubicaciones remotas, marcación de asistencia y gestión de solicitudes.', '', 8, 12, 5, 3, 'Y', now()),
(0, 13, 13, 'QUIZ', 'Factoring en ERP TSI', 'Evalúa tus conocimientos sobre factoring, letras de cambio, configuraciones contables y las planillas del proceso regular de factoring.', '', 8, 12, 5, 3, 'Y', now())
ON CONFLICT (id_company, id_exam) DO UPDATE SET
    title = EXCLUDED.title, description = EXCLUDED.description, number_questions = EXCLUDED.number_questions,
    "time" = EXCLUDED."time", min_score = EXCLUDED.min_score, max_attempts = EXCLUDED.max_attempts, update_at = now()
WHERE (tbl_exam.title, tbl_exam.description, tbl_exam.number_questions, tbl_exam."time", tbl_exam.min_score, tbl_exam.max_attempts)
      IS DISTINCT FROM (EXCLUDED.title, EXCLUDED.description, EXCLUDED.number_questions, EXCLUDED."time", EXCLUDED.min_score, EXCLUDED.max_attempts);

-- ------------------------------------------------------------------ courses
INSERT INTO public.tbl_course (id_company, id_course, id_module, id_teacher, title, description, markdown_content, url_icon, url_logo, url_background, id_exam, status, create_at) VALUES
(0, 10, 7, 1, 'TSI Analytics y Reportes', 'Conoce las herramientas de análisis y reportes de TSI Suite: el módulo TSI Analytics con reportes de ventas y cotizaciones listos, el panel de control de tu usuario, los accesos al catálogo de TSI Reportes por grupos y el envío automático de reportes por correo con TSI Alertas.', 'Bienvenido al curso de TSI Analytics y Reportes. Aprenderás a aprovechar la información que ya genera tu ERP sin preparar reportes a mano y a decidir quién puede consultarla. Algunos puntos destacados del curso incluyen:

- **Análisis de Ventas:** Reportes listos de ventas y cotizaciones en TSI Analytics.

- **Usuario y Accesos:** Panel de control del usuario y permisos de TSI Reportes por grupos.

- **Alertas por Correo:** Reportes enviados automáticamente cada mañana con TSI Alertas.

¡Toma mejores decisiones con la información de ERP TSI!
', '/assets/images/platform/modules/analytics.svg', '', '/assets/images/platform/courses/analytics-reportes.jpg', 10, 'Y', now()),
(0, 11, 8, 2, 'Declaraciones y Tributos', 'Aprende a dar de baja ante SUNAT los comprobantes electrónicos anulados en el ERP TSI: comunicación de baja para facturas y resumen diario para boletas, con generación, envío y actualización del CDR. Además, desbloquea documentos en uso y registra recibos por honorarios de forma masiva con el TXT de SUNAT.', 'Bienvenido al curso de Declaraciones y Tributos. Aprenderás a completar correctamente ante SUNAT la anulación de tus comprobantes y a agilizar tareas tributarias frecuentes. Algunos puntos destacados del curso incluyen:

- **Facturas:** Anulación interna y comunicación de baja con su ticket y CDR.

- **Boletas:** Anulación mediante el resumen diario.

- **Documentos y Registros:** Desbloqueo de documentos y carga masiva de recibos por honorarios.

¡Mantén tus comprobantes en regla con ERP TSI!
', '/assets/images/platform/modules/tributos.svg', '', '/assets/images/platform/courses/declaraciones-tributos.jpg', 11, 'Y', now()),
(0, 12, 1, 3, 'Control de Asistencia y Solicitudes', 'Gestiona la asistencia y las solicitudes del personal con TSI Suite: preferencias del usuario, enrolamiento facial y ubicaciones remotas, acceso directo en el celular, marcación con autenticación facial y gestión de vacaciones, licencias y permisos con control de saldo.', 'Bienvenido al curso de Control de Asistencia y Solicitudes. Aprenderás a preparar tu usuario para marcar asistencia desde la app y a gestionar las solicitudes del personal en un solo lugar. Algunos puntos destacados del curso incluyen:

- **Configuración:** Preferencias, enrolamiento del rostro y ubicaciones remotas.

- **Marcación:** Acceso directo en el celular y registro de ingreso o salida con autenticación facial.

- **Solicitudes:** Vacaciones, licencias y permisos con validación de saldo.

¡Controla la asistencia de tu equipo desde cualquier lugar con TSI Suite!
', '/assets/images/platform/recursos-humanos.svg', '', '/assets/images/platform/courses/control-asistencia.jpg', 12, 'Y', now()),
(0, 13, 5, 4, 'Factoring', 'Aprende a trabajar el factoring en las cuentas por cobrar del ERP TSI: qué son el factoring y la letra de cambio, las cuentas contables y operaciones que debes configurar, y el proceso regular con las planillas de envío al banco, ingreso al banco y cancelación de descuento.', 'Bienvenido al curso de Factoring. Aprenderás a convertir tus facturas por cobrar en liquidez inmediata manteniendo la contabilidad cuadrada en cada paso. Algunos puntos destacados del curso incluyen:

- **Conceptos:** Factoring y letras de cambio como alternativas de financiamiento.

- **Configuración:** Operaciones bancarias, cuentas contables y clase de planilla de cobranza.

- **Proceso Regular:** Planillas de envío al banco, ingreso al banco y cancelación de descuento.

¡Mejora la liquidez de tu empresa con ERP TSI!
', '/assets/images/platform/modules/tesoreria.svg', '', '/assets/images/platform/courses/factoring.jpg', 13, 'Y', now())
ON CONFLICT (id_company, id_course) DO UPDATE SET
    id_module = EXCLUDED.id_module, id_teacher = EXCLUDED.id_teacher, title = EXCLUDED.title, description = EXCLUDED.description,
    markdown_content = EXCLUDED.markdown_content, url_icon = EXCLUDED.url_icon, url_logo = EXCLUDED.url_logo,
    url_background = EXCLUDED.url_background, update_at = now()
WHERE (tbl_course.id_module, tbl_course.id_teacher, tbl_course.title, tbl_course.description, tbl_course.markdown_content, tbl_course.url_icon, tbl_course.url_logo, tbl_course.url_background)
      IS DISTINCT FROM (EXCLUDED.id_module, EXCLUDED.id_teacher, EXCLUDED.title, EXCLUDED.description, EXCLUDED.markdown_content, EXCLUDED.url_icon, EXCLUDED.url_logo, EXCLUDED.url_background);

-- ------------------------------------------------------------------ classes
-- yt = YouTube id ('' for TAG section rows). Video columns are set on insert only; the last block finishes the switch.
WITH src (id_class, id_course, id_teacher, type_class, position, title, description, markdown_content, yt, duration) AS (VALUES
-- Course 10: TSI Analytics y Reportes
(1001, 10, 1, 'PROMO', 1, 'TSI Analytics', 'Reportes de ventas y cotizaciones listos para analizar', 'TSI Analytics te entrega la información de tu negocio en reportes ya preparados, sin hojas de cálculo ni personal dedicado a mantener gráficos, y sin costo adicional.

- **Acceso:** Se ingresa desde la página principal con las mismas credenciales del ERP; el módulo se controla mediante permisos.

- **Ventas:** Avance anual y mes por mes, productos más vendidos, principales clientes, vendedores y sedes.

- **Cotizaciones:** Cuántas se convierten en pedidos y qué oportunidades siguen pendientes.
', '0fDF0BGTjjw', 81),
(1002, 10, 1, 'TAG', 2, 'Configuración y Accesos', 'Perfil de usuario y permisos de reportes', '', '', NULL),
(1003, 10, 1, 'CLASS', 3, 'Panel de Control', 'Datos personales, clave de acceso, firma y foto de perfil', 'El panel de control se abre desde tu icono o foto de perfil, en la parte superior derecha, y reúne la configuración personal de tu usuario.

- **Datos Generales y Clave:** Actualiza nombre, puesto y correo, y cambia tu contraseña: mínimo 8 caracteres, con mayúscula, minúscula, número y carácter especial.

- **Firma:** Sube un JPG de hasta 1 MB (recomendado 600 x 400 px); aparece automáticamente en los documentos de logística.

- **Foto:** JPG o PNG de hasta 5 MB, recortada a 256 x 256 px; también se usa en el organigrama de la empresa.
', 'D1G1Kp8v-XY', 121),
(1004, 10, 1, 'CLASS', 4, 'Accesos a TSI Reportes', 'Permisos por grupos para ver el catálogo de reportes', 'Si el catálogo de TSI Reportes aparece vacío, el usuario aún no pertenece a un grupo. Un usuario funcional o administrador lo resuelve desde Configuración TSI.

- **Grupos:** En Administración > Grupos se agregan usuarios, uno o varios a la vez, al grupo general o a grupos por área.

- **Uso del Reporte:** En la pestaña General se ejecuta y descarga en Excel; Guía de uso explica sus indicaciones y parámetros.

- **Propiedad 143:** Al desactivarla, el usuario ya no ve las pestañas Usuario y Grupo para modificar quién accede a los reportes.
', 'vU0oL8qLMoU', 174),
(1005, 10, 1, 'TAG', 5, 'Alertas', 'Reportes enviados automáticamente por correo', '', '', NULL),
(1006, 10, 1, 'FINAL', 6, 'Envío de Correos con TSI Alertas', 'Programación del envío diario de reportes por correo', 'TSI Alertas envía por correo, de forma automática, reportes de TSI Reportes a los usuarios que designes; por ejemplo, los productos por vencer a 90 días.

- **Configuración:** En Herramientas > Alertas por correo se crea la alerta con su asunto, el reporte (por código o descripción) y los correos de destino.

- **Horario:** Los reportes programados se envían todos los días entre las 5 y 6 de la mañana; también pueden enviarse manualmente.

- **Requisito:** Debe estar configurado el código 7 genérico de la bandeja de salida de la empresa.
', 'qQTdBrBwaSk', 154),
-- Course 11: Declaraciones y Tributos
(1101, 11, 2, 'TAG', 1, 'Anulación de Comprobantes', 'Baja de facturas y boletas ante SUNAT', '', '', NULL),
(1102, 11, 2, 'CLASS', 2, 'Anular Facturas: Comunicación de Baja', 'Anulación de facturas aceptadas por SUNAT', 'Una factura aceptada por SUNAT se anula primero en el ERP y luego se da de baja formalmente con la comunicación de baja.

- **Anulación Interna:** En Comercial > Consulta de factura/boleta se anula indicando el motivo y queda pendiente por comunicación de baja. Si nunca se envió o fue rechazada, el proceso termina ahí.

- **Generación y Envío:** En Declaraciones y Tributos > Proceso SUNAT > Comunicación de baja se genera y se envía a SUNAT, dentro de los 7 días calendario desde la emisión.

- **CDR:** Con Actualización de CDR el estado pasa a F, aceptado.
', 'JCtO2a0Rn7A', 179),
(1103, 11, 2, 'CLASS', 3, 'Anular Boletas: Resumen Diario', 'Anulación de boletas de venta aceptadas por SUNAT', 'La anulación de boletas sigue el mismo proceso que la de facturas, pero en lugar de la comunicación de baja se usa el resumen diario.

- **Anulación Interna:** En la consulta de comprobantes se filtra el tipo boleta y se anula con su motivo; queda pendiente de resumen por anulación.

- **Resumen Diario:** En Proceso SUNAT > Resumen diario se genera (documento 3, boleta) y se envía a SUNAT el registro en estado A, no enviado.

- **CDR:** Se actualiza el CDR hasta que quede en F, aceptado, y la boleta figura dada de baja.
', 'qp_F412UXTQ', 146),
(1104, 11, 2, 'TAG', 4, 'Documentos y Registros', 'Desbloqueo de documentos y carga masiva', '', '', NULL),
(1105, 11, 2, 'CLASS', 5, 'Desbloqueo de Documentos', 'Liberar documentos bloqueados sin duplicar registros', 'Cuando un documento padre, como una cotización o una orden de pedido, queda en uso por otro usuario o por una ventana cerrada sin el botón Atrás, el sistema muestra el aviso «Algo salió mal».

- **Antes de Liberar:** Verifica que el usuario indicado ya no esté trabajando en la operación.

- **Desbloqueo:** Desde el icono Movimientos > Desbloqueo de documentos se filtra por fecha y tipo, se marca el documento y se presiona Desbloquear. El paso es irreversible.

- **Prevención:** Sal siempre de los formularios con el botón Atrás antes de cerrar la pestaña.
', 'zOm6B9IPzQ4', 120),
(1106, 11, 2, 'FINAL', 6, 'Carga Masiva de Recibos por Honorarios', 'Registro de recibos por honorarios con el TXT de SUNAT', 'Los recibos por honorarios se registran de forma masiva importando el archivo TXT descargado de la plataforma de SUNAT.

- **Importación:** En Contabilidad > Registro de compras > Contabilizar documento se elige el libro 15, el periodo y mes, y se usa Documentos pendientes > Importar.

- **Validación:** Solo falta asignar la cuenta de gasto y el centro de costo; los campos con error se marcan en rojo.

- **Contabilización:** Los documentos quedan en proceso y se contabilizan directamente o después de revisarlos con Modificar.
', 'ooAAolllTc8', 216),
-- Course 12: Control de Asistencia y Solicitudes
(1201, 12, 3, 'PROMO', 1, 'TSI Asistencia', 'Control de asistencia desde la web y la app', 'El renovado módulo de control de asistencia de TSI Suite permite gestionar a los colaboradores desde cualquier lugar.

- **Desde la Web:** Configura horarios, turnos, sucursales y ubicaciones remotas con radio exacto, con permisos por rol.

- **Desde la App:** El personal marca ingreso, descanso o salida con autenticación facial biométrica, validación de ubicación y modo automático.

- **Consulta:** Cada registro se verifica y consulta al instante.
', 'Ugu9wGAGLLo', 42),
(1202, 12, 3, 'TAG', 2, 'Control de Asistencia', 'Configuración del usuario y marcación', '', '', NULL),
(1203, 12, 3, 'CLASS', 3, 'Preferencias y Configuraciones', 'Usuario, enrolamiento facial y ubicación remota', 'Antes de marcar, cada usuario configura sus preferencias, enrola su rostro y registra su ubicación remota.

- **Preferencias:** Vincula tu código de personal, decide si la marcación es automática y elige la pantalla de ingreso inicial.

- **Enrolar Rostro:** Desde Personal se autoriza el uso de datos biométricos y se capturan fotos moviendo la cabeza despacio.

- **Ubicaciones:** Pega solo las coordenadas copiadas de Google Maps, no el enlace, y define un radio de 10 a 50 m; el administrador debe aprobar la ubicación.
', 'jSotWQvhQJA', 233),
(1204, 12, 3, 'CLASS', 4, 'Acceso Directo en tu Celular', 'Instalar el módulo como app desde Google Chrome', 'Instala tu módulo favorito, como control de asistencia, como acceso directo en el celular para entrar más rápido cada día.

- **Antes de Instalar:** En Google Chrome, completa solo tu RUC y usuario para que queden guardados por defecto.

- **Instalación:** Presiona Instalar app, en la parte inferior izquierda, y confirma.

- **Ingreso:** Al abrirlo, el RUC y el usuario ya aparecen cargados y solo escribes tu contraseña; el campo RUC sugiere las sesiones recientes.
', 'wvB-2Cnsbh0', 81),
(1205, 12, 3, 'CLASS', 5, 'Marcación de Asistencia', 'Registro de ingreso o salida con autenticación facial', 'La nueva aplicación de control de asistencia TSI permite registrar la asistencia de forma rápida y segura.

- **Sucursal:** Al ingresar se selecciona la sucursal correspondiente.

- **Marcación:** Autenticación facial habilitada por defecto, opción de documento de identidad, selector de cámara y tipo de marcación (ingreso o salida) sugerido según el turno.

- **Confirmación:** Sin marcación automática se pulsa Marcar asistencia; con ella, el registro se guarda al instante. Luego se verifica en la sección Asistencia.
', 'ygMRIi37kmw', 73),
(1206, 12, 3, 'TAG', 6, 'Solicitudes', 'Vacaciones, licencias y permisos', '', '', NULL),
(1207, 12, 3, 'FINAL', 7, 'TSI Solicitudes', 'Gestión de vacaciones, licencias y permisos', 'El módulo de gestión de solicitudes de TSI reemplaza el control de vacaciones, licencias y permisos en Excel.

- **Registro:** Se eligen las fechas en el calendario y el rango se completa en un clic; antes de guardar se ve el saldo del trabajador y los días que le quedarían.

- **Validación:** Si la solicitud supera el saldo, el sistema avisa y no permite guardar; el aprobador, su jefe inmediato, se completa solo.

- **Seguimiento:** Cada solicitud guarda su estado y quién la creó; el saldo de vacaciones muestra los días de todo el personal, aniversario por aniversario.
', 'MAvawJrJTkA', 54),
-- Course 13: Factoring
(1301, 13, 4, 'TAG', 1, 'Factoring', 'Financiamiento con las cuentas por cobrar', '', '', NULL),
(1302, 13, 4, 'CLASS', 2, 'Factoring: Introducción y Configuración', 'Definiciones y configuraciones previas', 'El factoring permite vender las cuentas por cobrar a una entidad financiera a cambio de liquidez inmediata; la letra de cambio formaliza una promesa de pago a 30, 60 o 90 días.

- **Operación Bancaria:** En Contabilidad > Configuraciones > Operaciones se configura el factoring para el banco elegido, con cuenta contable y CTE, de descuento, de envío (igual a la de descuento), orden uno, garantía y cobranza.

- **Comisiones o Intereses:** Se necesita una operación para la parte que retiene el banco, con sus cuentas contables.

- **Clases:** Debe estar activa la clase 2, planilla de cobranza.
', 'rJNmVMhbmEc', 160),
(1303, 13, 4, 'FINAL', 3, 'Planilla de Factoring', 'Envío al banco, ingreso al banco y cancelación', 'El proceso regular de factoring se completa con tres planillas en Cuentas por cobrar > Planilla bancos.

- **Envío al Banco:** Con la operación de factoring y el tipo de envío descuento se cargan las facturas (Nuevo o Carga rápida) y se contabiliza; el documento pasa de cartera a descuento.

- **Ingreso al Banco:** Se registra el depósito del banco y la diferencia en la operación de comisiones o intereses para cuadrar la planilla.

- **Cancelación de Descuento:** Cierra el proceso cuando el cliente ya pagó.
', '9DZOGaMlNqU', 235)
)
INSERT INTO public.tbl_class (id_company, id_class, id_course, id_teacher, type_class, position, title, description, markdown_content,
                              url_image, id_video, url_video, duration, video_source, id_media_video, status, create_at)
SELECT 0, s.id_class, s.id_course, s.id_teacher, s.type_class, s.position, s.title, s.description, s.markdown_content,
       CASE WHEN s.yt = '' THEN '' ELSE '/assets/images/platform/classes/' || s.yt || '.jpg' END,
       s.yt,
       CASE WHEN s.yt = '' THEN '' ELSE 'https://www.youtube.com/embed/' || s.yt END,
       s.duration,
       CASE WHEN m.id_video IS NULL THEN 'YOUTUBE' ELSE 'HOSTED' END,
       m.id_video,
       'Y', now()
  FROM src s
  LEFT JOIN LATERAL (SELECT v.id_video FROM public.tbl_media_video v
                      WHERE s.yt <> '' AND v.source_url = 'https://www.youtube.com/watch?v=' || s.yt AND v.status = 'READY'
                      ORDER BY v.create_at DESC LIMIT 1) m ON true
ON CONFLICT (id_class, id_company) DO UPDATE SET
    id_course = EXCLUDED.id_course, id_teacher = EXCLUDED.id_teacher, type_class = EXCLUDED.type_class, position = EXCLUDED.position,
    title = EXCLUDED.title, description = EXCLUDED.description, markdown_content = EXCLUDED.markdown_content,
    url_image = EXCLUDED.url_image, id_video = EXCLUDED.id_video, url_video = EXCLUDED.url_video, duration = EXCLUDED.duration, update_at = now()
WHERE (tbl_class.id_course, tbl_class.id_teacher, tbl_class.type_class, tbl_class.position, tbl_class.title, tbl_class.description,
       tbl_class.markdown_content, tbl_class.url_image, tbl_class.id_video, tbl_class.url_video, tbl_class.duration)
      IS DISTINCT FROM (EXCLUDED.id_course, EXCLUDED.id_teacher, EXCLUDED.type_class, EXCLUDED.position, EXCLUDED.title, EXCLUDED.description,
       EXCLUDED.markdown_content, EXCLUDED.url_image, EXCLUDED.id_video, EXCLUDED.url_video, EXCLUDED.duration);

-- ------------------------------------------------------------------ questions (type 0 = MULTI_CHOICE, 4 alternatives, alternative5 empty = not shown)
INSERT INTO public.tbl_question (id_company, id_question, id_exam, type_question, position, question, alternative1, alternative2, alternative3, alternative4, alternative5, id_answer, answer, score) VALUES
-- Exam 10: TSI Analytics y Reportes
(0, 1001, 10, 0, 1, '¿Con qué credenciales se inicia sesión en el módulo TSI Analytics?', 'Con un usuario exclusivo de Analytics', 'Con las mismas credenciales con las que se accede al ERP', 'Con la cuenta de Power BI de la empresa', 'Con la clave SOL de SUNAT', '', 2, 'Con las mismas credenciales con las que se accede al ERP', 1),
(0, 1002, 10, 0, 2, '¿Qué información de ventas permite analizar TSI Analytics?', 'Solo el total vendido del día', 'Únicamente las compras a proveedores', 'Avance anual y mensual, productos más vendidos, principales clientes, vendedores y sedes', 'Solo los asientos contables del mes', '', 3, 'Avance anual y mensual, productos más vendidos, principales clientes, vendedores y sedes', 1),
(0, 1003, 10, 0, 3, '¿Cómo se ingresa al panel de control del usuario?', 'Desde el icono o foto de perfil, en la parte superior derecha', 'Desde el módulo Declaraciones y Tributos', 'Desde la opción Alertas por correo', 'Desde la pestaña Guía de uso de un reporte', '', 1, 'Desde el icono o foto de perfil, en la parte superior derecha', 1),
(0, 1004, 10, 0, 4, '¿Qué requisitos debe cumplir la nueva contraseña en el panel de control?', 'Exactamente 6 números', 'Mínimo 4 caracteres, sin otras reglas', 'Solo letras minúsculas', 'Mínimo 8 caracteres, con mayúscula, minúscula, número y carácter especial', '', 4, 'Mínimo 8 caracteres, con mayúscula, minúscula, número y carácter especial', 1),
(0, 1005, 10, 0, 5, '¿Dónde aparece automáticamente la firma registrada en el panel de control?', 'En los correos de TSI Alertas', 'En los documentos de logística', 'En los reportes de TSI Analytics', 'En la pantalla de inicio de sesión', '', 2, 'En los documentos de logística', 1),
(0, 1006, 10, 0, 6, 'Si el catálogo de TSI Reportes aparece vacío para un usuario, ¿cuál es la causa más probable?', 'El usuario aún no está asignado a un grupo', 'El reporte no tiene guía de uso', 'El usuario no tiene firma registrada', 'La empresa no tiene sedes configuradas', '', 1, 'El usuario aún no está asignado a un grupo', 1),
(0, 1007, 10, 0, 7, '¿Qué se logra al desactivar la propiedad 143 de un usuario?', 'Que no pueda descargar reportes en Excel', 'Que no reciba alertas por correo', 'Que no pueda modificar quién tiene acceso a los reportes (pestañas Usuario y Grupo)', 'Que no pueda iniciar sesión en el ERP', '', 3, 'Que no pueda modificar quién tiene acceso a los reportes (pestañas Usuario y Grupo)', 1),
(0, 1008, 10, 0, 8, '¿En qué horario envía TSI Alertas los reportes programados?', 'Cada hora durante la jornada laboral', 'Solo los lunes al mediodía', 'Únicamente al cierre de mes', 'Todos los días entre las 5 y 6 de la mañana', '', 4, 'Todos los días entre las 5 y 6 de la mañana', 1),
-- Exam 11: Declaraciones y Tributos
(0, 1101, 11, 0, 1, '¿Qué proceso se usa para dar de baja ante SUNAT una factura ya aceptada?', 'Comunicación de baja', 'Resumen diario', 'Nota de débito', 'Guía de remisión', '', 1, 'Comunicación de baja', 1),
(0, 1102, 11, 0, 2, '¿Qué proceso se usa para dar de baja ante SUNAT una boleta de venta ya aceptada?', 'Comunicación de baja', 'Carga masiva de TXT', 'Resumen diario', 'Desbloqueo de documentos', '', 3, 'Resumen diario', 1),
(0, 1103, 11, 0, 3, 'Si la factura anulada nunca se envió a SUNAT o fue rechazada, ¿qué corresponde hacer?', 'Generar un resumen diario', 'Nada más: el proceso termina con la anulación interna', 'Actualizar el CDR de todas formas', 'Reenviarla a SUNAT antes de anularla', '', 2, 'Nada más: el proceso termina con la anulación interna', 1),
(0, 1104, 11, 0, 4, 'Según la normativa de SUNAT, ¿qué plazo máximo hay para enviar la comunicación de baja?', '24 horas desde la emisión', '30 días hábiles desde la emisión', '3 meses desde la emisión', '7 días calendario desde la fecha de emisión', '', 4, '7 días calendario desde la fecha de emisión', 1),
(0, 1105, 11, 0, 5, 'Al actualizar el CDR, ¿qué estado confirma que SUNAT aceptó la baja?', 'A, no enviado', 'F, aceptado', 'Pendiente por comunicación de baja', 'Anulado sin enviar', '', 2, 'F, aceptado', 1),
(0, 1106, 11, 0, 6, '¿Por qué puede aparecer el aviso «Algo salió mal» al tomar una cotización u orden de pedido?', 'Porque otro usuario la está usando o se cerró la ventana sin usar el botón Atrás', 'Porque la cotización ya fue aceptada por SUNAT', 'Porque el usuario no tiene firma registrada', 'Porque el archivo TXT de SUNAT está vacío', '', 1, 'Porque otro usuario la está usando o se cerró la ventana sin usar el botón Atrás', 1),
(0, 1107, 11, 0, 7, '¿Qué libro se selecciona para registrar los recibos por honorarios?', 'Libro 4', 'Libro 1', 'Libro 15', 'Libro 8', '', 3, 'Libro 15', 1),
(0, 1108, 11, 0, 8, 'Al validar los recibos importados, ¿cómo señala el sistema un dato faltante?', 'Elimina el documento de la lista', 'Lo envía a SUNAT para su revisión', 'Cambia el periodo automáticamente', 'Pinta el campo de color rojo y muestra el detalle del error', '', 4, 'Pinta el campo de color rojo y muestra el detalle del error', 1),
-- Exam 12: Control de Asistencia y Solicitudes
(0, 1201, 12, 0, 1, '¿Qué pasos explica el mini tutorial de preferencias del control de asistencia?', 'Horarios, turnos, feriados y vacaciones', 'Vincular personal, marcación automática, ingreso inicial y guardar cambios', 'Sucursal, cámara, ubicación y salida', 'RUC, usuario, contraseña e instalación', '', 2, 'Vincular personal, marcación automática, ingreso inicial y guardar cambios', 1),
(0, 1202, 12, 0, 2, '¿Para qué sirve desactivar la marcación automática?', 'Para revisar la foto antes de confirmar la asistencia', 'Para marcar sin usar la cámara', 'Para aprobar ubicaciones remotas', 'Para cambiar de sucursal', '', 1, 'Para revisar la foto antes de confirmar la asistencia', 1),
(0, 1203, 12, 0, 3, 'Al registrar una ubicación remota, ¿qué se debe pegar en el sistema?', 'El enlace o link de Google Maps', 'Una captura de pantalla del mapa', 'Solo las coordenadas numéricas copiadas de Google Maps', 'La dirección escrita sin referencias', '', 3, 'Solo las coordenadas numéricas copiadas de Google Maps', 1),
(0, 1204, 12, 0, 4, '¿Qué rango de radio se recomienda para que el administrador apruebe la ubicación remota?', 'De 100 a 500 m', 'De 1 a 5 km', 'Sin límite de distancia', 'De 10 a 50 m', '', 4, 'De 10 a 50 m', 1),
(0, 1205, 12, 0, 5, 'Antes de instalar el acceso directo en el celular, ¿qué datos conviene completar?', 'Solo el RUC y el usuario', 'El RUC, el usuario y la contraseña', 'Solo la contraseña', 'El código de personal', '', 1, 'Solo el RUC y el usuario', 1),
(0, 1206, 12, 0, 6, 'En la app de marcación, ¿cómo se define el tipo de marcación (ingreso o salida)?', 'Lo elige el administrador cada día', 'Se sugiere según el turno del trabajador', 'Siempre se registra como ingreso', 'Depende de la sucursal elegida', '', 2, 'Se sugiere según el turno del trabajador', 1),
(0, 1207, 12, 0, 7, '¿Qué ocurre si una solicitud de vacaciones supera el saldo del trabajador?', 'Se guarda y se descuenta del próximo periodo', 'Se aprueba automáticamente', 'El sistema avisa y no permite guardarla', 'Se envía por correo al trabajador', '', 3, 'El sistema avisa y no permite guardarla', 1),
(0, 1208, 12, 0, 8, 'En TSI Solicitudes, ¿quién figura como aprobador de una solicitud?', 'El propio trabajador', 'El administrador del sistema, siempre', 'Recursos humanos, asignado a mano', 'El jefe inmediato, que se completa solo', '', 4, 'El jefe inmediato, que se completa solo', 1),
-- Exam 13: Factoring
(0, 1301, 13, 0, 1, '¿Qué es el factoring?', 'Un préstamo personal para los trabajadores', 'Una alternativa de financiamiento que vende las cuentas por cobrar a una entidad financiera a cambio de liquidez inmediata', 'Un tipo de comprobante electrónico', 'Un reporte del flujo de caja', '', 2, 'Una alternativa de financiamiento que vende las cuentas por cobrar a una entidad financiera a cambio de liquidez inmediata', 1),
(0, 1302, 13, 0, 2, '¿Qué formaliza una letra de cambio?', 'Una promesa de pago en una fecha determinada', 'La baja de una factura ante SUNAT', 'El ingreso de mercadería al almacén', 'El cierre del periodo contable', '', 1, 'Una promesa de pago en una fecha determinada', 1),
(0, 1303, 13, 0, 3, '¿Dónde se configuran las operaciones bancarias que usa el factoring?', 'Comercial > Factura/Boleta', 'Herramientas > TSI Reportes', 'Contabilidad > Configuraciones > Operaciones', 'Declaraciones y Tributos > Proceso SUNAT', '', 3, 'Contabilidad > Configuraciones > Operaciones', 1),
(0, 1304, 13, 0, 4, 'En la operación de factoring, ¿qué cuenta debe ser la misma que la cuenta de descuento?', 'La cuenta de garantía', 'La cuenta de cobranza', 'La cuenta orden uno', 'La cuenta de envío', '', 4, 'La cuenta de envío', 1),
(0, 1305, 13, 0, 5, '¿Qué clase debe estar activa antes de hacer una planilla por factoring o por letras?', 'La clase 2, planilla de cobranza', 'La clase 5', 'La clase 10', 'La clase 15', '', 1, 'La clase 2, planilla de cobranza', 1),
(0, 1306, 13, 0, 6, 'En la planilla de envío al banco, ¿qué tipo de envío se selecciona para el factoring?', 'Cobranza', 'Descuento', 'Garantía', 'Cartera', '', 2, 'Descuento', 1),
(0, 1307, 13, 0, 7, 'Después de contabilizar la planilla de envío al banco, ¿qué cambio de estado tiene la factura?', 'Pasa de descuento a cartera', 'Queda anulada', 'Pasa de cartera a descuento', 'Vuelve a pendiente de cobro', '', 3, 'Pasa de cartera a descuento', 1),
(0, 1308, 13, 0, 8, '¿Cuál es el último paso del proceso regular de factoring?', 'La planilla de envío al banco', 'La comunicación de baja', 'El resumen diario', 'La planilla de cancelación de descuento', '', 4, 'La planilla de cancelación de descuento', 1)
ON CONFLICT (id_company, id_question) DO UPDATE SET
    id_exam = EXCLUDED.id_exam, position = EXCLUDED.position, question = EXCLUDED.question,
    alternative1 = EXCLUDED.alternative1, alternative2 = EXCLUDED.alternative2, alternative3 = EXCLUDED.alternative3,
    alternative4 = EXCLUDED.alternative4, alternative5 = EXCLUDED.alternative5, id_answer = EXCLUDED.id_answer,
    answer = EXCLUDED.answer, score = EXCLUDED.score
WHERE (tbl_question.id_exam, tbl_question.position, tbl_question.question, tbl_question.alternative1, tbl_question.alternative2,
       tbl_question.alternative3, tbl_question.alternative4, tbl_question.alternative5, tbl_question.id_answer, tbl_question.answer, tbl_question.score)
      IS DISTINCT FROM (EXCLUDED.id_exam, EXCLUDED.position, EXCLUDED.question, EXCLUDED.alternative1, EXCLUDED.alternative2,
       EXCLUDED.alternative3, EXCLUDED.alternative4, EXCLUDED.alternative5, EXCLUDED.id_answer, EXCLUDED.answer, EXCLUDED.score);

-- ------------------------------------------------------------------ progress rows for the new courses only
-- Active users of company 0 that already follow the academy (have course rows); same defaults as the backend.
INSERT INTO public.tbl_user_course (id_company, id_user, id_course, user_register, register_date, locked, begin, progress, finalized, advance, required_time, status, create_at, update_at)
SELECT 0, u.id_user, c.id_course, u.id_user, current_date, false, false, false, false, 0.00, 0.00, 'Y', now(), now()
  FROM public.tbl_user u
 CROSS JOIN public.tbl_course c
 WHERE u.id_company = 0 AND u.status = 'Y'
   AND c.id_company = 0 AND c.id_course BETWEEN 10 AND 13
   AND EXISTS (SELECT 1 FROM public.tbl_user_course x WHERE x.id_company = 0 AND x.id_user = u.id_user AND x.id_course < 10)
ON CONFLICT (id_company, id_course, id_user) DO NOTHING;

INSERT INTO public.tbl_user_class (id_company, id_user, id_class, user_register, register_date, locked, begin, progress, finalized, advance, required_time,
                                   last_position_seconds, watched_ranges, watched_seconds, status, create_at, update_at)
SELECT 0, uc.id_user, k.id_class, uc.id_user, current_date, false, false, false, false, 0.00, 0.00, 0, '[]'::jsonb, 0, 'Y', now(), now()
  FROM public.tbl_user_course uc
  JOIN public.tbl_class k ON k.id_company = uc.id_company AND k.id_course = uc.id_course AND k.status = 'Y'
 WHERE uc.id_company = 0 AND uc.id_course BETWEEN 10 AND 13
ON CONFLICT (id_class, id_company, id_user) DO NOTHING;

INSERT INTO public.tbl_user_module (id_company, id_user, id_module, user_register, register_date, locked, begin, progress, finalized, advance, required_time, status, update_at)
SELECT DISTINCT 0, uc.id_user, c.id_module, uc.id_user, current_date, false, false, false, false, 0.00, 0.00, 'Y', now()
  FROM public.tbl_user_course uc
  JOIN public.tbl_course c ON c.id_company = uc.id_company AND c.id_course = uc.id_course
 WHERE uc.id_company = 0 AND c.id_module IN (7, 8)
ON CONFLICT (id_company, id_module, id_user) DO NOTHING;

-- ------------------------------------------------------------------ switch to the hosted copy once READY
-- Re-run this script after the media service finishes: classes still on YouTube (or hosted without media)
-- move to the latest READY copy of their video. Roll back one class:
--   UPDATE tbl_class SET video_source='YOUTUBE', id_media_video=NULL WHERE id_class=...;
UPDATE public.tbl_class c
   SET video_source = 'HOSTED', id_media_video = m.id_video, update_at = now()
  FROM (SELECT DISTINCT ON (source_url) source_url, id_video
          FROM public.tbl_media_video
         WHERE status = 'READY'
         ORDER BY source_url, create_at DESC) m
 WHERE c.id_company = 0 AND c.id_course BETWEEN 10 AND 13 AND coalesce(c.id_video, '') <> ''
   AND m.source_url = 'https://www.youtube.com/watch?v=' || c.id_video
   AND (c.video_source = 'YOUTUBE' OR c.id_media_video IS NULL);
