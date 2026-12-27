-- Demo content: modules 2-6, courses/exams 2-9, teachers 1-4, classes 201-999, questions 201-999, comments 101+.
-- Idempotent: every insert uses ON CONFLICT DO NOTHING. Videos from the "TSI - Software ERP" YouTube channel.

INSERT INTO public.tbl_teacher (id_company, id_teacher, name, last_name, url_photo, status, create_at) VALUES
(0, 1, 'Carla', 'Mendoza Ríos', '/assets/images/platform/teachers/carla-mendoza.svg', 'Y', now()),
(0, 2, 'Jorge', 'Salazar Vega', '/assets/images/platform/teachers/jorge-salazar.svg', 'Y', now()),
(0, 3, 'Lucía', 'Fernández Paredes', '/assets/images/platform/teachers/lucia-fernandez.svg', 'Y', now()),
(0, 4, 'Miguel', 'Torres Quispe', '/assets/images/platform/teachers/miguel-torres.svg', 'Y', now())
ON CONFLICT DO NOTHING;

INSERT INTO public.tbl_module (id_company, id_module, title, description, markdown_content, url_icon, url_logo, url_background, status, create_at) VALUES
(0, 2, 'Logística', 'LOGÍSTICA Y ALMACENES', 'Bienvenido al Módulo de Logística del sistema ERP TSI. Aquí aprenderás a controlar todo el ciclo de abastecimiento de tu empresa, desde la necesidad de compra hasta el ingreso de la mercadería al almacén. Algunos aspectos destacados del módulo incluyen:

- **Compras y Requerimientos:** Gestiona requerimientos, órdenes de compra y su aprobación con trazabilidad completa.

- **Almacenes e Inventarios:** Registra ingresos, salidas, guías internas y tomas de inventario con stock en línea.

- **Maestros:** Mantén ordenado el catálogo de artículos, proveedores y códigos SUNAT.

¡Optimiza tu cadena de abastecimiento y evita quiebres de stock con el Módulo de Logística de ERP TSI!
', '/assets/images/platform/modules/logistica.svg', '', '/assets/images/platform/courses/compras-almacen.jpg', 'Y', now()),
(0, 3, 'Comercial', 'COMERCIAL Y VENTAS', 'Bienvenido al Módulo Comercial del sistema ERP TSI. En este módulo recorrerás el proceso de venta completo, desde la cotización al cliente hasta la emisión y envío del comprobante electrónico a SUNAT. Algunos aspectos destacados incluyen:

- **Proceso Comercial:** Cotizaciones, órdenes de pedido, guías de remisión y comprobantes de venta integrados.

- **Facturación Electrónica:** Emisión, envío y anulación de facturas y boletas electrónicas.

- **Postventa:** Devoluciones y notas de crédito sin perder el control del inventario.

¡Vende más y mejor, cumpliendo con SUNAT, con el Módulo Comercial de ERP TSI!
', '/assets/images/platform/modules/comercial.svg', '', '/assets/images/platform/courses/proceso-comercial.jpg', 'Y', now()),
(0, 4, 'Contabilidad y Finanzas', 'CONTABILIDAD Y FINANZAS', 'Bienvenido al Módulo de Contabilidad y Finanzas del sistema ERP TSI. Aprenderás a configurar el plan de cuentas, registrar compras y ventas, y controlar los activos de la empresa con asientos generados automáticamente. Algunos aspectos destacados incluyen:

- **Plan de Cuentas:** Configura tu plan contable basado en el PCGE y vincúlalo a los libros.

- **Registro de Compras:** Registra facturas, detracciones y recibos por honorarios correctamente.

- **Caja Chica y Activos Fijos:** Controla fondos fijos y calcula la depreciación de tus activos.

¡Ten tu contabilidad al día y lista para SUNAT con el Módulo de Contabilidad de ERP TSI!
', '/assets/images/platform/modules/contabilidad.svg', '', '/assets/images/platform/courses/contabilidad-general.jpg', 'Y', now()),
(0, 5, 'Tesorería', 'TESORERÍA, COBRANZAS Y PAGOS', 'Bienvenido al Módulo de Tesorería del sistema ERP TSI. Aquí aprenderás a gestionar las cuentas por cobrar y por pagar, registrar cobranzas y pagos, y proyectar el flujo de caja de tu empresa. Algunos aspectos destacados incluyen:

- **Cuentas por Cobrar:** Planillas de cobranza, pagos directos, amortizaciones y compensaciones.

- **Cuentas por Pagar:** Planillas de pago, pagos masivos a proveedores y detracciones.

- **Flujo de Caja:** Visualiza ingresos y egresos para tomar mejores decisiones financieras.

¡Mantén la liquidez de tu empresa bajo control con el Módulo de Tesorería de ERP TSI!
', '/assets/images/platform/modules/tesoreria.svg', '', '/assets/images/platform/courses/cuentas-cobrar-pagar.jpg', 'Y', now()),
(0, 6, 'Producción', 'PRODUCCIÓN Y PLANTA', 'Bienvenido al Módulo de Producción del sistema ERP TSI. En este módulo aprenderás a planificar y controlar la fabricación de tus productos, desde la orden de producción hasta su liquidación. Algunos aspectos destacados incluyen:

- **Órdenes de Producción:** Planifica qué, cuánto y cuándo fabricar a partir de tus pedidos.

- **Consumos y Guías Internas:** Registra la salida de insumos y el ingreso de productos terminados.

- **Liquidación y Reportes:** Cierra cada orden y conoce el costo real de producción.

¡Lleva el control de tu planta con el Módulo de Producción de ERP TSI!
', '/assets/images/platform/modules/produccion.svg', '', '/assets/images/platform/courses/gestion-produccion.jpg', 'Y', now())
ON CONFLICT DO NOTHING;

INSERT INTO public.tbl_exam (id_company, id_exam, id_course, type_exam, title, description, markdown_content, number_questions, "time", min_score, max_attempts, status, create_at) VALUES
(0, 2, 2, 'QUIZ', 'Compras y Almacén en ERP TSI', 'Evalúa tu dominio del flujo de compras y la gestión de almacenes: requerimientos, órdenes de compra, ingresos, guías e inventarios.', '', 10, 15, 6, 3, 'Y', now()),
(0, 3, 3, 'QUIZ', 'Maestro de Artículos y Proveedores', 'Evalúa tus conocimientos sobre la configuración de artículos, códigos SUNAT, proveedores y su integración contable.', '', 10, 15, 6, 3, 'Y', now()),
(0, 4, 4, 'QUIZ', 'Proceso Comercial en ERP TSI', 'Evalúa tu dominio del ciclo de ventas: cotizaciones, pedidos, guías, comprobantes y postventa.', '', 10, 15, 6, 3, 'Y', now()),
(0, 5, 5, 'QUIZ', 'Facturación Electrónica en ERP TSI', 'Evalúa tus conocimientos sobre emisión, envío y anulación de comprobantes de pago electrónicos.', '', 10, 15, 6, 3, 'Y', now()),
(0, 6, 6, 'QUIZ', 'Contabilidad General en ERP TSI', 'Evalúa tus conocimientos sobre plan de cuentas, asientos, registro de compras y obligaciones tributarias frecuentes.', '', 10, 15, 6, 3, 'Y', now()),
(0, 7, 7, 'QUIZ', 'Cuentas por Cobrar y por Pagar en ERP TSI', 'Evalúa tu dominio de la gestión de cobranzas, pagos a proveedores, detracciones y flujo de caja.', '', 10, 15, 6, 3, 'Y', now()),
(0, 8, 8, 'QUIZ', 'Caja Chica y Activos Fijos en ERP TSI', 'Evalúa tus conocimientos sobre la administración de caja chica, activos fijos y depreciación.', '', 10, 15, 6, 3, 'Y', now()),
(0, 9, 9, 'QUIZ', 'Gestión de Producción en ERP TSI', 'Evalúa tus conocimientos sobre órdenes de producción, consumos, productos terminados y costos.', '', 10, 15, 6, 3, 'Y', now())
ON CONFLICT DO NOTHING;

INSERT INTO public.tbl_course (id_company, id_course, id_module, id_teacher, title, description, markdown_content, url_icon, url_logo, url_background, id_exam, status, create_at) VALUES
(0, 2, 2, 3, 'Compras y Almacén', 'Aprende a gestionar el ciclo de abastecimiento en el ERP TSI: requerimientos, órdenes de compra, ingresos al almacén, guías internas, tomas de inventario y alertas de stock con listas Kanban.', 'Bienvenido al curso de Compras y Almacén en el sistema ERP TSI. Recorreremos paso a paso el flujo logístico de una empresa, desde que un área detecta una necesidad hasta que la mercadería queda disponible en el almacén. Algunos puntos destacados del curso incluyen:

- **Flujo de Compras:** Requerimiento, orden de compra e ingreso al almacén enlazados entre sí.

- **Control de Almacén:** Guías internas, toma de inventario y reportes de stock.

- **Reposición Inteligente:** Listas Kanban y alertas de stock mínimo para no quedarte sin mercadería.

¡Domina la logística de tu empresa con ERP TSI!
', '/assets/images/platform/modules/logistica.svg', '', '/assets/images/platform/courses/compras-almacen.jpg', 2, 'Y', now()),
(0, 3, 2, 3, 'Maestro de Artículos y Proveedores', 'Configura correctamente los maestros del ERP TSI: artículos, códigos de producto SUNAT (UNSPSC), proveedores, clases de proveedor y cuentas contables de los artículos.', 'Bienvenido al curso de Maestro de Artículos y Proveedores. Unos maestros bien configurados son la base de una logística y una contabilidad confiables. Algunos puntos destacados del curso incluyen:

- **Artículos:** Registro completo de artículos, unidades de medida y archivos asociados.

- **Códigos SUNAT:** Asignación individual y masiva del código UNSPSC exigido en los CPE.

- **Proveedores:** Mantenimiento de proveedores y su clasificación por clases.

¡Ordena tus maestros y evita errores en todo el sistema!
', '/assets/images/platform/modules/logistica.svg', '', '/assets/images/platform/courses/articulos-proveedores.jpg', 3, 'Y', now()),
(0, 4, 3, 1, 'Proceso Comercial', 'Recorre el ciclo de venta completo en el ERP TSI: cotización, orden de pedido, guía de remisión, comprobante de venta, venta por anticipado, devoluciones y notas de crédito.', 'Bienvenido al curso de Proceso Comercial en el sistema ERP TSI. Aprenderás a atender a tus clientes de principio a fin, manteniendo integrados el inventario, la facturación y las cuentas por cobrar. Algunos puntos destacados del curso incluyen:

- **Preventa:** Cotizaciones y órdenes de pedido con precios y condiciones claras.

- **Despacho y Facturación:** Guías de remisión y comprobantes de venta enlazados al pedido.

- **Postventa:** Devoluciones y notas de crédito sin descuadres de stock.

¡Agiliza tus ventas con el Proceso Comercial de ERP TSI!
', '/assets/images/platform/modules/comercial.svg', '', '/assets/images/platform/courses/proceso-comercial.jpg', 4, 'Y', now()),
(0, 5, 3, 1, 'Facturación Electrónica', 'Emite, envía y anula comprobantes de pago electrónicos (CPE) con el ERP TSI: punto de venta, app móvil, envío masivo a SUNAT, anulación de facturas y boletas y portal web de comprobantes.', 'Bienvenido al curso de Facturación Electrónica. Aprenderás a cumplir con las obligaciones de SUNAT emitiendo y gestionando tus comprobantes electrónicos desde el ERP TSI. Algunos puntos destacados del curso incluyen:

- **Emisión:** CPE desde el punto de venta, la app TSI Suite y el ERP.

- **Envío a SUNAT:** Envío individual y masivo, y publicación en el portal web.

- **Anulaciones:** Procedimiento correcto para anular facturas y boletas.

¡Factura electrónicamente sin complicaciones con ERP TSI!
', '/assets/images/platform/modules/comercial.svg', '', '/assets/images/platform/courses/facturacion-electronica.jpg', 5, 'Y', now()),
(0, 6, 4, 2, 'Contabilidad General', 'Configura el plan de cuentas y registra las operaciones contables en el ERP TSI: asientos, registro de compras, detracciones, recibos por honorarios, asientos de venta e inicialización de periodos.', 'Bienvenido al curso de Contabilidad General en el sistema ERP TSI. Aprenderás a preparar la estructura contable de tu empresa y a registrar correctamente las operaciones del día a día. Algunos puntos destacados del curso incluyen:

- **Configuración Contable:** Plan de cuentas basado en el PCGE, libros y asientos.

- **Registro de Compras:** Facturas, detracciones y recibos por honorarios.

- **Ventas y Cierre:** Asientos de venta e inicialización de nuevos periodos.

¡Ten tu contabilidad ordenada y al día con ERP TSI!
', '/assets/images/platform/modules/contabilidad.svg', '', '/assets/images/platform/courses/contabilidad-general.jpg', 6, 'Y', now()),
(0, 7, 5, 4, 'Cuentas por Cobrar y por Pagar', 'Gestiona cobranzas y pagos en el ERP TSI: planillas de cobranza, pagos directos y amortizados, compensaciones, planillas de pago, pagos masivos a proveedores y detracciones, y flujo de caja.', 'Bienvenido al curso de Cuentas por Cobrar y por Pagar. Aprenderás a controlar lo que tus clientes te deben y lo que debes a tus proveedores, manteniendo una visión clara del flujo de caja. Algunos puntos destacados del curso incluyen:

- **Cobranzas:** Planillas de cobranza, pagos directos, amortizados y compensaciones.

- **Pagos:** Planillas de pago y pagos masivos a proveedores y detracciones.

- **Flujo de Caja:** Ingresos y egresos proyectados para anticiparte a tus necesidades.

¡Mejora la liquidez de tu empresa con ERP TSI!
', '/assets/images/platform/modules/tesoreria.svg', '', '/assets/images/platform/courses/cuentas-cobrar-pagar.jpg', 7, 'Y', now()),
(0, 8, 4, 2, 'Caja Chica y Activos Fijos', 'Administra la caja chica y los activos fijos en el ERP TSI: configuración de cuentas, saldo inicial, rendición y reposición de caja chica, registro de activos, depreciación y reportes.', 'Bienvenido al curso de Caja Chica y Activos Fijos. Aprenderás a controlar los gastos menores de la empresa y a llevar un registro correcto de los activos y su depreciación. Algunos puntos destacados del curso incluyen:

- **Caja Chica:** Configuración, saldo inicial, gastos y reposición del fondo.

- **Activos Fijos:** Registro de bienes, vida útil y cuentas contables.

- **Depreciación:** Cálculo mensual y reportes de activos.

¡Controla tus fondos y activos con ERP TSI!
', '/assets/images/platform/modules/contabilidad.svg', '', '/assets/images/platform/courses/caja-chica-activos.jpg', 8, 'Y', now()),
(0, 9, 6, 4, 'Gestión de Producción', 'Planifica y controla la fabricación en el ERP TSI: órdenes de producción, consumo de insumos con guías internas, ingreso de productos terminados, liquidación y reportes de producción.', 'Bienvenido al curso de Gestión de Producción en el sistema ERP TSI. Aprenderás a transformar pedidos en órdenes de producción y a controlar los consumos y costos de tu planta. Algunos puntos destacados del curso incluyen:

- **Planificación:** Órdenes de producción a partir de pedidos y proyecciones.

- **Ejecución:** Consumo de insumos e ingreso de productos terminados.

- **Cierre:** Liquidación de órdenes y reportes de costos.

¡Produce con eficiencia y control de costos con ERP TSI!
', '/assets/images/platform/modules/produccion.svg', '', '/assets/images/platform/courses/gestion-produccion.jpg', 9, 'Y', now())
ON CONFLICT DO NOTHING;

INSERT INTO public.tbl_class (id_company, id_class, id_course, id_teacher, type_class, position, title, description, markdown_content, url_image, id_video, url_video, duration, status, create_at) VALUES
(0, 201, 2, 3, 'PROMO', 1, 'Introducción', 'Introducción al Módulo de Logística', 'Bienvenido al curso. En esta presentación conocerás el alcance del Módulo de Logística y cómo se integra con compras, almacén y contabilidad.

- **Alcance del Módulo:** Qué procesos cubre y quiénes participan en cada uno.

- **Integración:** Cómo los movimientos logísticos alimentan la contabilidad y los costos.
', '/assets/images/platform/classes/-obE3WUN4Pk.jpg', '-obE3WUN4Pk', 'https://www.youtube.com/embed/-obE3WUN4Pk', 137, 'Y', now()),
(0, 202, 2, 3, 'TAG', 2, 'Compras', 'Del requerimiento al ingreso de la mercadería', '', '', '', '', NULL, 'Y', now()),
(0, 203, 2, 3, 'CLASS', 3, 'Requerimiento de Compra', 'Registro y aprobación de requerimientos de compra', 'El requerimiento de compra es el punto de partida del abastecimiento: un área solicita bienes o servicios y logística los atiende.

- **Registro:** Artículos, cantidades, centro de costo y fecha requerida.

- **Aprobación:** Flujo de autorización antes de convertirlo en orden de compra.
', '/assets/images/platform/classes/aokmUgZOVWY.jpg', 'aokmUgZOVWY', 'https://www.youtube.com/embed/aokmUgZOVWY', 172, 'Y', now()),
(0, 204, 2, 3, 'CLASS', 4, 'Orden de Compra', 'Emisión de órdenes de compra a proveedores', 'La orden de compra formaliza el acuerdo con el proveedor: precios, cantidades, moneda y condiciones de pago.

- **Desde el Requerimiento:** Genera la orden a partir de requerimientos aprobados.

- **Seguimiento:** Controla los saldos pendientes de recepción.
', '/assets/images/platform/classes/a7Ap0KEzK-8.jpg', 'a7Ap0KEzK-8', 'https://www.youtube.com/embed/a7Ap0KEzK-8', 138, 'Y', now()),
(0, 205, 2, 3, 'CLASS', 5, 'Ingreso con Orden de Compra', 'Ingreso de mercadería al almacén con referencia a la orden', 'Al llegar la mercadería se registra el ingreso al almacén referenciando la orden de compra, lo que actualiza stock y saldos.

- **Recepción:** Verifica artículos y cantidades contra la orden.

- **Recepciones Parciales:** La orden queda con saldo pendiente hasta completarse.
', '/assets/images/platform/classes/It-p83pCZz0.jpg', 'It-p83pCZz0', 'https://www.youtube.com/embed/It-p83pCZz0', 324, 'Y', now()),
(0, 206, 2, 3, 'CLASS', 6, 'Guía de Remisión por Compra', 'Registro de la guía de remisión por motivo de compra', 'La guía de remisión sustenta el traslado de los bienes desde el proveedor. Veremos cómo registrarla y vincularla al ingreso.

- **Datos de Traslado:** Punto de partida, llegada y motivo de traslado.

- **Vinculación:** Relación entre guía, orden de compra e ingreso.
', '/assets/images/platform/classes/CM3yz_pFXF8.jpg', 'CM3yz_pFXF8', 'https://www.youtube.com/embed/CM3yz_pFXF8', 198, 'Y', now()),
(0, 207, 2, 3, 'TAG', 7, 'Almacén', 'Movimientos internos, inventarios y reposición', '', '', '', '', NULL, 'Y', now()),
(0, 208, 2, 3, 'CLASS', 8, 'Guía Interna', 'Movimientos internos de almacén', 'Las guías internas registran ingresos, salidas y transferencias que no provienen de una compra o venta.

- **Tipos de Movimiento:** Consumos, transferencias entre almacenes y ajustes.

- **Trazabilidad:** Cada movimiento queda documentado con su motivo.
', '/assets/images/platform/classes/eJlqzRFlCOs.jpg', 'eJlqzRFlCOs', 'https://www.youtube.com/embed/eJlqzRFlCOs', 195, 'Y', now()),
(0, 209, 2, 3, 'CLASS', 9, 'Toma de Inventario de Apertura', 'Carga del inventario inicial del almacén', 'La toma de inventario de apertura registra las existencias físicas con las que el almacén empieza a operar en el sistema.

- **Preparación:** Conteo físico por almacén y ubicación.

- **Carga:** Registro de cantidades y costos iniciales.
', '/assets/images/platform/classes/4VzwhSCdWxI.jpg', '4VzwhSCdWxI', 'https://www.youtube.com/embed/4VzwhSCdWxI', 186, 'Y', now()),
(0, 210, 2, 3, 'CLASS', 10, 'Listas Kanban', 'Creación y carga de listas Kanban', 'Las listas Kanban definen los niveles de stock de reposición de cada artículo para automatizar el abastecimiento.

- **Creación:** Define artículos, almacén y cantidades de reposición.

- **Carga Masiva:** Importa listas completas en pocos pasos.
', '/assets/images/platform/classes/xRQ5J6O1mq8.jpg', 'xRQ5J6O1mq8', 'https://www.youtube.com/embed/xRQ5J6O1mq8', 202, 'Y', now()),
(0, 211, 2, 3, 'CLASS', 11, 'Alertas de Stock', 'Alertas de stock y requerimientos automáticos', 'Cuando el stock baja del mínimo definido en la lista Kanban, el sistema alerta y facilita generar el requerimiento de compra.

- **Alertas:** Identifica artículos por debajo del nivel mínimo.

- **Requerimientos:** Genera la solicitud de reposición desde la alerta.
', '/assets/images/platform/classes/mI_Hy1hmC84.jpg', 'mI_Hy1hmC84', 'https://www.youtube.com/embed/mI_Hy1hmC84', 160, 'Y', now()),
(0, 212, 2, 3, 'FINAL', 12, 'Reportes y Otros Usos', 'Reportes logísticos y cierre del curso', 'Cerramos el curso revisando los principales reportes de logística: kardex, stock valorizado y seguimiento de compras.

- **Reportes:** Consulta y exporta la información para la toma de decisiones.

- **Siguientes Pasos:** Rinde el examen del curso para validar lo aprendido.
', '/assets/images/platform/classes/rcMLbp7Nz60.jpg', 'rcMLbp7Nz60', 'https://www.youtube.com/embed/rcMLbp7Nz60', 203, 'Y', now()),
(0, 301, 3, 3, 'TAG', 1, 'Artículos', 'Mantenimiento del catálogo de artículos', '', '', '', '', NULL, 'Y', now()),
(0, 302, 3, 3, 'CLASS', 2, 'Mantenimiento de Artículos - Parte 1', 'Creación de artículos y datos generales', 'Aprende a crear artículos con la información mínima necesaria para comprarlos, venderlos y controlarlos en el almacén.

- **Datos Generales:** Código, descripción, unidad de medida y familia.

- **Buenas Prácticas:** Nomenclatura clara para evitar artículos duplicados.
', '/assets/images/platform/classes/yle99BupZV0.jpg', 'yle99BupZV0', 'https://www.youtube.com/embed/yle99BupZV0', 245, 'Y', now()),
(0, 303, 3, 3, 'CLASS', 3, 'Mantenimiento de Artículos - Parte 2', 'Archivos, atributos y configuración avanzada', 'Completamos la ficha del artículo con archivos adjuntos, atributos adicionales y parámetros de control.

- **Archivos:** Adjunta fichas técnicas e imágenes del artículo.

- **Atributos:** Clasificaciones que facilitan filtros y reportes.
', '/assets/images/platform/classes/bM53uN9Vnf0.jpg', 'bM53uN9Vnf0', 'https://www.youtube.com/embed/bM53uN9Vnf0', 278, 'Y', now()),
(0, 304, 3, 3, 'CLASS', 4, 'Código SUNAT en Artículos', 'Asignación del código de producto UNSPSC', 'SUNAT exige consignar el código de producto (catálogo UNSPSC) en los comprobantes electrónicos. Veremos cómo asignarlo a cada artículo.

- **Catálogo UNSPSC:** Estándar de Naciones Unidas para clasificar bienes y servicios.

- **Asignación:** Búsqueda y registro del código en la ficha del artículo.
', '/assets/images/platform/classes/pEC6LSL0oA4.jpg', 'pEC6LSL0oA4', 'https://www.youtube.com/embed/pEC6LSL0oA4', 186, 'Y', now()),
(0, 305, 3, 3, 'CLASS', 5, 'Código SUNAT - Carga Masiva', 'Carga masiva de códigos UNSPSC', 'Cuando el catálogo es grande, la carga masiva permite asignar el código SUNAT a muchos artículos en un solo proceso.

- **Plantilla:** Prepara el archivo con artículos y códigos.

- **Validación:** Revisa los resultados de la carga y corrige observaciones.
', '/assets/images/platform/classes/0Svo_XQRZF4.jpg', '0Svo_XQRZF4', 'https://www.youtube.com/embed/0Svo_XQRZF4', 223, 'Y', now()),
(0, 306, 3, 3, 'TAG', 6, 'Proveedores', 'Registro y clasificación de proveedores', '', '', '', '', NULL, 'Y', now()),
(0, 307, 3, 3, 'CLASS', 7, 'Mantenimiento de Proveedores', 'Registro de proveedores y sus datos', 'Registra a tus proveedores con su RUC, datos de contacto, condiciones de pago y cuentas bancarias.

- **Datos Tributarios:** RUC de 11 dígitos, razón social y condición.

- **Condiciones:** Moneda, forma y plazo de pago por defecto.
', '/assets/images/platform/classes/4S1QKbffKHs.jpg', '4S1QKbffKHs', 'https://www.youtube.com/embed/4S1QKbffKHs', 226, 'Y', now()),
(0, 308, 3, 3, 'CLASS', 8, 'Clases de Proveedor', 'Creación de clases y asignación a proveedores', 'Las clases permiten agrupar a los proveedores por rubro, tipo o condición para filtrarlos en reportes y procesos.

- **Creación de Clases:** Define los criterios de clasificación de tu empresa.

- **Asignación:** Relaciona cada proveedor con sus clases.
', '/assets/images/platform/classes/xqxV4KtP4r8.jpg', 'xqxV4KtP4r8', 'https://www.youtube.com/embed/xqxV4KtP4r8', 262, 'Y', now()),
(0, 309, 3, 3, 'TAG', 9, 'Integración Contable', 'Cuentas contables de los artículos', '', '', '', '', NULL, 'Y', now()),
(0, 310, 3, 3, 'CLASS', 10, 'Cuentas Contables en Artículos - Parte 1', 'Configuración individual de cuentas (clases 18 y 19)', 'Las clases 18 y 19 del artículo definen las cuentas contables que se usarán en sus movimientos, como el costo de ventas.

- **Configuración Individual:** Asigna las cuentas desde la ficha del artículo.

- **Asientos Automáticos:** Las ventas y salidas generan su asiento sin digitación manual.
', '/assets/images/platform/classes/SunPmbUAh1M.jpg', 'SunPmbUAh1M', 'https://www.youtube.com/embed/SunPmbUAh1M', 210, 'Y', now()),
(0, 311, 3, 3, 'FINAL', 11, 'Cuentas Contables en Artículos - Parte 2', 'Configuración masiva de cuentas y cierre del curso', 'Cerramos el curso configurando las cuentas contables de forma masiva para todo el catálogo de artículos.

- **Carga Masiva:** Actualiza las clases 18 y 19 de muchos artículos a la vez.

- **Siguientes Pasos:** Rinde el examen del curso para validar lo aprendido.
', '/assets/images/platform/classes/rHCeIEIYmFs.jpg', 'rHCeIEIYmFs', 'https://www.youtube.com/embed/rHCeIEIYmFs', 276, 'Y', now()),
(0, 401, 4, 1, 'PROMO', 1, 'Introducción', 'Introducción al Proceso Comercial', 'Conoce las etapas del proceso comercial en ERP TSI y cómo cada documento se enlaza con el siguiente.

- **Etapas:** Cotización, pedido, despacho, facturación y postventa.

- **Integración:** Impacto en inventario, cuentas por cobrar y contabilidad.
', '/assets/images/platform/classes/tTN9PQse1kc.jpg', 'tTN9PQse1kc', 'https://www.youtube.com/embed/tTN9PQse1kc', 112, 'Y', now()),
(0, 402, 4, 1, 'TAG', 2, 'Preventa', 'Cotizaciones y pedidos', '', '', '', '', NULL, 'Y', now()),
(0, 403, 4, 1, 'CLASS', 3, 'Cotización', 'Elaboración de cotizaciones para clientes', 'La cotización es la propuesta formal al cliente con artículos, precios, descuentos y condiciones comerciales.

- **Registro:** Cliente, artículos, lista de precios y vigencia.

- **Seguimiento:** Convierte la cotización aprobada en orden de pedido.
', '/assets/images/platform/classes/7XH3akdi2jI.jpg', '7XH3akdi2jI', 'https://www.youtube.com/embed/7XH3akdi2jI', 258, 'Y', now()),
(0, 404, 4, 1, 'CLASS', 4, 'Órdenes de Pedido', 'Registro y aprobación de órdenes de pedido', 'La orden de pedido confirma lo que el cliente compra y es la base para el despacho y la facturación.

- **Desde la Cotización:** Genera el pedido sin volver a digitar.

- **Control:** Revisa saldos pendientes de despacho y facturación.
', '/assets/images/platform/classes/hBKOppZfD5M.jpg', 'hBKOppZfD5M', 'https://www.youtube.com/embed/hBKOppZfD5M', 157, 'Y', now()),
(0, 405, 4, 1, 'TAG', 5, 'Despacho y Facturación', 'Guías y comprobantes de venta', '', '', '', '', NULL, 'Y', now()),
(0, 406, 4, 1, 'CLASS', 6, 'Guía de Remisión', 'Emisión de la guía de remisión al cliente', 'La guía de remisión sustenta el traslado de la mercadería hacia el cliente y descuenta el stock del almacén.

- **Desde el Pedido:** Despacha total o parcialmente la orden.

- **Datos de Traslado:** Transportista, vehículo, punto de partida y llegada.
', '/assets/images/platform/classes/aJvrLSGpf14.jpg', 'aJvrLSGpf14', 'https://www.youtube.com/embed/aJvrLSGpf14', 112, 'Y', now()),
(0, 407, 4, 1, 'CLASS', 7, 'Comprobante de Venta', 'Emisión de facturas y boletas', 'Emite el comprobante de venta a partir del pedido o la guía: factura para clientes con RUC y boleta para consumidores finales.

- **Factura o Boleta:** Elige el tipo según el cliente y el uso del crédito fiscal.

- **IGV:** Cálculo automático del impuesto al 18%.
', '/assets/images/platform/classes/aazqLEO3ync.jpg', 'aazqLEO3ync', 'https://www.youtube.com/embed/aazqLEO3ync', 209, 'Y', now()),
(0, 408, 4, 1, 'CLASS', 8, 'Venta por Anticipado', 'Facturación de anticipos de clientes', 'Cuando el cliente paga antes de recibir el bien, se emite el comprobante al recibir el anticipo y luego se aplica en la factura final.

- **Anticipo:** Registro del comprobante por el pago recibido.

- **Aplicación:** Descuento del anticipo en el comprobante final.
', '/assets/images/platform/classes/OeWh_pARNAo.jpg', 'OeWh_pARNAo', 'https://www.youtube.com/embed/OeWh_pARNAo', 140, 'Y', now()),
(0, 409, 4, 1, 'TAG', 9, 'Postventa', 'Devoluciones y notas de crédito', '', '', '', '', NULL, 'Y', now()),
(0, 410, 4, 1, 'CLASS', 10, 'Orden de Devolución', 'Registro de devoluciones de clientes', 'La orden de devolución registra la mercadería que el cliente regresa y su reingreso al almacén.

- **Motivos:** Producto defectuoso, error de despacho u otros.

- **Reingreso:** Actualización del stock con la mercadería devuelta.
', '/assets/images/platform/classes/-skZnJNyriM.jpg', '-skZnJNyriM', 'https://www.youtube.com/embed/-skZnJNyriM', 172, 'Y', now()),
(0, 411, 4, 1, 'FINAL', 11, 'Nota de Crédito', 'Emisión de notas de crédito y cierre del curso', 'La nota de crédito anula o reduce el importe de un comprobante ya emitido. Cerramos el curso con este documento clave de la postventa.

- **Tipos:** Anulación total, devolución parcial o descuento.

- **Siguientes Pasos:** Rinde el examen del curso para validar lo aprendido.
', '/assets/images/platform/classes/YTWQFw3_lvc.jpg', 'YTWQFw3_lvc', 'https://www.youtube.com/embed/YTWQFw3_lvc', 155, 'Y', now()),
(0, 501, 5, 1, 'PROMO', 1, 'Facturación desde la App TSI Suite', 'Emisión de CPE desde el celular', 'Descubre cómo emitir comprobantes electrónicos desde la app TSI Suite, ideal para vendedores en campo.

- **Movilidad:** Factura desde cualquier lugar con tu celular.

- **Integración:** Los comprobantes se registran en el ERP al instante.
', '/assets/images/platform/classes/KWgqu7gKsd8.jpg', 'KWgqu7gKsd8', 'https://www.youtube.com/embed/KWgqu7gKsd8', 205, 'Y', now()),
(0, 502, 5, 1, 'TAG', 2, 'Emisión y Envío', 'Comprobantes electrónicos y SUNAT', '', '', '', '', NULL, 'Y', now()),
(0, 503, 5, 1, 'CLASS', 3, 'CPE desde Punto de Venta', 'Emisión de comprobantes en caja tienda', 'En el punto de venta se emiten boletas y facturas electrónicas de forma rápida para atender al cliente en mostrador.

- **Caja Tienda:** Apertura de caja y emisión de comprobantes.

- **Medios de Pago:** Efectivo, tarjeta y otros medios.
', '/assets/images/platform/classes/LnaJEbAnOpc.jpg', 'LnaJEbAnOpc', 'https://www.youtube.com/embed/LnaJEbAnOpc', 168, 'Y', now()),
(0, 504, 5, 1, 'CLASS', 4, 'Envío Masivo de CPE', 'Envío de varios comprobantes en un solo proceso', 'El envío masivo permite remitir a SUNAT o al OSE todos los comprobantes pendientes en un solo proceso.

- **Pendientes:** Identifica comprobantes no enviados.

- **Respuesta:** Revisa el estado y las observaciones devueltas.
', '/assets/images/platform/classes/w7tTvvY5358.jpg', 'w7tTvvY5358', 'https://www.youtube.com/embed/w7tTvvY5358', 148, 'Y', now()),
(0, 505, 5, 1, 'CLASS', 5, 'Envío a SUNAT y Portal Web', 'Publicación de comprobantes en el portal de clientes', 'Además de enviarlos a SUNAT, los comprobantes se publican en el portal web para que los clientes los consulten.

- **Envío:** Comprobantes firmados en formato XML.

- **Portal:** Actualización de comprobantes disponibles para los clientes.
', '/assets/images/platform/classes/ZInIvpYWvh0.jpg', 'ZInIvpYWvh0', 'https://www.youtube.com/embed/ZInIvpYWvh0', 228, 'Y', now()),
(0, 506, 5, 1, 'TAG', 6, 'Anulaciones', 'Baja de facturas y boletas', '', '', '', '', NULL, 'Y', now()),
(0, 507, 5, 1, 'CLASS', 7, 'Anular una Factura', 'Procedimiento para anular facturas electrónicas', 'Una factura electrónica aceptada no se elimina: se da de baja con una comunicación de baja o se corrige con una nota de crédito, según el caso.

- **Comunicación de Baja:** Informa a SUNAT la anulación dentro del plazo permitido.

- **Nota de Crédito:** Alternativa cuando ya no procede la baja.
', '/assets/images/platform/classes/OqBnHBz7I9E.jpg', 'OqBnHBz7I9E', 'https://www.youtube.com/embed/OqBnHBz7I9E', 267, 'Y', now()),
(0, 508, 5, 1, 'CLASS', 8, 'Anular una Boleta', 'Procedimiento para anular boletas electrónicas', 'Las boletas de venta electrónicas se anulan informándolas en el resumen diario con el estado de anulación.

- **Resumen Diario:** Mecanismo de envío y anulación de boletas.

- **Verificación:** Confirma el estado de la boleta en SUNAT.
', '/assets/images/platform/classes/VzUgl_m04oE.jpg', 'VzUgl_m04oE', 'https://www.youtube.com/embed/VzUgl_m04oE', 237, 'Y', now()),
(0, 509, 5, 1, 'CLASS', 9, 'Activar Documentos Anulados', 'Reactivación de documentos anulados por error', 'Si un documento se anuló por error en el sistema antes de informarse a SUNAT, puede reactivarse siguiendo el procedimiento adecuado.

- **Cuándo Aplica:** Documentos anulados internamente y no informados.

- **Control:** Registro de quién y cuándo reactivó el documento.
', '/assets/images/platform/classes/AG5gYAQHp4M.jpg', 'AG5gYAQHp4M', 'https://www.youtube.com/embed/AG5gYAQHp4M', 143, 'Y', now()),
(0, 510, 5, 1, 'FINAL', 10, 'Descarga de Comprobantes en el Portal', 'Consulta y descarga de CPE y cierre del curso', 'Cerramos el curso mostrando cómo tus clientes descargan sus comprobantes en PDF y XML desde el portal web.

- **Autoservicio:** Menos llamadas pidiendo copias de comprobantes.

- **Siguientes Pasos:** Rinde el examen del curso para validar lo aprendido.
', '/assets/images/platform/classes/x7fgdlYJfPk.jpg', 'x7fgdlYJfPk', 'https://www.youtube.com/embed/x7fgdlYJfPk', 134, 'Y', now()),
(0, 601, 6, 2, 'TAG', 1, 'Configuración Contable', 'Plan de cuentas, libros y asientos', '', '', '', '', NULL, 'Y', now()),
(0, 602, 6, 2, 'CLASS', 2, 'Plan de Cuentas', 'Configuración del plan de cuentas', 'El plan de cuentas es la estructura sobre la que se registran todas las operaciones. Lo configuraremos tomando como base el PCGE.

- **Estructura:** Niveles, cuentas de movimiento y naturaleza.

- **Destinos:** Cuentas de destino y amarres automáticos.
', '/assets/images/platform/classes/n1XAKFxFnOE.jpg', 'n1XAKFxFnOE', 'https://www.youtube.com/embed/n1XAKFxFnOE', 585, 'Y', now()),
(0, 603, 6, 2, 'CLASS', 3, 'Cuentas por Libros', 'Asignación de cuentas a cada libro contable', 'Define qué cuentas se usan en cada libro (compras, ventas, caja y bancos, diario) para agilizar el registro.

- **Libros:** Relación entre libro y cuentas permitidas.

- **Control:** Evita registros en cuentas incorrectas.
', '/assets/images/platform/classes/kpgtIJ1RADs.jpg', 'kpgtIJ1RADs', 'https://www.youtube.com/embed/kpgtIJ1RADs', 159, 'Y', now()),
(0, 604, 6, 2, 'CLASS', 4, 'Mantener Asientos', 'Registro y edición de asientos contables', 'Registra asientos manuales en los libros y revisa los generados automáticamente por otros módulos.

- **Partida Doble:** El total del debe siempre debe ser igual al del haber.

- **Consulta:** Búsqueda y edición de asientos por libro y periodo.
', '/assets/images/platform/classes/IHT00Cs3RLE.jpg', 'IHT00Cs3RLE', 'https://www.youtube.com/embed/IHT00Cs3RLE', 250, 'Y', now()),
(0, 605, 6, 2, 'TAG', 5, 'Registro de Compras', 'Facturas, detracciones y honorarios', '', '', '', '', NULL, 'Y', now()),
(0, 606, 6, 2, 'CLASS', 6, 'Registro de Compras - Parte 1', 'Registro de facturas de proveedores', 'Aprende a registrar los comprobantes de compra con su base imponible, IGV y cuenta de gasto o existencia.

- **Datos del Comprobante:** Proveedor, serie, número, fecha y moneda.

- **Distribución:** Cuentas y centros de costo.
', '/assets/images/platform/classes/bAsQ0AneDbo.jpg', 'bAsQ0AneDbo', 'https://www.youtube.com/embed/bAsQ0AneDbo', 227, 'Y', now()),
(0, 607, 6, 2, 'CLASS', 7, 'Registro de Compras - Parte 2', 'Casos especiales del registro de compras', 'Revisamos casos frecuentes: compras en dólares, notas de crédito de proveedores y documentos no domiciliados.

- **Moneda Extranjera:** Uso del tipo de cambio de la fecha del comprobante.

- **Validaciones:** Controles para evitar duplicados.
', '/assets/images/platform/classes/GDwKDM7zUEw.jpg', 'GDwKDM7zUEw', 'https://www.youtube.com/embed/GDwKDM7zUEw', 141, 'Y', now()),
(0, 608, 6, 2, 'CLASS', 8, 'Compra Afecta a Detracción', 'Registro de facturas sujetas al SPOT', 'En una compra afecta a detracción, el comprador deposita un porcentaje del importe en la cuenta del proveedor en el Banco de la Nación.

- **Registro:** Tipo y porcentaje de detracción del servicio o bien.

- **Constancia:** Registro de la constancia de depósito.
', '/assets/images/platform/classes/dnvht-JOotc.jpg', 'dnvht-JOotc', 'https://www.youtube.com/embed/dnvht-JOotc', 332, 'Y', now()),
(0, 609, 6, 2, 'CLASS', 9, 'Recibos por Honorarios', 'Registro de servicios de terceros (cuarta categoría)', 'Registra los recibos por honorarios electrónicos y la retención del impuesto a la renta de cuarta categoría cuando corresponda.

- **Retención:** 8% cuando el importe supera S/ 1,500.

- **Suspensión:** Sin retención si el emisor presenta su constancia de suspensión.
', '/assets/images/platform/classes/rpjPY69WOoA.jpg', 'rpjPY69WOoA', 'https://www.youtube.com/embed/rpjPY69WOoA', 252, 'Y', now()),
(0, 610, 6, 2, 'TAG', 10, 'Ventas y Cierre', 'Asientos de venta y periodos', '', '', '', '', NULL, 'Y', now()),
(0, 611, 6, 2, 'CLASS', 11, 'Asiento de Venta', 'Revisión del asiento de venta y corrección de errores', 'Analizamos el asiento que genera una venta y cómo corregir errores frecuentes de cuentas no definidas.

- **Estructura:** Cuenta 12 al debe; 40 y 70 al haber.

- **Errores Comunes:** Cuentas faltantes en artículos o clientes.
', '/assets/images/platform/classes/D7lAarKRSBg.jpg', 'D7lAarKRSBg', 'https://www.youtube.com/embed/D7lAarKRSBg', 173, 'Y', now()),
(0, 612, 6, 2, 'FINAL', 12, 'Inicializar un Nuevo Periodo', 'Apertura de periodos y cierre del curso', 'Cerramos el curso abriendo un nuevo periodo contable para continuar registrando operaciones.

- **Apertura:** Habilita el periodo siguiente en todos los libros.

- **Siguientes Pasos:** Rinde el examen del curso para validar lo aprendido.
', '/assets/images/platform/classes/jfshAzc7GDQ.jpg', 'jfshAzc7GDQ', 'https://www.youtube.com/embed/jfshAzc7GDQ', 304, 'Y', now()),
(0, 701, 7, 4, 'PROMO', 1, 'Flujo de Caja con TSI Suite Web', 'Introducción al flujo de caja', 'Conoce el tablero de flujo de caja de TSI Suite Web y cómo resume los ingresos y egresos de la empresa.

- **Visión General:** Saldos, cobranzas y pagos en un solo lugar.

- **Decisiones:** Anticipa faltantes o excedentes de efectivo.
', '/assets/images/platform/classes/tZmiC0ZPypA.jpg', 'tZmiC0ZPypA', 'https://www.youtube.com/embed/tZmiC0ZPypA', 102, 'Y', now()),
(0, 702, 7, 4, 'TAG', 2, 'Cuentas por Cobrar', 'Cobranza a clientes', '', '', '', '', NULL, 'Y', now()),
(0, 703, 7, 4, 'CLASS', 3, 'Pago Directo', 'Pago directo en la planilla de cobranza', 'Registra el cobro total de un documento del cliente desde la planilla de cobranza.

- **Planilla de Cobranza:** Agrupa los cobros del día por banco o caja.

- **Cancelación:** El documento queda con saldo cero.
', '/assets/images/platform/classes/YiS--Sy9z70.jpg', 'YiS--Sy9z70', 'https://www.youtube.com/embed/YiS--Sy9z70', 200, 'Y', now()),
(0, 704, 7, 4, 'CLASS', 4, 'Pago Amortizado', 'Cobros parciales de documentos', 'Cuando el cliente paga solo una parte, se registra un pago amortizado y el documento conserva su saldo pendiente.

- **Amortización:** Registro del importe parcial cobrado.

- **Saldo:** Seguimiento del monto pendiente.
', '/assets/images/platform/classes/4SEcuvkjm5E.jpg', '4SEcuvkjm5E', 'https://www.youtube.com/embed/4SEcuvkjm5E', 182, 'Y', now()),
(0, 705, 7, 4, 'CLASS', 5, 'Cobranza por Depósito de Detracción', 'Aplicación de detracciones depositadas por clientes', 'Registra en la planilla de cobranza los depósitos de detracción que tus clientes realizan en tu cuenta del Banco de la Nación.

- **Constancia:** Número y fecha del depósito.

- **Aplicación:** Cancela la porción detraída del documento.
', '/assets/images/platform/classes/cqkwiMSEXvo.jpg', 'cqkwiMSEXvo', 'https://www.youtube.com/embed/cqkwiMSEXvo', 201, 'Y', now()),
(0, 706, 7, 4, 'TAG', 6, 'Cuentas por Pagar', 'Pagos a proveedores', '', '', '', '', NULL, 'Y', now()),
(0, 707, 7, 4, 'CLASS', 7, 'Compensación de Deuda', 'Compensación con proveedores que también son clientes', 'Cruza una cuenta por cobrar con una por pagar del mismo tercero para cancelarlas sin mover dinero.

- **Requisito:** El tercero debe ser cliente y proveedor a la vez.

- **Registro:** Ambos documentos se actualizan en una sola operación.
', '/assets/images/platform/classes/HgQdhDd-pRI.jpg', 'HgQdhDd-pRI', 'https://www.youtube.com/embed/HgQdhDd-pRI', 109, 'Y', now()),
(0, 708, 7, 4, 'CLASS', 8, 'Planilla de Pagos', 'Programación y registro de pagos a proveedores', 'La planilla de pagos agrupa los documentos de proveedores que se pagarán en una fecha y desde una cuenta determinada.

- **Selección:** Documentos vencidos o por vencer.

- **Registro:** Medio de pago y cuenta bancaria.
', '/assets/images/platform/classes/55DBbkj0UPI.jpg', '55DBbkj0UPI', 'https://www.youtube.com/embed/55DBbkj0UPI', 197, 'Y', now()),
(0, 709, 7, 4, 'CLASS', 9, 'Pago Masivo a Proveedores', 'Generación de pagos masivos', 'Genera en un solo proceso los pagos de muchos proveedores, listos para cargarlos en la banca por internet.

- **Archivo Bancario:** Formato listo para el banco.

- **Conciliación:** Actualización automática de saldos.
', '/assets/images/platform/classes/KFO6cFYpR3M.jpg', 'KFO6cFYpR3M', 'https://www.youtube.com/embed/KFO6cFYpR3M', 196, 'Y', now()),
(0, 710, 7, 4, 'CLASS', 10, 'Pago Masivo de Detracciones', 'Depósito masivo de detracciones en SUNAT', 'Prepara el archivo de pago masivo de detracciones de tus proveedores y registra las constancias de depósito.

- **Archivo SUNAT:** Generación del lote de detracciones.

- **Constancias:** Registro de los depósitos realizados.
', '/assets/images/platform/classes/HVU22RArqSc.jpg', 'HVU22RArqSc', 'https://www.youtube.com/embed/HVU22RArqSc', 315, 'Y', now()),
(0, 711, 7, 4, 'FINAL', 11, 'Flujo de Caja en CxC y CxP', 'Flujo de caja integrado y cierre del curso', 'Cerramos el curso viendo cómo las cuentas por cobrar y por pagar alimentan el flujo de caja proyectado.

- **Proyección:** Cobros y pagos esperados por fecha de vencimiento.

- **Siguientes Pasos:** Rinde el examen del curso para validar lo aprendido.
', '/assets/images/platform/classes/eKAwbG_Wpz0.jpg', 'eKAwbG_Wpz0', 'https://www.youtube.com/embed/eKAwbG_Wpz0', 176, 'Y', now()),
(0, 801, 8, 2, 'TAG', 1, 'Caja Chica', 'Fondo fijo para gastos menores', '', '', '', '', NULL, 'Y', now()),
(0, 802, 8, 2, 'CLASS', 2, 'Configurar Cuenta de Caja Chica', 'Configuración de la cuenta de pago de caja chica', 'Antes de operar, se configura la cuenta contable y el responsable del fondo de caja chica.

- **Cuenta:** Cuenta de efectivo asociada al fondo.

- **Responsable:** Custodio que rinde los gastos.
', '/assets/images/platform/classes/rwSWt3B2qIs.jpg', 'rwSWt3B2qIs', 'https://www.youtube.com/embed/rwSWt3B2qIs', 100, 'Y', now()),
(0, 803, 8, 2, 'CLASS', 3, 'Asiento de Saldo Inicial', 'Registro contable del fondo inicial', 'Registra el asiento de apertura del fondo para reflejar en contabilidad el efectivo entregado al responsable.

- **Apertura:** Transferencia del banco a la caja chica.

- **Control:** Saldo inicial conciliado con el fondo físico.
', '/assets/images/platform/classes/pBbpBUTtTU0.jpg', 'pBbpBUTtTU0', 'https://www.youtube.com/embed/pBbpBUTtTU0', 94, 'Y', now()),
(0, 804, 8, 2, 'CLASS', 4, 'Caja Chica - Parte 1', 'Registro de gastos en caja chica', 'Registra los gastos menores pagados con el fondo, sustentados con sus comprobantes.

- **Comprobantes:** Boletas, facturas y tickets de gastos menores.

- **Distribución:** Cuentas de gasto y centros de costo.
', '/assets/images/platform/classes/iV203sMH_C0.jpg', 'iV203sMH_C0', 'https://www.youtube.com/embed/iV203sMH_C0', 128, 'Y', now()),
(0, 805, 8, 2, 'CLASS', 5, 'Caja Chica - Parte 2', 'Rendición y reposición del fondo', 'Rinde los gastos acumulados y repón el fondo por el importe gastado para que vuelva a su monto original.

- **Rendición:** Resumen de comprobantes del periodo.

- **Reposición:** Reembolso del importe gastado.
', '/assets/images/platform/classes/BZYF-nNDshc.jpg', 'BZYF-nNDshc', 'https://www.youtube.com/embed/BZYF-nNDshc', 163, 'Y', now()),
(0, 806, 8, 2, 'TAG', 6, 'Activos Fijos', 'Registro y depreciación de activos', '', '', '', '', NULL, 'Y', now()),
(0, 807, 8, 2, 'CLASS', 7, 'Registro de Activo Fijo', 'Alta de activos fijos en el sistema', 'Registra los activos fijos de la empresa con su costo, fecha de adquisición, vida útil y cuentas contables.

- **Ficha del Activo:** Código, descripción, ubicación y responsable.

- **Cuentas:** Cuenta 33 del activo y 39 de depreciación acumulada.
', '/assets/images/platform/classes/3B7G76uJeqc.jpg', '3B7G76uJeqc', 'https://www.youtube.com/embed/3B7G76uJeqc', 199, 'Y', now()),
(0, 808, 8, 2, 'CLASS', 8, 'Depreciación de Activos Fijos', 'Cálculo mensual de la depreciación', 'La depreciación distribuye el costo del activo a lo largo de su vida útil. Veremos cómo calcularla y contabilizarla.

- **Método:** Línea recta: el mismo importe cada periodo.

- **Asiento:** Gasto por depreciación contra depreciación acumulada.
', '/assets/images/platform/classes/GgWok7ovRIc.jpg', 'GgWok7ovRIc', 'https://www.youtube.com/embed/GgWok7ovRIc', 199, 'Y', now()),
(0, 809, 8, 2, 'FINAL', 9, 'Reportes de Activos Fijos', 'Reportes de activos y cierre del curso', 'Cerramos el curso revisando los reportes de activos fijos: inventario, depreciación acumulada y valor neto.

- **Reportes:** Formatos útiles para auditoría y SUNAT.

- **Siguientes Pasos:** Rinde el examen del curso para validar lo aprendido.
', '/assets/images/platform/classes/6NjlXu7Yq9Q.jpg', '6NjlXu7Yq9Q', 'https://www.youtube.com/embed/6NjlXu7Yq9Q', 157, 'Y', now()),
(0, 901, 9, 4, 'PROMO', 1, 'Introducción', 'Introducción al Módulo de Producción', 'Conoce el alcance del Módulo de Producción y cómo se integra con logística, ventas y contabilidad.

- **Flujo:** Pedido, orden de producción, consumos, producto terminado y liquidación.

- **Beneficios:** Costos reales y trazabilidad de cada lote.
', '/assets/images/platform/classes/AiflQ8a40YU.jpg', 'AiflQ8a40YU', 'https://www.youtube.com/embed/AiflQ8a40YU', 152, 'Y', now()),
(0, 902, 9, 4, 'TAG', 2, 'Planificación', 'Órdenes de producción', '', '', '', '', NULL, 'Y', now()),
(0, 903, 9, 4, 'CLASS', 3, 'Visión General de Producción', 'Recorrido por las opciones del módulo', 'Recorremos las principales opciones del módulo: maestros de productos, recetas y procesos productivos.

- **Recetas:** Lista de materiales e insumos por producto.

- **Procesos:** Etapas de fabricación configuradas en el sistema.
', '/assets/images/platform/classes/4MZ1LdvL-Bk.jpg', '4MZ1LdvL-Bk', 'https://www.youtube.com/embed/4MZ1LdvL-Bk', 457, 'Y', now()),
(0, 904, 9, 4, 'CLASS', 4, 'Órdenes de Producción', 'Creación y seguimiento de órdenes de producción', 'La orden de producción autoriza fabricar una cantidad de producto y reserva los insumos necesarios.

- **Creación:** Producto, cantidad, fecha y receta.

- **Estados:** Seguimiento desde la emisión hasta la liquidación.
', '/assets/images/platform/classes/gdG_0-sPYio.jpg', 'gdG_0-sPYio', 'https://www.youtube.com/embed/gdG_0-sPYio', 196, 'Y', now()),
(0, 905, 9, 4, 'TAG', 5, 'Consumos', 'Guías internas de producción', '', '', '', '', NULL, 'Y', now()),
(0, 906, 9, 4, 'CLASS', 6, 'Guías Internas - Parte 1', 'Salida de insumos hacia producción', 'Registra con guías internas la salida de materias primas e insumos del almacén hacia la orden de producción.

- **Consumo:** Insumos asignados a la orden.

- **Stock:** Actualización inmediata del almacén de materias primas.
', '/assets/images/platform/classes/qxgWkS8MnzM.jpg', 'qxgWkS8MnzM', 'https://www.youtube.com/embed/qxgWkS8MnzM', 181, 'Y', now()),
(0, 907, 9, 4, 'CLASS', 7, 'Guías Internas - Parte 2', 'Ingreso de productos terminados', 'Al terminar la fabricación, se registra el ingreso del producto terminado al almacén con referencia a la orden.

- **Ingreso:** Cantidades producidas y lote.

- **Control:** Comparación entre lo planificado y lo producido.
', '/assets/images/platform/classes/WYMk4FI-EZ0.jpg', 'WYMk4FI-EZ0', 'https://www.youtube.com/embed/WYMk4FI-EZ0', 125, 'Y', now()),
(0, 908, 9, 4, 'TAG', 8, 'Caso Práctico y Cierre', 'Webinar, liquidación y reportes', '', '', '', '', NULL, 'Y', now()),
(0, 909, 9, 4, 'CLASS', 9, 'Webinar: Proceso de Producción', 'Caso práctico completo del proceso productivo', 'En este webinar recorremos un caso real de principio a fin, integrando ventas, producción y logística.

- **Caso Integral:** Del pedido del cliente al producto terminado.

- **Preguntas Frecuentes:** Dudas habituales de los usuarios de planta.
', '/assets/images/platform/classes/zbg2CRqjivg.jpg', 'zbg2CRqjivg', 'https://www.youtube.com/embed/zbg2CRqjivg', 1280, 'Y', now()),
(0, 910, 9, 4, 'FINAL', 10, 'Reportes, Liquidación y Soporte', 'Liquidación de órdenes y cierre del curso', 'Cerramos el curso liquidando las órdenes de producción y revisando los reportes de costos y consumos.

- **Liquidación:** Cierre de la orden con su costo real.

- **Siguientes Pasos:** Rinde el examen del curso para validar lo aprendido.
', '/assets/images/platform/classes/h0-_7XefN5Y.jpg', 'h0-_7XefN5Y', 'https://www.youtube.com/embed/h0-_7XefN5Y', 121, 'Y', now())
ON CONFLICT DO NOTHING;

INSERT INTO public.tbl_question (id_company, id_question, id_exam, type_question, position, question, alternative1, alternative2, alternative3, alternative4, alternative5, id_answer, answer, score) VALUES
(0, 201, 2, 0, 1, '¿Qué documento inicia formalmente el proceso de compra cuando un área necesita un bien o servicio?', 'Requerimiento de compra', 'Orden de compra', 'Guía de remisión', 'Factura', 'Nota de crédito', 1, 'Requerimiento de compra', 1),
(0, 202, 2, 0, 2, '¿Qué documento se envía al proveedor para formalizar precios, cantidades y condiciones de la compra?', 'Requerimiento de compra', 'Cotización de venta', 'Guía interna', 'Orden de compra', 'Boleta de venta', 4, 'Orden de compra', 1),
(0, 203, 2, 0, 3, 'Al recibir la mercadería de un proveedor, ¿qué operación actualiza el stock del almacén?', 'Salida por consumo', 'Ingreso al almacén con referencia a la orden de compra', 'Transferencia entre almacenes', 'Emisión de nota de crédito', 'Registro de cotización', 2, 'Ingreso al almacén con referencia a la orden de compra', 1),
(0, 204, 2, 0, 4, '¿Qué documento sustenta ante SUNAT el traslado de bienes desde el proveedor hasta el almacén?', 'Boleta de venta', 'Recibo por honorarios', 'Nota de débito', 'Orden de pedido', 'Guía de remisión', 5, 'Guía de remisión', 1),
(0, 205, 2, 0, 5, '¿Para qué se utiliza una guía interna?', 'Para facturar a los clientes', 'Para declarar el IGV mensual', 'Para registrar movimientos de almacén que no provienen de una compra o venta', 'Para registrar la asistencia del personal', 'Para pagar a los proveedores', 3, 'Para registrar movimientos de almacén que no provienen de una compra o venta', 1),
(0, 206, 2, 0, 6, '¿Cuál es el objetivo de la toma de inventario de apertura?', 'Registrar las existencias físicas iniciales con las que el almacén empieza a operar', 'Anular las compras del mes anterior', 'Calcular la planilla de almaceneros', 'Emitir guías de remisión a clientes', 'Cerrar el periodo contable', 1, 'Registrar las existencias físicas iniciales con las que el almacén empieza a operar', 1),
(0, 207, 2, 0, 7, 'En una lista Kanban, ¿qué indica una alerta de stock?', 'Que el artículo fue dado de baja', 'Que el proveedor no tiene RUC activo', 'Que la orden de compra fue anulada', 'Que el stock de un artículo bajó del nivel mínimo y debe reponerse', 'Que el precio de venta cambió', 4, 'Que el stock de un artículo bajó del nivel mínimo y debe reponerse', 1),
(0, 208, 2, 0, 8, '¿Cuál es el orden correcto del flujo de compras?', 'Orden de compra → Requerimiento → Ingreso al almacén', 'Requerimiento → Orden de compra → Ingreso al almacén', 'Ingreso al almacén → Orden de compra → Requerimiento', 'Requerimiento → Ingreso al almacén → Orden de compra', 'Orden de compra → Ingreso al almacén → Requerimiento', 2, 'Requerimiento → Orden de compra → Ingreso al almacén', 1),
(0, 209, 2, 0, 9, 'Al recibir la mercadería, ¿qué se debe verificar contra la orden de compra?', 'El RUC del cliente final', 'El saldo de caja chica', 'La planilla del mes', 'El tipo de cambio de la última venta', 'Que los artículos y cantidades recibidos coincidan con lo solicitado', 5, 'Que los artículos y cantidades recibidos coincidan con lo solicitado', 1),
(0, 210, 2, 0, 10, '¿Qué ocurre con una orden de compra cuando solo se recibe una parte de lo solicitado?', 'Se anula automáticamente', 'Se convierte en factura', 'Queda con saldo pendiente de recepción', 'Se elimina del sistema', 'Se duplica para el siguiente mes', 3, 'Queda con saldo pendiente de recepción', 1),
(0, 301, 3, 0, 1, '¿Qué es el código UNSPSC que se asigna a los artículos?', 'El código de barras interno del almacén', 'Un estándar de Naciones Unidas para clasificar productos y servicios', 'El número de serie de la factura', 'El código de ubigeo del proveedor', 'El código del bien sujeto a detracción', 2, 'Un estándar de Naciones Unidas para clasificar productos y servicios', 1),
(0, 302, 3, 0, 2, '¿Qué entidad exige consignar el código de producto (UNSPSC) en los comprobantes electrónicos?', 'SUNAFIL', 'INDECOPI', 'SBS', 'EsSalud', 'SUNAT', 5, 'SUNAT', 1),
(0, 303, 3, 0, 3, '¿Cuántos dígitos tiene el RUC en el Perú?', '8', '9', '11', '10', '12', 3, '11', 1),
(0, 304, 3, 0, 4, '¿Con qué dígitos inicia el RUC de una persona jurídica?', '20', '10', '15', '17', '30', 1, '20', 1),
(0, 305, 3, 0, 5, '¿Qué información mínima se debe registrar al crear un artículo?', 'Solo el precio de venta', 'Solo una imagen del producto', 'El RUC del cliente', 'Código, descripción y unidad de medida', 'La cuenta bancaria del proveedor', 4, 'Código, descripción y unidad de medida', 1),
(0, 306, 3, 0, 6, '¿Para qué sirve asignar clases a un proveedor?', 'Para calcular su detracción', 'Para agruparlo y filtrarlo por rubro, tipo o condición', 'Para emitirle boletas de venta', 'Para registrar su asistencia', 'Para anular sus facturas', 2, 'Para agruparlo y filtrarlo por rubro, tipo o condición', 1),
(0, 307, 3, 0, 7, 'En el Plan Contable General Empresarial (PCGE), ¿qué cuenta corresponde a Mercaderías?', '60', '70', '40', '12', '20', 5, '20', 1),
(0, 308, 3, 0, 8, 'En el PCGE, ¿qué cuenta registra las Compras?', '20', '70', '60', '42', '10', 3, '60', 1),
(0, 309, 3, 0, 9, '¿Por qué se configuran cuentas contables en los artículos?', 'Para que sus movimientos generen asientos contables automáticos', 'Para fijar el precio de venta', 'Para asignar el código UNSPSC', 'Para bloquear su compra', 'Para definir el almacén por defecto', 1, 'Para que sus movimientos generen asientos contables automáticos', 1),
(0, 310, 3, 0, 10, '¿Cuál es la ventaja de la carga masiva de códigos SUNAT?', 'Evita emitir comprobantes electrónicos', 'Elimina los artículos duplicados', 'Calcula el costo promedio', 'Asignar el código a muchos artículos a la vez sin editarlos uno por uno', 'Genera órdenes de compra automáticas', 4, 'Asignar el código a muchos artículos a la vez sin editarlos uno por uno', 1),
(0, 401, 4, 0, 1, '¿Cuál es el primer documento del proceso comercial cuando un cliente solicita precios?', 'Factura', 'Guía de remisión', 'Cotización', 'Nota de crédito', 'Orden de devolución', 3, 'Cotización', 1),
(0, 402, 4, 0, 2, '¿Qué documento confirma lo que el cliente compra y sirve de base para despachar y facturar?', 'Orden de pedido', 'Cotización', 'Nota de débito', 'Requerimiento de compra', 'Guía interna', 1, 'Orden de pedido', 1),
(0, 403, 4, 0, 3, '¿Qué comprobante se emite a un cliente con RUC que necesita sustentar crédito fiscal?', 'Boleta de venta', 'Ticket sin RUC', 'Guía de remisión', 'Factura', 'Recibo por honorarios', 4, 'Factura', 1),
(0, 404, 4, 0, 4, '¿Qué comprobante se emite normalmente a un consumidor final?', 'Factura', 'Boleta de venta', 'Nota de crédito', 'Liquidación de compra', 'Guía de remisión', 2, 'Boleta de venta', 1),
(0, 405, 4, 0, 5, '¿Cuál es la tasa general del IGV en el Perú, incluido el IPM?', '16%', '19%', '10%', '12%', '18%', 5, '18%', 1),
(0, 406, 4, 0, 6, '¿Qué documento se emite para anular o reducir el importe de una factura ya emitida?', 'Nota de débito', 'Guía de remisión', 'Nota de crédito', 'Orden de pedido', 'Cotización', 3, 'Nota de crédito', 1),
(0, 407, 4, 0, 7, 'En una venta por anticipado, ¿cuándo se emite el comprobante del anticipo?', 'Cuando se recibe el pago, antes de entregar el bien', 'Solo al entregar el bien', 'Al cierre del año fiscal', 'Nunca, los anticipos no requieren comprobante', 'Cuando el cliente lo solicite por escrito', 1, 'Cuando se recibe el pago, antes de entregar el bien', 1),
(0, 408, 4, 0, 8, '¿Qué documento acompaña el traslado de la mercadería hacia el cliente?', 'Cotización', 'Orden de pedido', 'Nota de crédito', 'Guía de remisión remitente', 'Recibo de caja', 4, 'Guía de remisión remitente', 1),
(0, 409, 4, 0, 9, '¿Qué documento registra la mercadería que el cliente regresa al almacén?', 'Orden de compra', 'Orden de devolución', 'Guía interna de consumo', 'Cotización', 'Planilla de cobranza', 2, 'Orden de devolución', 1),
(0, 410, 4, 0, 10, '¿Cuál es el orden correcto del proceso comercial?', 'Comprobante → Cotización → Orden de pedido → Guía de remisión', 'Guía de remisión → Cotización → Comprobante → Orden de pedido', 'Orden de pedido → Comprobante → Cotización → Guía de remisión', 'Cotización → Comprobante → Orden de pedido → Guía de remisión', 'Cotización → Orden de pedido → Guía de remisión → Comprobante', 5, 'Cotización → Orden de pedido → Guía de remisión → Comprobante', 1),
(0, 501, 5, 0, 1, '¿Qué significa la sigla CPE?', 'Control de Pagos Externos', 'Código de Producto Estándar', 'Certificado de Proveedor Electrónico', 'Comprobante de Pago Electrónico', 'Cuenta de Pago Empresarial', 4, 'Comprobante de Pago Electrónico', 1),
(0, 502, 5, 0, 2, '¿A qué entidad se informan los comprobantes electrónicos, directamente o a través de un OSE?', 'INDECOPI', 'SUNAT', 'SUNARP', 'SUNAFIL', 'Banco de la Nación', 2, 'SUNAT', 1),
(0, 503, 5, 0, 3, '¿Qué es un OSE?', 'Un tipo de boleta de venta', 'Un software de planillas', 'Un banco autorizado para detracciones', 'Un formato de guía de remisión', 'Un Operador de Servicios Electrónicos que valida los CPE por encargo de SUNAT', 5, 'Un Operador de Servicios Electrónicos que valida los CPE por encargo de SUNAT', 1),
(0, 504, 5, 0, 4, '¿Qué mecanismo se usa para anular ante SUNAT una factura electrónica que no debió emitirse?', 'Nota de débito', 'Guía de remisión', 'Comunicación de baja', 'Orden de devolución', 'Reemitirla con el mismo número', 3, 'Comunicación de baja', 1),
(0, 505, 5, 0, 5, '¿Cómo se informan y anulan las boletas de venta electrónicas?', 'Mediante el resumen diario', 'Mediante una cotización', 'Con una guía interna', 'Con una orden de pedido', 'No se pueden anular', 1, 'Mediante el resumen diario', 1),
(0, 506, 5, 0, 6, '¿Con qué letra inicia la serie de una factura electrónica?', 'B', 'T', 'E', 'F', 'R', 4, 'F', 1),
(0, 507, 5, 0, 7, '¿Con qué letra inicia la serie de una boleta de venta electrónica?', 'F', 'B', 'T', 'E', 'R', 2, 'B', 1),
(0, 508, 5, 0, 8, '¿Qué ventaja ofrece el envío masivo de CPE?', 'Evita calcular el IGV', 'Elimina la necesidad de firmar los comprobantes', 'Permite emitir sin RUC', 'Anula automáticamente las boletas', 'Enviar varios comprobantes pendientes en un solo proceso', 5, 'Enviar varios comprobantes pendientes en un solo proceso', 1),
(0, 509, 5, 0, 9, '¿Para qué sirve el portal web de comprobantes?', 'Para declarar la planilla electrónica', 'Para pagar detracciones', 'Para que los clientes consulten y descarguen sus comprobantes en PDF y XML', 'Para registrar compras', 'Para aprobar órdenes de compra', 3, 'Para que los clientes consulten y descarguen sus comprobantes en PDF y XML', 1),
(0, 510, 5, 0, 10, '¿En qué formato se genera el comprobante electrónico firmado que se envía a SUNAT?', 'XML', 'DOCX', 'XLSX', 'CSV', 'PNG', 1, 'XML', 1),
(0, 601, 6, 0, 1, '¿Qué es el plan de cuentas?', 'El presupuesto anual de ventas', 'La lista de proveedores activos', 'El cronograma de pagos a SUNAT', 'El registro de asistencia del personal', 'La estructura ordenada de cuentas con la que la empresa registra sus operaciones', 5, 'La estructura ordenada de cuentas con la que la empresa registra sus operaciones', 1),
(0, 602, 6, 0, 2, '¿Qué plan contable sirve de base para las empresas en el Perú?', 'Plan Contable Gubernamental', 'Plan Tributario Anual', 'Plan Contable General Empresarial (PCGE)', 'Manual de Organización y Funciones', 'Catálogo UNSPSC', 3, 'Plan Contable General Empresarial (PCGE)', 1),
(0, 603, 6, 0, 3, 'En el PCGE, ¿qué cuenta corresponde a Ventas?', '70', '60', '20', '40', '42', 1, '70', 1),
(0, 604, 6, 0, 4, 'En el PCGE, ¿qué cuenta corresponde a Cuentas por pagar comerciales – terceros?', '12', '40', '60', '42', '70', 4, '42', 1),
(0, 605, 6, 0, 5, 'En un asiento contable, ¿qué relación debe existir entre el debe y el haber?', 'El debe siempre es mayor', 'Sus totales deben ser iguales', 'El haber siempre es mayor', 'No guardan relación', 'El debe es el doble del haber', 2, 'Sus totales deben ser iguales', 1),
(0, 606, 6, 0, 6, 'En el asiento de una venta al crédito, ¿qué cuenta se carga al debe?', '70 Ventas', '40 Tributos por pagar', '42 Cuentas por pagar comerciales', '60 Compras', '12 Cuentas por cobrar comerciales – terceros', 5, '12 Cuentas por cobrar comerciales – terceros', 1),
(0, 607, 6, 0, 7, '¿En qué banco se depositan las detracciones (SPOT)?', 'BCRP', 'Banco de Crédito del Perú', 'Banco de la Nación', 'Interbank', 'Cualquier caja municipal', 3, 'Banco de la Nación', 1),
(0, 608, 6, 0, 8, '¿Qué comprobante emite una persona natural por servicios independientes de cuarta categoría?', 'Recibo por honorarios', 'Factura', 'Boleta de venta', 'Liquidación de compra', 'Guía de remisión', 1, 'Recibo por honorarios', 1),
(0, 609, 6, 0, 9, '¿Qué tasa de retención de cuarta categoría se aplica a un recibo por honorarios mayor a S/ 1,500?', '10%', '18%', '4%', '8%', '3%', 4, '8%', 1),
(0, 610, 6, 0, 10, '¿Para qué sirve inicializar un nuevo periodo contable?', 'Para borrar los asientos del periodo anterior', 'Para habilitar el registro de operaciones en el periodo siguiente', 'Para anular las facturas emitidas', 'Para cambiar el RUC de la empresa', 'Para recalcular la planilla', 2, 'Para habilitar el registro de operaciones en el periodo siguiente', 1),
(0, 701, 7, 0, 1, '¿Qué herramienta agrupa los cobros recibidos de clientes para aplicarlos a sus documentos?', 'Planilla de cobranza', 'Orden de compra', 'Guía interna', 'Registro de ventas', 'Cotización', 1, 'Planilla de cobranza', 1),
(0, 702, 7, 0, 2, '¿Qué es un pago amortizado?', 'Un pago que cancela varios años de deuda', 'Un pago anulado', 'Un pago en moneda extranjera', 'Un pago parcial que deja saldo pendiente en el documento', 'Un pago sin comprobante', 4, 'Un pago parcial que deja saldo pendiente en el documento', 1),
(0, 703, 7, 0, 3, '¿En qué consiste la compensación de deuda?', 'Condonar la deuda de un cliente', 'Cruzar una cuenta por cobrar y una por pagar del mismo tercero sin mover dinero', 'Pagar con tarjeta de crédito', 'Refinanciar un préstamo bancario', 'Emitir una nota de débito', 2, 'Cruzar una cuenta por cobrar y una por pagar del mismo tercero sin mover dinero', 1),
(0, 704, 7, 0, 4, '¿Qué es la planilla de pagos?', 'La planilla de remuneraciones del personal', 'El registro de asistencia', 'La lista de precios de venta', 'El resumen diario de boletas', 'Un documento que agrupa los pagos a proveedores de una fecha', 5, 'Un documento que agrupa los pagos a proveedores de una fecha', 1),
(0, 705, 7, 0, 5, '¿Cuál es la principal ventaja del pago masivo a proveedores?', 'Evitar registrar las facturas de compra', 'No pagar detracciones', 'Generar muchos pagos en un solo proceso, listos para el banco', 'Eliminar la conciliación bancaria', 'Emitir facturas a los proveedores', 3, 'Generar muchos pagos en un solo proceso, listos para el banco', 1),
(0, 706, 7, 0, 6, '¿Dónde se depositan las detracciones de los proveedores?', 'En su cuenta de detracciones del Banco de la Nación', 'En la cuenta corriente del comprador', 'En la caja chica', 'En una AFP', 'En la cuenta de EsSalud', 1, 'En su cuenta de detracciones del Banco de la Nación', 1),
(0, 707, 7, 0, 7, '¿Qué muestra el flujo de caja?', 'El inventario valorizado', 'La lista de artículos sin stock', 'Los asientos de apertura', 'Las entradas y salidas de efectivo en un periodo', 'La planilla de vacaciones', 4, 'Las entradas y salidas de efectivo en un periodo', 1),
(0, 708, 7, 0, 8, 'En el PCGE, ¿qué cuenta corresponde a Cuentas por cobrar comerciales – terceros?', '42', '12', '10', '40', '70', 2, '12', 1),
(0, 709, 7, 0, 9, 'En el PCGE, ¿qué cuenta corresponde a Cuentas por pagar comerciales – terceros?', '12', '46', '60', '10', '42', 5, '42', 1),
(0, 710, 7, 0, 10, 'Tras un pago directo por el importe total, ¿cómo queda el documento por cobrar?', 'Con saldo duplicado', 'Anulado ante SUNAT', 'Cancelado, con saldo cero', 'Pendiente de aprobación del cliente', 'Convertido en letra', 3, 'Cancelado, con saldo cero', 1),
(0, 801, 8, 0, 1, '¿Qué es la caja chica?', 'La cuenta corriente principal de la empresa', 'Un fondo fijo de efectivo para gastos menores y urgentes', 'Un préstamo bancario de corto plazo', 'El saldo de ventas al contado', 'Un fondo para pagar la planilla', 2, 'Un fondo fijo de efectivo para gastos menores y urgentes', 1),
(0, 802, 8, 0, 2, '¿Cómo se repone habitualmente la caja chica?', 'Depositando las ventas del día', 'Con una nota de crédito', 'Solicitando un préstamo', 'Anulando los gastos del mes', 'Rindiendo los comprobantes y reembolsando el importe gastado', 5, 'Rindiendo los comprobantes y reembolsando el importe gastado', 1),
(0, 803, 8, 0, 3, 'En el PCGE, ¿en qué cuenta se registra el efectivo de caja?', '12 Cuentas por cobrar', '33 Propiedad, planta y equipo', '10 Efectivo y equivalentes de efectivo', '42 Cuentas por pagar', '60 Compras', 3, '10 Efectivo y equivalentes de efectivo', 1),
(0, 804, 8, 0, 4, '¿Qué es la depreciación?', 'La distribución sistemática del costo de un activo fijo durante su vida útil', 'El aumento del valor de un activo', 'Un impuesto municipal', 'La venta de un activo', 'El costo de mantenimiento mensual', 1, 'La distribución sistemática del costo de un activo fijo durante su vida útil', 1),
(0, 805, 8, 0, 5, '¿Qué método de depreciación asigna el mismo importe en cada periodo?', 'Saldos decrecientes', 'Suma de dígitos', 'Unidades producidas', 'Línea recta', 'Doble saldo decreciente', 4, 'Línea recta', 1),
(0, 806, 8, 0, 6, 'En el PCGE, ¿qué cuenta agrupa la Propiedad, planta y equipo?', '20', '33', '39', '68', '10', 2, '33', 1),
(0, 807, 8, 0, 7, 'En el PCGE, ¿en qué cuenta se registra la depreciación acumulada?', '33', '68', '20', '42', '39', 5, '39', 1),
(0, 808, 8, 0, 8, '¿Cuál es el porcentaje máximo anual de depreciación tributaria para equipos de procesamiento de datos?', '10%', '20%', '25%', '5%', '33%', 3, '25%', 1),
(0, 809, 8, 0, 9, '¿Cuál es la tasa general de depreciación tributaria anual para edificios y construcciones?', '5%', '10%', '20%', '25%', '3%', 1, '5%', 1),
(0, 810, 8, 0, 10, '¿Para qué se registra el asiento de saldo inicial de caja chica?', 'Para cerrar el año fiscal', 'Para depreciar los activos', 'Para anular gastos rechazados', 'Para reflejar en contabilidad el fondo con el que empieza a operar', 'Para declarar el IGV', 4, 'Para reflejar en contabilidad el fondo con el que empieza a operar', 1),
(0, 901, 9, 0, 1, '¿Qué documento autoriza fabricar una cantidad determinada de un producto?', 'Orden de compra', 'Cotización', 'Orden de producción', 'Nota de crédito', 'Guía de remisión remitente', 3, 'Orden de producción', 1),
(0, 902, 9, 0, 2, '¿Para qué se usan las guías internas en producción?', 'Para registrar la salida de insumos y el ingreso de productos terminados', 'Para facturar al cliente', 'Para pagar a los proveedores', 'Para registrar la asistencia', 'Para enviar comprobantes a SUNAT', 1, 'Para registrar la salida de insumos y el ingreso de productos terminados', 1),
(0, 903, 9, 0, 3, '¿Qué es la receta o lista de materiales de un producto?', 'La lista de precios de venta', 'El catálogo de proveedores', 'El historial de ventas', 'El detalle de insumos y cantidades necesarios para fabricarlo', 'El plan de cuentas', 4, 'El detalle de insumos y cantidades necesarios para fabricarlo', 1),
(0, 904, 9, 0, 4, '¿Qué es la liquidación de una orden de producción?', 'La venta del producto terminado', 'El cierre que compara lo consumido y producido para obtener el costo real', 'La anulación de la orden', 'El pago a los operarios', 'La compra de materia prima', 2, 'El cierre que compara lo consumido y producido para obtener el costo real', 1),
(0, 905, 9, 0, 5, '¿Cuáles son los tres elementos del costo de producción?', 'Ventas, compras y gastos', 'Activo, pasivo y patrimonio', 'IGV, renta y detracciones', 'Caja, bancos y valores', 'Materia prima directa, mano de obra directa y costos indirectos de fabricación', 5, 'Materia prima directa, mano de obra directa y costos indirectos de fabricación', 1),
(0, 906, 9, 0, 6, 'En el PCGE, ¿qué cuenta corresponde a Productos terminados?', '20', '24', '21', '23', '25', 3, '21', 1),
(0, 907, 9, 0, 7, 'En el PCGE, ¿qué cuenta corresponde a Materias primas?', '24', '21', '20', '60', '33', 1, '24', 1),
(0, 908, 9, 0, 8, 'En el PCGE, ¿qué cuenta registra la Variación de la producción almacenada?', '70', '61', '69', '71', '79', 4, '71', 1),
(0, 909, 9, 0, 9, '¿Qué estado indica que una orden de producción ya no admite nuevos consumos?', 'Emitida', 'Liquidada', 'En proceso', 'Pendiente', 'Programada', 2, 'Liquidada', 1),
(0, 910, 9, 0, 10, '¿Qué beneficio tiene planificar la producción a partir de pedidos y proyecciones de venta?', 'Eliminar el control de calidad', 'Evitar el registro de consumos', 'No emitir comprobantes', 'Reducir el IGV por pagar', 'Fabricar lo necesario, evitando faltantes y exceso de stock', 5, 'Fabricar lo necesario, evitando faltantes y exceso de stock', 1)
ON CONFLICT DO NOTHING;

INSERT INTO public.tbl_comment (id_company, id_comment, id_class, type_comment, register_user, register_date, like_comment, dislike_comment, markdown_content, id_comment_ref, status, create_at) VALUES
(0, 101, 203, 'QUEST', 2, TIMESTAMP '2026-12-01 09:14:00', 6, 0, '¿Un requerimiento puede tener artículos para **dos centros de costo** distintos?', NULL, 'Y', now()),
(0, 102, 203, 'RESPONSE', 4, TIMESTAMP '2026-12-01 10:02:00', 4, 0, 'Sí, el centro de costo se asigna por línea. Cada artículo puede ir a un centro de costo diferente dentro del mismo requerimiento.', 101, 'Y', now()),
(0, 103, 203, 'RESPONSE', 2, TIMESTAMP '2026-12-01 10:20:00', 1, 0, '¡Perfecto, gracias!', 101, 'Y', now()),
(0, 104, 403, 'QUEST', 3, TIMESTAMP '2026-12-03 16:40:00', 5, 0, '¿La cotización descuenta stock o solo lo hace la guía de remisión?', NULL, 'Y', now()),
(0, 105, 403, 'RESPONSE', 4, TIMESTAMP '2026-12-03 17:05:00', 7, 0, 'La cotización no mueve stock. El inventario se descuenta al emitir la **guía de remisión** (o el comprobante, si la venta es sin guía).', 104, 'Y', now()),
(0, 106, 507, 'QUEST', 2, TIMESTAMP '2026-12-05 11:30:00', 9, 0, 'Si el cliente ya registró la factura en su contabilidad, ¿igual puedo darla de baja?', NULL, 'Y', now()),
(0, 107, 507, 'RESPONSE', 4, TIMESTAMP '2026-12-05 12:10:00', 8, 0, 'En ese caso lo recomendable es emitir una **nota de crédito** por anulación de la operación, así ambos registros cuadran.', 106, 'Y', now()),
(0, 108, 507, 'CONTRIBUTION', 3, TIMESTAMP '2026-12-06 08:45:00', 3, 0, 'Muy útil, nosotros siempre teníamos dudas con las anulaciones fuera de plazo.', NULL, 'Y', now()),
(0, 109, 608, 'QUEST', 3, TIMESTAMP '2026-12-08 15:20:00', 4, 0, '¿Dónde registro la constancia de depósito de la detracción?', NULL, 'Y', now()),
(0, 110, 608, 'RESPONSE', 4, TIMESTAMP '2026-12-08 15:48:00', 5, 0, 'En la planilla de pagos de detracciones; al registrar la constancia el sistema cancela la parte detraída de la factura.', 109, 'Y', now())
ON CONFLICT DO NOTHING;

SELECT setval('public.seq_tbl_comment_id_comment', GREATEST((SELECT max(id_comment) FROM public.tbl_comment), (SELECT last_value FROM public.seq_tbl_comment_id_comment)));

-- Course 1: per-video class thumbnails instead of the shared module banner.
UPDATE public.tbl_class SET url_image = '/assets/images/platform/classes/' || id_video || '.jpg'
WHERE id_company = 0 AND id_course = 1 AND coalesce(id_video, '') <> '' AND url_image = '/assets/images/platform/background-rrhh.jpg';
UPDATE public.tbl_class SET url_image = '' WHERE id_company = 0 AND id_course = 1 AND type_class = 'TAG' AND url_image = '/assets/images/platform/background-rrhh.jpg';
UPDATE public.tbl_course SET url_background = '/assets/images/platform/courses/planilla-rrhh.jpg' WHERE id_company = 0 AND id_course = 1 AND url_background = '/assets/images/platform/background-rrhh.jpg';
