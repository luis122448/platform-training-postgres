-- 13-class-descriptions.sql
-- Descriptions of the 94 video classes, written from each video (frames and subtitles)
-- (source: GrupoTSI/DESCRIPCIONES_VIDEOS/descripciones_completadas.json).
-- Updates description (<= 250) and markdown_content (<= 4000) only; class titles are kept,
-- they are the short names of the course outline. Rows without id_class (new courses,
-- script 11) are matched by id_video among classes 1000+. Idempotent: safe to run again.

-- 0qGCO7cH_kg · ERP TSI PLANILLA DE RR.HH.
UPDATE public.tbl_class SET description = 'Conoce las capacidades principales del módulo de planillas de ERP TSI para configurar tu empresa, gestionar el legajo electrónico, exportar declaraciones y generar asientos contables.',
  markdown_content = 'En este video introductorio conoces cómo **ERP TSI** aborda problemas habituales en planillas, como el error de cálculo, la inseguridad de datos y el incumplimiento de normas, mediante herramientas adaptadas a la regulación peruana.

- **Personalización de Negocio**: desde **Configuración de planilla** parametrizas opciones como **Cargo**, **Estado Personal**, **Situación**, **Concepto PDT**, **Tipo de personal**, **Clase tipo de cálculo** y **Motivos**, además de agregar registros con **+ Nuevo** en **Lista de cargos** y definir turnos.
- **Legajo Electrónico**: en la ficha **Personal** centralizas la información del colaborador en pestañas como **General**, **Periodo laboral**, **Regimen pensionario**, **Documentos**, **Derecho habiente**, **Contratos**, **CTS** y **Turnos**, registrando datos personales, puesto y cuenta bancaria con **Guardar**.
- **Exportación de información**: obtienes en un clic los reportes y archivos para declarar ante **SUNAT**, **PLAME**, **PDT**, **AFPnet** y bancos.
- **Respaldo en la nube y normativa**: **ERP TSI**, con tecnología **Oracle**, permite digitalizar documentos en la nube y cumple las normas peruanas vigentes.
- **Asientos contables**: exportas la información de planilla para contabilizar los cálculos en minutos.

**Consejo:** Configura primero los catálogos de **Configuración de planilla** antes de cargar cada **Legajo Electrónico** para agilizar tus declaraciones en **PLAME** y **AFPnet**.',
  update_at = now()
WHERE id_company = 0 AND id_class = 1 AND id_video = '0qGCO7cH_kg';

-- koWWF7jwdK8 · Configuración de planilla
UPDATE public.tbl_class SET description = 'Aprende a acceder al módulo Planilla de RRHH en TSI Oracle y a gestionar los mantenimientos de Cargo y Factores, como la UIT, el tope de aportación AFP y la remuneración mínima vital.',
  markdown_content = 'En este video verás cómo ingresar al módulo **Planilla de RRHH** de **TSI Oracle** y configurar los mantenimientos del menú **Configuración**. Gran parte de las tablas ya vienen preconfiguradas, pero deberás adaptar los cargos y actualizar los factores de cada período.

- Inicia sesión con tus credenciales en **TSI Oracle**, selecciona **Planilla de RRHH** en el menú principal e ingresa al **Módulo de Planilla RRHH**.
- Entra a **Configuración** para ver las opciones de **Configuración de planilla**, como **Cargo**, **Estado Personal**, **Situación**, **Factores**, **Concepto PDT** y **Tipo de planilla**.
- En **Cargo**, haz clic en **+ Nuevo**, ingresa **Código** y **Nombre** y pulsa **Guardar**; en **Lista de cargos** también puedes modificar con el ícono de lápiz o eliminar con el tacho.
- En **Factores**, revisa los parámetros que cambian por período o ley: **001 VALOR UIT POR PERIODOS**, **006 TOPE APORTACION AFP** y **013 REMUNERACION MINIMA VITAL**.
- Abre el menú de opciones del factor, elige **Códigos** y pulsa **+ Nuevo** para registrar **Código**, **Descripción**, **Clase** (**Periodo**), **Tipo Dato** (**VREAL**) y el importe en **V.Real**, y luego **Guardar**.

**Consejo:** Registra el tope de aportación AFP y la remuneración mínima vital vigentes antes de calcular planillas para no descontar de más al trabajador en el seguro.',
  update_at = now()
WHERE id_company = 0 AND id_class = 3 AND id_video = 'koWWF7jwdK8';

-- 89U_qY29s-g · Centro de Costos y AFP
UPDATE public.tbl_class SET description = 'Aprende a configurar centros de costos contables y a gestionar los registros y primas y seguros mensuales de las AFP en el módulo de planillas de ERP TSI Oracle.',
  markdown_content = 'En esta clase revisarás **Centro costo** y **AFP** dentro de **Archivos** en el módulo de planillas de **ERP TSI Oracle**.

- Ingresa a **Archivos** › **Centro costo** para ver **Centro de Costo** con los campos **Código**, **Descripción**, **Subcentro de costo**, **Destino** y **Activo**.
- Edita un registro en **Modificar centro de costos**: asocia la cuenta contable en **Código**, marca **Subcentro de costos** o **Destino** para habilitar la cuenta en **Destino** y pulsa **Guardar**.
- Abre **Archivos** › **AFP** para ver **Lista AFP** con las entidades y el **SISTEMA NACIONAL DE PENSIONES** como referencia del régimen pensionario.
- Edita una entidad para ver en la pestaña **AFP** su **Código**, **Clase**, **Descripción**, **Abreviación**, **Cuenta Contable**, **R.U.C.** y **Destino** (**Debe**/**Haber**).
- En **Primas y Seguros**, elige **Periodo** y **Mes** y pulsa **Buscar** para ver **FONDO PENSIONES (AFP)**, **SEGURO INVALIDEZ Y SEPELIO (AFP)**, **COMISION (AFP)** y **COMISION MIXTA**.
- Si el mes no tiene datos, pulsa **Replicar mes anterior** y confirma para copiar el mes previo, o usa **Generar nuevo** y edita cada tasa.

**Consejo:** Revisa que el mes anterior tenga cargadas sus primas y seguros, porque el módulo de planillas solo replica las tasas automáticamente si el mes previo tiene datos.',
  update_at = now()
WHERE id_company = 0 AND id_class = 4 AND id_video = '89U_qY29s-g';

-- gvdFeK2HpHM · Personal
UPDATE public.tbl_class SET description = 'Aprende a registrar y configurar la ficha completa de cada trabajador en el módulo de planillas de ERP TSI, desde sus datos generales y régimen pensionario hasta documentos, legajo, contratos, clases PLAME y conceptos fijos.',
  markdown_content = 'En el módulo de planillas de **ERP TSI**, antes de calcular la planilla debes registrar la ficha de cada trabajador en **Archivos** > **Personal**. Primero guardas los datos iniciales y luego completas sus pestañas de configuración.

- En **Personal**, pulsa **+ Nuevo** y llena la pestaña **General**: **Código** (DNI), nombres, **Email** (para el envío de boletas), **Cargo**, datos bancarios (**Banco**, **Tipo de cuenta**, **Moneda**, **Nro. Cuenta**), **Modalidad de contrato**, **AFP** u ONP y foto (hasta 15 MB); luego haz clic en **Guardar**.
- Vuelve a **Personal**, presiona **Buscar**, abre el menú junto al código y elige **Modificar** para acceder a las demás pestañas.
- En **Periodo laboral**, pulsa **Nuevo** y registra la fecha **Desde**; **Hasta** se llena solo al cesar.
- En **Regimen pensionario**, agrega con **Nuevo** la **AFP** y la fecha **Desde**.
- En **Documentos**, valida el **DNI** y añade con **Nuevo** el **204 - CARNET SEGURO** (si aplica) y el **205 - CUSPP (AFP)** (obligatorio si tiene AFP).
- En **Derecho habiente**, registra a los familiares del trabajador u otro asegurado regular de EsSalud.
- En **Legajo**, crea un ítem con **Código** y **Descripción**, y sube archivos en **Documentos Adjuntos** con **Importar archivo**.
- En **Centro costo**, asigna el **% Distribución** (debe sumar 100%) y en **Contratos** registra la duración y adjunta el documento.
- En **Clase**, revisa datos del PLAME como **1001 TIPO DE DOCUMENTO AFP** y **1100 RECIBE BOLETA DE PAGO**.
- En **Conceptos fijos**, filtra **Periodo** y **Mes** y edita con el lápiz importes como **001 SUELDO BASICO** y **200 ASIGNACION FAMILIAR**.

**Consejo:** Registra el **Email** del trabajador, ingresa el **CUSPP (AFP)** en **Documentos** cuando corresponda y verifica que **Centro costo** sume 100% antes de calcular la planilla.',
  update_at = now()
WHERE id_company = 0 AND id_class = 5 AND id_video = 'gvdFeK2HpHM';

-- ZSGHWCe-A_E · Préstamos al personal
UPDATE public.tbl_class SET description = 'Aprende a registrar préstamos al personal en el módulo de planilla de ERP TSI, configurando fecha, monto, cuotas y observación, y a consultarlos en el registro para su posterior descuento en la boleta de pago.',
  markdown_content = 'En esta clase conocerás la sección **Procesos** del módulo de planilla en **ERP TSI**, enfocada en el registro y consulta de préstamos al personal para su descuento en la planilla.

- En el menú lateral, abre **Procesos** (donde figuran **Préstamos**, **Procesar planilla** y **Declaración y pago AFP**) y selecciona **Préstamos** para entrar a **Registro de Préstamos**.
- Haz clic en **Nuevo** para abrir el formulario **Nuevo Préstamo** en la pestaña **General**.
- En **Personal**, escribe el nombre o apellido del trabajador y presiona Enter o la lupa para buscarlo y seleccionarlo.
- Registra la fecha en **F. Préstamo**, el importe total en **Monto**, los meses de descuento en **Cantidad cuotas** y el monto mensual en **Valor cuota** (el total dividido entre las cuotas).
- Añade en **Observación** una nota breve con el plazo y las fechas de inicio y fin, y pulsa **Guardar**.
- En **Registro de Préstamos**, usa **Filtrar** (junto a **Tipo de Personal**, **Desde** y **Hasta**) para ubicar al trabajador y revisar las columnas **Código**, **Personal**, **Fecha**, **Monto**, **Nro. Cuotas**, **Valor Cuota** y **Saldo**, importe que luego se descontará en la boleta de pago al procesar la planilla.

**Consejo:** Detalla en **Observación** la duración y las fechas de inicio y fin del préstamo para identificar el periodo de descuento al consultarlo en el registro.',
  update_at = now()
WHERE id_company = 0 AND id_class = 6 AND id_video = 'ZSGHWCe-A_E';

-- IdBJbjKuMHw · Procesar Planilla
UPDATE public.tbl_class SET description = 'Aprende a generar, registrar, importar por Excel y calcular una planilla en ERP TSI Suite, además de emitir boletas de remuneración y revisar reportes como el resumen personal y de AFP.',
  markdown_content = 'En **Procesos > Procesar planilla** de **ERP TSI Suite** gestionas el ciclo completo de la planilla: generación, registro o importación de conceptos, cálculo, boletas y reportes.

- En **Consulta Planillas Generadas**, pulsa **+ Nuevo**, elige **Tipo de personal**, **Tipo de planilla** (**NORMAL**, **VACACIONES**, **LIQUIDACIONES**, **PLANILLA CTS**), **Año** y **Mes**, guarda y pulsa **Generar**.
- Haz clic en **Buscar**, entra a **Acciones > Registrar** y en **Registro** usa **Modificar** por trabajador para ingresar conceptos como días efectivos, adelanto de quincena o inasistencias.
- Para registrar varios datos a la vez, usa **Excel > Exportar con data**, llena los importes en la hoja y súbela con **Excel > Seleccionar archivo > Importar**.
- En la opción **Fechas** del trabajador, agrega inasistencias, subsidios o vacaciones indicando **Concepto**, **Fecha Inicio**, **Fecha Final** y **Motivo**.
- Cambia a la pestaña **Calcular**, presiona **Calcular** y revisa el detalle con **Imprimir boleta**.
- En el listado inicial usa **Reportes** (**Resumen personal**, **Resumen Concepto**, **Resumen AFP** para AFPNET y **Asiento Contable**), **Imprimir Boletas**, **Enviar boletas por correo** y **Acciones** (**Refrescar**, **Desactivar** o **Eliminar**).

**Consejo:** Verifica los porcentajes de AFP y conceptos fijos antes de pulsar **Generar**, y utiliza la exportación e importación en Excel para agilizar la carga de importes.',
  update_at = now()
WHERE id_company = 0 AND id_class = 8 AND id_video = 'IdBJbjKuMHw';

-- p_GalfWzeyU · Planilla de Liquidación
UPDATE public.tbl_class SET description = 'Aprende a cesar a un trabajador en el sistema y a generar, importar por Excel, calcular y emitir la boleta y reportes de una planilla de liquidación de beneficios sociales.',
  markdown_content = 'Cuando un trabajador cesa en la empresa, primero registra su baja en el sistema para poder generar, calcular y emitir su planilla de liquidación de beneficios sociales.

- En **Archivos** > **Personal**, busca al trabajador, entra a **Modificar** y registra la fecha de cese en **Hasta** en **Periodo laboral** y **Régimen pensionario**, guardando cada cambio.
- En la pestaña **General**, cambia **Situación** a **CESADO** y pulsa **Guardar**.
- En **Procesos** > **Procesar planilla**, pulsa **Nuevo**, elige **Tipo de personal**, **Tipo de planilla** **LIQUIDACIONES** y el periodo, y guarda. En **ADVERTENCIA!**, verifica AFP, conceptos fijos y trabajador, y pulsa **Generar**.
- Abre la planilla y, en **Registro**, usa **Excel** > **Exportar con data**. Completa vacaciones truncas (meses y días), gratificación trunca, meses de CTS, días efectivos y otros descuentos.
- Guarda el Excel, súbelo con **Seleccionar archivo** e **Importar** y confirma la carga.
- En **Calcular**, pulsa **Calcular** y abre **Imprimir Boleta Liquidación** para revisar la **Liquidación de Beneficios Sociales** con fecha de cese y tiempo laborado.
- Desde **Consulta Planillas Generadas**, genera reportes en **Reportes** (resumen por tipo de planilla, AFP o concepto) y envía la boleta.

**Consejo:** Realiza en paralelo el cálculo en una hoja de Excel para comparar y validar los importes obtenidos en el sistema.',
  update_at = now()
WHERE id_company = 0 AND id_class = 9 AND id_video = 'p_GalfWzeyU';

-- rCwozymO18c · Planilla de Gratificación
UPDATE public.tbl_class SET description = 'Aprende a generar y calcular la gratificación de julio y diciembre dentro de una planilla normal, verificando al personal activo y revisando el detalle en la boleta de pago.',
  markdown_content = 'En esta clase aprenderás a calcular la gratificación de julio y diciembre en una planilla normal del módulo de Planilla. Como requisito previo, cada trabajador debe figurar en estado activo en la opción **Personal** dentro de **Archivos**.

- Ingresa a **Procesos** > **Procesar planilla**, en la pantalla **Consulta Planillas Generadas**, y haz clic en **+ NUEVO**.
- En **Genera planilla**, elige **EMPLEADOS** en **Tipo de personal**, selecciona **NORMAL** en **Tipo de planilla**, define el **Año** y el **Mes** (como **JULIO**) y presiona **Guardar**.
- En la ventana de verificación, revisa el aviso de **Porcentajes AFP**, **Tope de AFP**, **Rem. Mínima Vital**, situación y conceptos fijos; confirma al personal en estado **ACTIVO** y pulsa **Generar**.
- En la lista de planillas generadas (estado **ABIERTA**), abre el menú de la fila y elige **Registrar**.
- En la pestaña **Calcular**, pulsa el botón **Calcular** para obtener los totales de ingresos, descuentos, aportaciones y neto.
- Imprime la **BOLETA DE REMUNERACIÓN** para comprobar el detalle de **SUELDO BASICO**, **GRATIFICACION**, **BONIF.EXTR. LEY N. 30334** y demás conceptos o descuentos según la política de la empresa.

**Consejo:** Revisa previamente los porcentajes de **AFP**, conceptos fijos y la configuración de la gratificación (inasistencias, movilidad o promedios de horas extras, refrigerios y bonos) antes de calcular la planilla.',
  update_at = now()
WHERE id_company = 0 AND id_class = 10 AND id_video = 'rCwozymO18c';

-- VLMxcD9Gy0E · Planilla de Vacaciones
UPDATE public.tbl_class SET description = 'Aprende a generar, configurar y calcular una planilla de vacaciones en el sistema, desde el cambio de situación del trabajador hasta el registro de días y emisión de su boleta.',
  markdown_content = 'En esta clase aprenderás a generar y calcular una planilla de vacaciones para un trabajador con descanso vacacional, configurando su situación y los días del periodo.

- En **Archivos** > **Personal**, busca al trabajador, abre **Modificar** en su menú de acciones, cambia **Situación** a **VACACIONES** y presiona **Guardar**.
- Ve a **Procesos** > **Procesar planilla**, haz clic en **+ Nuevo**, elige **Tipo de personal** (**EMPLEADOS**), **Tipo de planilla** (**V - VACACIONES**), **Año** y **Mes**, y pulsa **Guardar**.
- Verifica los datos en la ventana **ADVERTENCIA!** (porcentajes de **AFP**, conceptos fijos y personal incluido) y haz clic en **Generar** y **Aceptar**.
- Abre la planilla generada y, en la pestaña **Registro**, entra a **Fechas** > **Nuevo** desde el menú del trabajador; selecciona el **Concepto** **DIAS DE VACACIONES**, define **Fecha Inicio** y **Fecha Final**, elige el **Motivo** **S.I. DESCANSO VACACIONAL** y guarda.
- Desde el mismo menú, selecciona **Modificar**, elige el **Concepto** **DIAS EFECTIVOS OPTIMOS**, ingresa el valor (30 en el ejemplo) y presiona **Guardar**.
- Ve a la pestaña **Calcular**, pulsa **Calcular** para obtener ingresos, descuentos de **AFP**, aportes y **Total Neto**, e imprime la **BOLETA DE VACACIONES** o genera el reporte general de la planilla.

**Consejo:** Antes de crear la planilla, cambia la **Situación** del trabajador a **VACACIONES** en **Archivos** > **Personal** para que el sistema lo incluya al momento de generar el periodo.',
  update_at = now()
WHERE id_company = 0 AND id_class = 11 AND id_video = 'VLMxcD9Gy0E';

-- XZ10e7B9pBc · AFP, CTS y Reportes
UPDATE public.tbl_class SET description = 'Aprende a exportar la declaración de AFP para AFPnet, generar el archivo TXT de pago de haberes y emitir reportes de planilla por rango y préstamos en ERP TSI.',
  markdown_content = 'En este tutorial del módulo de Planilla de **ERP TSI** aprenderás a preparar la declaración para **AFPnet**, generar el TXT de pago de haberes y emitir reportes de planilla y préstamos.

- En **Procesos** > **Declaración y pago AFP**, elige **Tipo de Personal**, **Periodo** y **Mes**, y pulsa **Buscar** para listar al personal afecto a AFP.
- En **Excel**, exporta los datos sin cabecera para cumplir el formato; luego ingresa a **AFPnet** (**Aportes** > **Presentación y Pago de Planillas**), elige el **Período de Devengue**, carga el archivo en **Planilla única** y pulsa **CARGAR**.
- En **Procesos** > **Pago de Haberes y CTS-Bancos**, indica **Tipo de Personal**, **Periodo**, **Mes**, **Tipo Planilla**, modalidad (**Haberes (Quincena)**, **Haberes (Mensual)** o **C.T.S.**), **Moneda** y **Banco**; pulsa **Buscar** y **Generar txt** para subirlo a tu banco (como Telecrédito).
- En **Reportes** > **Planilla Rango**, filtra por **Tipo de Personal**, **Periodo**, **Mes Desde**, **Mes Hasta**, **Concepto** (como **004 - INASISTENCIA**) y **Personal** opcional; pulsa **Buscar** e **Imprimir**.
- En **Reportes** > **Cuenta corriente personal**, elige **Tipo de Personal**, **Personal** y **Situación**, y pulsa **Buscar** e **Imprimir** para ver saldos y cuotas de préstamos.

**Consejo:** Registra previamente el banco de la empresa y las cuentas del personal antes de generar el TXT, y exporta el Excel de AFP sin cabecera para que **AFPnet** lo procese sin errores.',
  update_at = now()
WHERE id_company = 0 AND id_class = 13 AND id_video = 'XZ10e7B9pBc';

-- uYx-Wm7BCWc · Fórmulas de Planilla
UPDATE public.tbl_class SET description = 'Aprende a usar la herramienta Visualizar formula planilla en ERP TSI para auditar el cálculo de conceptos en la boleta de remuneración, distinguir entre datos fijos y variables, y corregir configuraciones.',
  markdown_content = 'En esta clase aprenderás a usar **Visualizar formula planilla** en **ERP TSI** para revisar el cálculo de los conceptos de la **BOLETA DE REMUNERACIÓN** y detectar errores de configuración.

- Ingresa a **Herramientas** > **Visualizar formula planilla**, elige **Tipo de personal**, **Período**, **Mes** y **Seleccione Planilla**, pulsa **Buscar** y ubica al trabajador.
- Filtra el concepto a revisar (como **101 SUELDO BASICO**) y ábrelo para ver su **Formula de calculo**, **Datos de la fórmula**, **Resultado** y el desglose en **Leyenda**.
- Haz clic en cada ítem de **Leyenda** para ver su origen: los conceptos fijos salen de **Archivos** > **Personal** > **Conceptos fijos**, y los factores de sistema (como **F003**) son globales.
- Para subfórmulas (como **C021 DIAS LABORADOS**), abre su detalle y pulsa **Refrescar** para verificar días por **FECHA DE INGRESO** y conceptos variables del **Planillón** (como **C004 INASISTENCIA**).
- En cálculos condicionales (como **406 E.P.S**), cambia **Modo de vista** de **PL/SQL** a **Pseudocódigo** para ubicar el concepto evaluado (como **308 AFILIADO EPS 0 NO 1 SI**).
- Edita el valor en **Conceptos fijos** con **Modificar Concepto** y **Guardar**, luego entra a **Procesos** > **Procesar planilla**, usa **Acciones** > **Refrescar**, pulsa **Calcular** y revisa en **Imprimir Boletas**.

**Consejo:** Usa el modo **Pseudocódigo** para entender fórmulas condicionales y recuerda refrescar y recalcular la planilla tras modificar un concepto fijo.',
  update_at = now()
WHERE id_company = 0 AND id_class = 14 AND id_video = 'uYx-Wm7BCWc';

-- XkbXAp_dGyI · Contabilizar Planilla
UPDATE public.tbl_class SET description = 'Aprende a verificar el cuadre de la provisión de planilla en RRHH TSI, exportar el asiento en formato Excel e importarlo en ERP TSI para contabilizarlo en el libro de planilla de empleados.',
  markdown_content = 'En esta clase verás cómo generar el asiento contable de la provisión de planilla exportando el formato desde **RRHH TSI** e importándolo en **ERP TSI**, una vez que las cuentas contables ya están configuradas.

- En **RRHH TSI**, ingresa a **Procesos** y elige **Procesar planilla**. Selecciona el **Mes de proceso** y haz clic en **Buscar**.
- En los resultados, abre las opciones del registro y entra a **Reportes**, **Asiento Contable**, **Por año y mes de proceso** para comprobar en el PDF que el asiento esté cuadrado.
- Ve a **Herramientas** y selecciona **Exportar Asiento**. En **Planilla Remuneraciones**, indica el **Tipo de Personal**, **Periodo** y **Mes**, y pulsa **Exportar formato excel**.
- En **ERP TSI**, entra a **Contabilidad** y abre **Mantener asientos**. Elige el **Libro** (**14 - PLANILLA DE EMPLEADOS**), **Periodo** y **Mes**, y haz clic en **+ Nuevo**.
- Ingresa el **Día** (por ejemplo, el fin de mes), pulsa **Excel**, elige el archivo descargado y confirma la importación con **Sí**.
- Escribe el **Concepto**, haz clic en **Calcular** para validar el cuadre y presiona **Contabilizar** para dejar el asiento en estado **Contabilizado**.

**Consejo:** Revisa primero el reporte de asiento contable por año y mes de proceso para confirmar que la provisión esté saldada antes de exportarla e importarla al módulo contable.',
  update_at = now()
WHERE id_company = 0 AND id_class = 16 AND id_video = 'XkbXAp_dGyI';

-- koWWF7jwdK8 · Disposiciones Finales: Configuración en Planilla de RRHH
UPDATE public.tbl_class SET description = 'Cierra el curso revisando el acceso al módulo de Planilla de Recursos Humanos en TSI Oracle y la configuración de cargos y factores periódicos como la UIT, el tope AFP y la remuneración mínima vital.',
  markdown_content = 'Para cerrar el curso, repasamos el acceso al módulo de Planilla de Recursos Humanos de **TSI Oracle** y las opciones del menú **Configuración**. Aunque muchos parámetros vienen preconfigurados, debes actualizar los datos que cambian por empresa o periodo.

- Inicia sesión con tu **RUC**, usuario y contraseña, haz clic en **Ingresar** y selecciona **Planilla de Recursos Humanos**.
- En **Configuración**, entra a **Cargo** para crear puestos con **Nuevo** (**Código**, **Nombre** y **Guardar**), editarlos con el lápiz o borrarlos con el tacho.
- Abre **Factores** y ubica **001** (**VALOR UIT POR PERIODOS**), **006** (**TOPE APORTACION AFP**) y **013** (**REMUNERACION MINIMA VITAL**).
- En el factor **001**, abre su menú y elige **Códigos**; pulsa **Nuevo**, llena **Código**, **Descripción**, **Clase** (**Periodo**), **Tipo Dato** (**VREAL**) y **V.Real**, y presiona **Guardar**.
- Repite el registro en el factor **006** con el tope vigente de la **AFP** y actualiza el factor **013** si cambia la remuneración mínima vital por ley.
- Ubica en el panel izquierdo el menú **Archivos** (**Personal**, **AFP**, **Concepto** y **Centro costo**) como cierre del recorrido por el módulo.

**Consejo:** Actualiza al inicio de cada periodo la UIT, el tope de aportación AFP y la remuneración mínima vital para evitar descuentos erróneos en la planilla.

Con este repaso final completado, rinde el examen del curso para evaluar tus conocimientos.',
  update_at = now()
WHERE id_company = 0 AND id_class = 18 AND id_video = 'koWWF7jwdK8';

-- -obE3WUN4Pk · Introducción
UPDATE public.tbl_class SET description = 'Conoce el módulo de Logística en ERP TSI Suite, su menú de operaciones, su diferencia frente a Importaciones y la estructura estándar de consulta y registro de documentos.',
  markdown_content = 'Este video introduce el módulo **Logística** en **ERP TSI Suite** para gestionar compras de mercadería, insumos y recursos necesarios en la empresa. También muestra su navegación desde el menú principal y su diseño uniforme con módulos como **Comercial**.

- Desde el **Dashboard** inicial, ubicado junto al menú lateral, ingresas al módulo **Logística** para operar los procesos de compras y almacén.
- Debajo se encuentra **Importaciones**, orientado a compras del extranjero; comparte **Req. de compra**, **Orden de compra** y **Guía interna**, pero agrega **Doc. de importación** y **Costeo de imp.**.
- Al desplegar **Logística**, dispones de **Req. de compra**, **Orden de compra**, **Guía interna**, **Guía interna por almacén**, **Guía de remisión de ingreso**, **Inventario**, **Toma de inventario** y **Soporte**.
- En **Consulta de requerimiento compra** cuentas con los botones **Buscar** y **Nuevo Doc.**, junto con filtros por situación, fecha, lugar de emisión, vendedor, sucursal e interlocutor comercial.
- Al pulsar **Nuevo Doc.**, la pantalla **Req. de Compra** organiza el registro en una cabecera de datos generales (**F. Emisión**, **Motivo**, **Serie**, **Interlocutor comercial**, **Moneda**, **Vendedor**, **Área**) y una grilla de artículos con **+ Adicionar**, **Calcular** y **Guardar**.

**Consejo:** Familiarízate con los filtros de consulta, la cabecera y la grilla de artículos de **Logística**, ya que esa misma estructura se repite en otros documentos y módulos como **Comercial**.',
  update_at = now()
WHERE id_company = 0 AND id_class = 201 AND id_video = '-obE3WUN4Pk';

-- aokmUgZOVWY · Requerimiento de Compra
UPDATE public.tbl_class SET description = 'Aprende a registrar, buscar, visar e imprimir un requerimiento de compra en el módulo Logística del ERP TSI, además de adjuntar archivos y revisar su detalle.',
  markdown_content = 'En esta clase aprenderás a registrar y gestionar un requerimiento de compra en el módulo **Logística** del **ERP TSI**, como punto de partida del flujo de compras en cascada hacia el kardex.

- Accede a **Logística** › **Req. de compra** para abrir **Consulta de requerimiento compra** y haz clic en **Nuevo Doc.** para crear el registro.
- Selecciona al proveedor en **Interlocutor comercial** para cargar sus datos automáticamente (**RUC/DNI/CE**, **Nombre/Razón social**, **Dirección** y **Contacto**) y elige la **Moneda** (**SOLES** o **DÓLARES**).
- Agrega los productos desde **Nuevo item** ingresando **Artículo**, **Cantidad** y **Precio**, y confirma con **+ Adicionar**.
- Haz clic en **Calcular** para verificar los importes (**Valor venta**, **I.G.V.** e **Importe total**), revisa los datos y presiona **Guardar**.
- En **Consulta de requerimiento compra**, verifica las fechas en **Filtrar por fecha** (**Desde** y **Hasta**) y pulsa **Buscar** para encontrar el documento.
- Selecciona el registro para usar las opciones del menú: **Modificar**, **Visar** (impide editar después), **Imprimir** (vista en PDF), **Anular**, **Trazabilidad**, **Documentos adjuntos** (**Importar archivo**, **Descargar** y **Eliminar**) y **Detalle documento** (**Detalle de comprobante**).

**Consejo:** Configura la **Moneda** antes de agregar cualquier artículo, ya que al añadir el primer ítem esta opción se bloquea.',
  update_at = now()
WHERE id_company = 0 AND id_class = 203 AND id_video = 'aokmUgZOVWY';

-- a7Ap0KEzK-8 · Orden de Compra
UPDATE public.tbl_class SET description = 'Aprende a generar una orden de compra nacional en TSI Oracle heredando un requerimiento de compra o reutilizando otro documento, y a visarla, aprobarla y verificar su envío por correo.',
  markdown_content = 'En este video continuarás el proceso de compra nacional en **TSI Oracle** aprendiendo a crear una orden de compra a partir de un requerimiento previo o reutilizando otro documento. Además, verás cómo buscar el registro, aprobarlo y revisar sus opciones posteriores.

- Ingresa en el menú principal a **Logística**, selecciona **Orden de compra** y haz clic en **Nuevo Doc.** para abrir el formulario de **Orden de Compra**.
- Si necesitas duplicar una orden del mismo tipo, pulsa **Reutilizar**, completa la **Serie** y el **Número** en **Documento Origen**, haz clic en **Buscar** y selecciona **Proceder**.
- Para traer datos de un documento predecesor, usa **Doc. Padre**, filtra el **Requerimiento de Compra** por **Proveedores**, **Sucursal**, **Moneda**, **Periodo** o **Mes**, marca el registro y pulsa **Continuar**.
- Revisa los datos e ítems cargados, verifica que **Tipo de compra** esté en **Nacional**, presiona **Calcular** y luego **Guardar**.
- En **Consulta de orden de compra**, presiona **Buscar** para ubicar la orden creada, vísala y apruébala hasta ver la confirmación **Se aprobó correctamente**.
- Al abrir el menú contextual sobre la fila dispones de **Imprimir**, **Anular**, **Trazabilidad**, **Enviar por correo**, **Documentos adjuntos**, **Detalle documento** y **Cerrar documento**.

**Consejo:** Antes de seleccionar **Enviar por correo**, verifica que estén configuradas las cuentas de envío de la empresa y de destino para evitar la alerta **Debe configurar el correo de la empresa**.',
  update_at = now()
WHERE id_company = 0 AND id_class = 204 AND id_video = 'a7Ap0KEzK-8';

-- It-p83pCZz0 · Ingreso con Orden de Compra
UPDATE public.tbl_class SET description = 'Aprende a registrar el ingreso de mercadería al almacén desde una orden de compra nacional en ERP TSI, confirmando cantidades recibidas, enviando el movimiento al kardex y verificando el stock actualizado.',
  markdown_content = 'En esta clase aprenderás a registrar la guía interna de ingreso por compra nacional a partir de una orden de compra en **ERP TSI**, completando el flujo de recepción en almacén.

- Entra al módulo **Logística**, ve a **Guías Internas**, elige **Compras e Importaciones** y selecciona **[02006] Ingreso con orden de compra**.
- En **Guía de ingreso por Órdenes de Compra**, elige la **Ord. compra** y registra **Guía de remisión**, **Fecha de guía remisión**, **Factura**, **Fecha de factura**, **Encargado**, **Almacén** y **Observación**.
- Pulsa **Guardar** para cargar automáticamente los ítems de la orden en la pestaña **Artículos**.
- Confirma la cantidad recibida en la columna **Cant(x/Pres)**, asigna la ubicación (**Ubic.**) si aplica y usa **Generar etiquetas** solo si el producto requiere control por lote o serie.
- Haz clic en **Enviar al Kardex** y acepta el aviso para generar el movimiento de ingreso.
- Abre las opciones de impresión y selecciona un formato, como **Imprimir Guía Interna Cantidades**, para imprimir o exportar a PDF la constancia.
- En la consulta de artículos, filtra por **Código** y revisa **Kardex** y **Stock** para validar el ingreso, el **Stock Físico**, **Stock Comprometido**, **Stock Disponible** y **Por Recibir**.

**Consejo:** Los formatos de impresión de la guía son administrables, así que el administrador debe configurar qué plantillas con o sin costos puede usar el personal de almacén.',
  update_at = now()
WHERE id_company = 0 AND id_class = 205 AND id_video = 'It-p83pCZz0';

-- CM3yz_pFXF8 · Guía de Remisión por Compra
UPDATE public.tbl_class SET description = 'Aprende a emitir una guía de remisión por motivo compra en ERP TSI para registrar el recojo de mercadería desde la dirección del proveedor hasta tu empresa.',
  markdown_content = 'En esta clase aprenderás a emitir una guía de remisión por motivo compra en **ERP TSI** para recoger mercadería en el proveedor. Registrarás la empresa, el transportista, el punto de partida y los artículos hasta emitir el comprobante.

- Ingresa a **Logística** > **Guía de remisión de ingreso** y pulsa **+ Nuevo Doc** para abrir **Guías de remisión ingreso**.
- Con el **Motivo** en **COMPRA**, elige la empresa en **Interlocutor comercial** mediante **Búsqueda de proveedores** y verifica la **Moneda** (**SOLES**).
- Pulsa **Transportista** en **1er transportista** para abrir **Datos de transportista y Vehículo**; si es un servicio externo, registra **Transportista**, **R.U.C.** y pulsa **Continuar**.
- En **Punto de partida**, elige la dirección del proveedor en **Búsqueda de direcciones de envío**; si falta, agrégala en **Proveedor** > **Mantenimiento de proveedores**.
- Selecciona **Clic para ingresar artículo...** para abrir **Nuevo item**, indica **Artículo**, **Cantidad**, **Glosa** opcional y **Precio**, y confirma con **+ Adicionar** o **Actualizar**.
- Presiona **Guardar** y **Sí** para generar el PDF con **DATOS DEL TRASLADO**, **DATOS DEL DESTINATARIO**, **Punto partida**, **Punto llegada**, transportista e ítems.

**Consejo:** Carga las direcciones de envío en **Mantenimiento de proveedores** antes de crear la guía para ubicarlas rápido en **Punto de partida**.',
  update_at = now()
WHERE id_company = 0 AND id_class = 206 AND id_video = 'CM3yz_pFXF8';

-- eJlqzRFlCOs · Guía Interna
UPDATE public.tbl_class SET description = 'Aprende a generar una guía interna desde una orden de compra en ERP TSI, enviarla al kardex, verificar el ingreso de mercadería y revisar la trazabilidad completa del documento.',
  markdown_content = 'En el módulo de **Logística** de **ERP TSI**, puedes generar una guía interna desde una orden de compra para registrar el ingreso de mercadería al inventario.

- En el menú principal, entra a **Logística** y elige **Guía interna**, separada por serie y motivo de **Guía interna por servicios** y **Guía de remisión de ingreso**.
- En **Consulta de guía interna**, pulsa **Nuevo Doc.** y elige **Ingreso con orden de compra** para abrir **Guías Internas con O.C.**
- Haz clic en **Doc. Padre**, selecciona la **Orden de Compra** con **Continuar** y completa **Factura** y **Guía de remisión**.
- Presiona **Calcular**, haz clic en **Guardar** y elige **No** si prefieres revisarla antes de enviarla al kardex.
- En el menú contextual del documento, además de **Actualización manual de costos**, usa **Imprimir A4** y **Enviar al kardex** para pasarla a **En Kardex**.
- Desde los accesos rápidos superiores, abre **Kardex por artículo**, filtra por **Tipo de Inventario** (**MERCADERIA**), **Artículo**, **Almacén**, **Periodo** y **Mes**, y revisa **Stock Inicial**, **Ingresos**, **Salidas** y **Stock Final**.
- En el menú contextual, abre **Trazabilidad** para seguir el flujo desde **Requerimiento de compra** y **Orden de compra**, y selecciona una fila para ver fecha, hora y **Usuario** en **Registro de transacciones**.

**Consejo:** Imprime primero con **Imprimir A4** y valida cantidades e importes antes de pulsar **Enviar al kardex**.',
  update_at = now()
WHERE id_company = 0 AND id_class = 208 AND id_video = 'eJlqzRFlCOs';

-- 4VzwhSCdWxI · Toma de Inventario de Apertura
UPDATE public.tbl_class SET description = 'Aprende a ejecutar la toma de inventario de apertura en TSI Oracle para trasladar saldos y costos del cierre anterior, recalcular el costo promedio y validar el kárdex valorizado.',
  markdown_content = 'En este video realizarás la toma de inventario de apertura en **TSI Oracle** para trasladar stock y costos desde el periodo anterior hacia el nuevo ejercicio.

- En **Logística** > **Soporte** > **Procesos** (**Cálculo de costo promedio**), selecciona el **Periodo** y **Mes** anterior (**2023** y **Diciembre**) y el **Tipo de inventario**, y pulsa **Ejecutar**.
- En **Archivos** > **Tipo de cambio** (**Consulta tipo de cambio**), verifica que exista el registro del primero de enero o agrégalo con **+ Nuevo**.
- En **Logística** > **Toma de inventario**, crea un documento con **+ Nuevo Doc.** para abrir **Nueva Guía de inventario de apertura**, indicando **Tipo inventario** y **Almacén defecto**.
- Haz clic en **Importar artículos**, confirma con **Sí** para ver el **Costo unitario** y **Costo total S/**, y pulsa **Enviar kárdex**.
- En **Consulta toma de inventario** puedes buscar documentos y revisar su **Situación** (**Emitida** o **En Kardex**).
- Vuelve a **Logística** > **Soporte** > **Procesos**, elige el nuevo **Periodo**, el **Mes** **Apertura** y el **Tipo de inventario**, y pulsa **Ejecutar**.
- En **Reportes** > **Inventarios** > **[003] Kardex valorizado**, usa **Imprimir** para el cierre anterior y **Apertura**, y valida **TOTAL STOCK** y **TOTAL COSTO**.

**Consejo:** Realiza la toma y el envío al kárdex por cada tipo de inventario y almacén de la empresa, y ejecuta el cálculo de costo promedio de apertura para cada tipo de inventario.',
  update_at = now()
WHERE id_company = 0 AND id_class = 209 AND id_video = '4VzwhSCdWxI';

-- xRQ5J6O1mq8 · Listas Kanban
UPDATE public.tbl_class SET description = 'Aprende a crear listas Kanban en ERP TSI Suite, definir el stock óptimo y mínimo de cada artículo de forma manual y realizar cargas masivas mediante plantillas de Excel.',
  markdown_content = 'En **ERP TSI Suite**, las listas Kanban permiten controlar el stock de un almacén para recibir avisos al llegar al stock mínimo y saber cuánto comprar. Aprenderás a crear una lista y cargar artículos uno por uno o de forma masiva con Excel.

- Ingresa por **Archivos** > **Artículos** > **Kanban** para ver las listas con su código, descripción, tipo de inventario, almacén y estado.
- Presiona **+ Nuevo**, escribe **Código** y **Descripción**, deja encendido **Activo**, elige **Tipo de inventario** y **Almacén**, y haz clic en **Continuar**.
- Desde el menú de cada lista puedes abrir **Detalle**, **Imprimir detalle**, **Imprimir pedido**, **Modificar** o **Eliminar**.
- En **Detalle**, pulsa **+ Adicionar** y busca el artículo con la lupa en **Nuevo ítem**, o ingresa su código en la fila de la tabla y presiona Enter.
- Registra primero el **Stock óptimo** y luego el **Stock mínimo** (ambos mayores que cero y el óptimo mayor que el mínimo); al salir de la celda se guardan y se habilita **Activo**.
- Para carga masiva, abre **Actualiza detalle** y usa **Exportar detalle en blanco** o **Exportar detalle**; en Excel llena solo **CODART**, **SITUACION** (**S** o **N**), **STOCK_OPTIMO** y **STOCK_MINIMO**, guarda y sube el archivo en **Actualiza detalle** > **Importar**.

**Consejo:** Marca **Activo** en cada artículo para generar alertas y no modifiques el nombre de la hoja ni el orden de las columnas en la plantilla de Excel.',
  update_at = now()
WHERE id_company = 0 AND id_class = 210 AND id_video = 'xRQ5J6O1mq8';

-- mI_Hy1hmC84 · Alertas de Stock
UPDATE public.tbl_class SET description = 'Aprende a habilitar el permiso de control de stock en el Dashboard del ERP TSI Suite y a convertir las alertas de listas Kanban en requerimientos de compra.',
  markdown_content = 'Aprende a habilitar las alertas de **Control de Stock** en el **Dashboard** de **ERP TSI Suite** y a convertirlas en un requerimiento de compra desde las listas Kanban.

- Entra a **Configuración** en el menú del ERP para abrir **Configuración TSI**, ve a **Administración** > **Usuarios** y elige **Modificar** en el usuario.
- En **Módulos**, verifica si tiene el dashboard; si falta, pulsa **+ Nuevo**, elige **33 - Dashboard**, déjalo **Activo** y presiona **Guardar**.
- En **Permisos**, selecciona **33 - Dashboard**, pulsa **+ Nuevo**, marca el código **202 Control de Stock** y presiona **Agregar**.
- En el **Dashboard**, despliega **Control de Stock** y haz clic en una lista Kanban para ver **Stock**, **Stock óptimo**, **Stock mínimo** y **Cantidad pedir**.
- Ve a **Logística** > **Req. de compra**, presiona **Nuevo Doc.** y pulsa **Kanban** para ver las listas con artículos por reponer.
- Pulsa **+** en la lista a atender, marca los artículos (usa **Solo pendientes** para ocultar los ya incluidos en requerimientos visados) y presiona **Continuar**.
- En **Datos generales**, cambia el **Proveedor** si es necesario, indica si **Incluye IGV**, ingresa el **Precio** en el detalle, pulsa **Calcular** y haz clic en **Guardar**.

**Consejo:** Pide al usuario cerrar sesión e ingresar nuevamente después de darle el permiso **202 Control de Stock** para que los cambios se apliquen.',
  update_at = now()
WHERE id_company = 0 AND id_class = 211 AND id_video = 'mI_Hy1hmC84';

-- rcMLbp7Nz60 · Reportes y Otros Usos
UPDATE public.tbl_class SET description = 'Aprende a emitir reportes como el Kardex valorizado en PDF y Excel, revisar la toma de inventario y actualizar costos manualmente en ERP TSI Suite.',
  markdown_content = 'En esta clase revisas las herramientas de control del módulo **Logística** en **ERP TSI Suite**, abarcando la emisión de reportes de inventario, la toma de inventario y el soporte de costos.

- Ingresa a **Logística** > **Reportes** > **Inventarios** para emitir reportes en PDF o Excel, como **[001] Stock mensual por familia**, **[002] Stock mensual por familia con costo** y **[003] Kardex valorizado**.
- En **[003] Kardex valorizado**, filtra por **Tipo de Inventario** (**MERCADERIA**) y **Moneda** (**DÓLARES**); luego pulsa **Imprimir** para ver el detalle en PDF o **Excel** para descargar el archivo.
- Abre **Logística** > **Toma de inventario** para acceder a las opciones **Inventario de apertura** e **Inventario mensual**, donde gestionas guías de toma de inventario.
- En **Logística** > **Soporte** > **Procesos**, encuentra utilitarios como **Cálculo de costo promedio**, **Ajusta costos Kardex**, **Cambia fecha en guía y kardex** y **Cálculo de costo reposición**.
- Usa **Logística** > **Soporte** > **Actualización manual de costos** (o la opción directa en **Guía Interna**) para buscar una guía por rango de fechas, modificar el campo **Cost. Unit.**, presionar **Calcular** y confirmar con **Guardar**.

**Consejo:** Antes de ejecutar procesos en **Soporte**, comprende la lógica de cada operación para evitar errores en los costos y el inventario.

Con esta clase culminas el curso de Compras y Almacén; rinde el examen del curso para comprobar lo aprendido.',
  update_at = now()
WHERE id_company = 0 AND id_class = 212 AND id_video = 'rcMLbp7Nz60';

-- yle99BupZV0 · Mantenimiento de Artículos - Parte 1
UPDATE public.tbl_class SET description = 'Aprende a registrar artículos en ERP TSI Suite de forma individual y mediante carga masiva con plantilla Excel, incluyendo la configuración de tipos de inventario, control de stock y validación del maestro.',
  markdown_content = 'En esta clase aprenderás a registrar artículos en **ERP TSI Suite** de forma individual y masiva, revisando sus campos obligatorios y la importación mediante Excel.

- Abre **Mantenimiento de artículos** desde los accesos rápidos superiores o en **Archivos** › **Artículos** › **Artículos**, y pulsa **Nuevo**.
- Elige el **Tipo de inventario** (como **Mercadería**, **Servicios** o **Producto terminado**); puedes activar o desactivar opciones en **Configuración** › **Config. de artículos** › **Tipos de inventario**.
- Completa los campos obligatorios: código y descripción en **Artículo**, **Unidad de medida**, **Fecha de matrícula**, **Control de stock** (usa **1 - Controla stock Unidades** para no vender sin existencias) y **Factor conversión** (peso en kg para la guía de remisión). Los demás campos son referenciales.
- Guarda y busca el artículo creado en **Mantenimiento de artículos**; al abrirlo aparecen pestañas adicionales como **Clases**, **Imágenes**, **Lista de precios** y **Detracción**.
- Para la carga masiva, ve a **Herramientas** › **Exportar/Importar** › **Artículos** y pulsa **Exportar** en **Exportar formato en blanco**.
- Completa el Excel apoyándote en las notas de cabecera y la pestaña **Tablas**, súbelo en **Importar artículos** con **Importar** (el sistema muestra un informe de validación) y verifica los artículos en **Mantenimiento de artículos**.

**Consejo:** Desactiva en **Tipos de inventario** las opciones que no utilices y revisa las notas y la pestaña **Tablas** del Excel antes de importar.',
  update_at = now()
WHERE id_company = 0 AND id_class = 302 AND id_video = 'yle99BupZV0';

-- bM53uN9Vnf0 · Mantenimiento de Artículos - Parte 2
UPDATE public.tbl_class SET description = 'Configura las pestañas Glosa, Detracción, Imágenes y Clases de un artículo en ERP TSI, gestiona sus códigos contables y actualízalos masivamente mediante Excel.',
  markdown_content = 'Completa la configuración de un producto en **ERP TSI** desde **Mantenimiento de artículos** y el mantenimiento de clases para gestionar glosas, detracciones, imágenes y cuentas contables.

- En **Modificar Articulo**, abre **Glosa**, ingresa hasta 4,000 caracteres y marca **Predeterminado** para cargar el detalle al agregar un **Nuevo ítem** en **Cotizaciones**.
- Configura **Detracción** seleccionando **Tasa de detracción**, **Tipo de operación** y **Tipo de bien o servicio** antes de vender el producto.
- Adjunta una foto en **Imágenes** con **Seleccionar archivo**, en formato **JPG**, peso máximo de **1MB** y medidas de **500px**.
- Revisa **Clases** del artículo y entra a **Principal** > **Archivos** > **Artículos** > **Clase** (**Mantenimiento de clases**) para ajustar si son obligatorias o crear nuevas desde el código 1000.
- En **Códigos** define el valor predeterminado y crea códigos en las clases **69** y **70** con **Buscar cuenta**; luego asígnalos al artículo en **Búsqueda de códigos**.
- Para cambios masivos, ve a **Herramientas** > **Exportar/Importar** > **Clase artículo código**, exporta el Excel por **Tipo de inventario** y **Clase**, reemplaza **ND** en **Import TSI** e impórtalo.

**Consejo:** Usa la exportación e importación masiva en Excel para asignar las cuentas contables de las clases 69 y 70 sin editar cada artículo uno por uno.',
  update_at = now()
WHERE id_company = 0 AND id_class = 303 AND id_video = 'bM53uN9Vnf0';

-- pEC6LSL0oA4 · Código SUNAT (UNSPSC) en Artículos
UPDATE public.tbl_class SET description = 'Aprende qué es el catálogo UNSPSC usado por SUNAT, cómo buscar el código exacto de ocho dígitos en ERP TSI y cómo asignarlo individualmente a un artículo desde su ficha.',
  markdown_content = 'El estándar internacional UNSPSC permite a SUNAT identificar bienes y servicios en los comprobantes electrónicos mediante cuatro niveles: **Segmento** (2 dígitos), **Familia** (4 dígitos), **Clase** (6 dígitos) y **Producto** (8 dígitos). En **ERP TSI**, estos códigos ya están cargados para asignarlos directamente a cada artículo.

- Ingresa a **Archivos** › **Artículos** › **Mantenimiento** para abrir **Mantenimiento de artículos**.
- Elige el **Tipo de inventario** (por ejemplo, **2** - **MERCADERÍA**) y presiona la lupa para buscar.
- Ubica el artículo, abre el menú de acciones de su fila y selecciona **Modificar**.
- Ve a la pestaña **Clases globales** y haz clic en **+ Asignar clasificación**.
- En **Nueva clasificación UNSPSC**, elige en orden **Segmento**, **Familia**, **Clase** y **Producto**; cada nivel actualiza automáticamente las opciones vigentes de los niveles siguientes.
- Haz clic en **Guardar** en la ventana de clasificación y luego presiona **Guardar** (o **Guardar y cerrar**) en la ficha del artículo.
- Revisa la tabla de **Clases globales** con los cuatro niveles asignados; el botón cambiará a **+ Reemplazar asignación** para futuras modificaciones.

**Consejo:** Utiliza la ventana **Nueva clasificación UNSPSC** para encontrar el código exacto de ocho dígitos antes de una carga masiva, ya que la plantilla de Excel no incluye la lista de casi 50,000 productos; si solo estás consultando, anota los códigos y presiona **Cancelar**.',
  update_at = now()
WHERE id_company = 0 AND id_class = 304 AND id_video = 'pEC6LSL0oA4';

-- 0Svo_XQRZF4 · Código SUNAT - Carga Masiva
UPDATE public.tbl_class SET description = 'Aprende a asignar códigos SUNAT (UNSPSC) de forma masiva en ERP TSI Suite usando plantillas Excel en Herramientas TSI, aplicando las reglas de jerarquía y validando el reporte de importación.',
  markdown_content = 'En **ERP TSI Suite** puedes asignar códigos SUNAT (UNSPSC) de forma masiva importando una plantilla Excel desde **Herramientas TSI**.

- En el menú lateral del **ERP TSI**, abre **Herramientas** y entra a **Exportar/Importar** › **Maestros** › **Clase artículo global (UNSPSC)**.
- En **Exportar data de clase artículo global para actualización**, elige el **Tipo de inventario (*)**, marca **Solo pendientes de clasificar** y pulsa **Excel**.
- Llena **SEGMENTO**, **FAMILIA**, **CLASE** y **PRODUCTO** en la hoja **Import.TSI**, apoyándote en **Diccionario** y las listas de segmentos, familias y clases UNSPSC.
- Cumple las reglas: **SEGMENTO** es obligatorio si informas otro nivel, cada nivel inicia con el código superior sin saltos y puedes omitir **PRODUCTO**; las filas vacías no cambian el sistema.
- Guarda el archivo y, en **Importar clase artículo global**, usa **Seleccionar archivo**, haz clic en **Importar** y confirma.
- En el PDF **REPORTE DE IMPORTACIÓN - ARTICULOS CLASE GLOBAL**, verifica los **Totales de control**; si hay errores, revisa **Observaciones de la importación**, corrige el Excel y reimporta, o envía el PDF y Excel a soporte.
- Comprueba los códigos cargados entrando a **Archivos** › **Artículos** › **Mantenimiento** en la pestaña **Clases globales**.

**Consejo:** Esta herramienta solo inserta o actualiza datos (para eliminar hazlo manualmente) y puedes consultar códigos de producto en **Clases globales** de la ficha del artículo.',
  update_at = now()
WHERE id_company = 0 AND id_class = 305 AND id_video = '0Svo_XQRZF4';

-- 4S1QKbffKHs · Mantenimiento de Proveedores
UPDATE public.tbl_class SET description = 'Aprende a registrar proveedores en ERP TSI importando sus datos desde SUNAT, validar la dirección, definir retenciones y gestionar clases, contactos, sucursales, documentos adjuntos y cuentas bancarias.',
  markdown_content = 'En este tutorial aprenderás a registrar proveedores en **ERP TSI** importando datos desde SUNAT y completando su ficha en la ventana **Proveedor**.

- Abre **Proveedor** desde el acceso directo de proveedores en la barra superior.
- Pulsa **Importación Sunat**, ingresa el **RUC** y el **Código** captcha, y haz clic en **Importar** para cargar **Tipo de persona**, **Tipo identidad**, **Doc. identidad**, **Apellidos y Nombres** y **Dirección 1**.
- Verifica **Dirección 1**: si muestra una línea roja debajo porque excede el límite de caracteres, borra los datos sobrantes hasta que la línea cambie a verde.
- Completa **Dirección 2**, **Teléfono**, **Fax**, **Condición de pago**, **Título de lista** (**PROVEEDORES**), **Retenciones** (agente de retención, buen contribuyente o detracción) y **Observación**, y pulsa **Guardar**.
- Revisa las clasificaciones del proveedor en **Clases**: **SITUACIÓN DEL PROVEEDOR**, **Proveedor Relacionado**, **PAIS** y **EXONERADO DE IMPUESTO (IGV)**.
- Añade los contactos comerciales, de logística o de créditos y cobranzas en **Contactos**, y las sucursales en **Direcciones de envío**.
- Adjunta documentos como listas de precios o ficha RUC en **Documentos adjuntos**, y registra cuentas bancarias y de detracción en **Bancos**.

**Consejo:** Al importar desde SUNAT, asegúrate de que la línea bajo **Dirección 1** pase de rojo a verde para respetar el límite de caracteres antes de guardar.',
  update_at = now()
WHERE id_company = 0 AND id_class = 307 AND id_video = '4S1QKbffKHs';

-- xqxV4KtP4r8 · Crear clases de artículos y asignarlas a un proveedor
UPDATE public.tbl_class SET description = 'Aprende a crear clases de artículos para proveedores en ERP TSI, registrar sus códigos por talla o color y vincular el control de stock en la ficha del artículo.',
  markdown_content = 'En este tutorial aprenderás a crear clases de artículos para proveedores en **ERP TSI**, asignarles códigos personalizados y configurar los artículos para que utilicen estas clasificaciones en su control de inventario.

- Ingresa a **Configuración TSI** y accede al menú **Archivo** > **Clase Ayuda** > **Maestro de clases - Archivo** > **Artículos del Cliente** para abrir la ventana **Maestro de Clases Clientes Artículos**.
- Selecciona el **Tipo Cliente** correspondiente a **PROVEEDOR**, registra la **Clase** **1** y **2** con su **Descripción** (por ejemplo, **TALLA** y **COLOR**) y verifica que quede marcada la casilla **Activo**.
- Abre el ERP (**IAF / Integrado**), entra a la ventana **Proveedor**, busca al proveedor y dirígete a la pestaña **Clases de artículos**.
- Selecciona cada clase creada y registra su **Código**, **Descripción** y opcionalmente la **Abreviatura** (o utiliza el botón de tres puntos para ver **Todos los códigos distintos** ya existentes).
- Abre la ventana **Artículos**, ubica el producto en la pestaña **General**, selecciona en **Control stock** la opción **5** (**Controla stock Etiqueta (codigos adicionales)(Generador)**) y asigna en **Proveedor** al proveedor configurado.

**Consejo:** Ten en cuenta que en el ERP solo puedes crear hasta dos códigos adicionales por artículo (clase 1 y clase 2), y que los artículos que los usen deben tener asignado tanto el control de stock 5 como el proveedor correspondiente.',
  update_at = now()
WHERE id_company = 0 AND id_class = 308 AND id_video = 'xqxV4KtP4r8';

-- SunPmbUAh1M · Cuentas Contables en Artículos - Parte 1
UPDATE public.tbl_class SET description = 'Aprende a registrar códigos contables y asignar manualmente las clases 18 y 19 en los artículos de ERP TSI para evitar cuentas ND y contabilizar el asiento de costo de ventas.',
  markdown_content = 'En este tutorial de **ERP TSI** aprenderás a configurar manualmente las clases 18 y 19 en los artículos para generar el asiento de costo de ventas: la clase 18 define la cuenta de inventario (haber) y la clase 19 la de costo de venta (debe).

- Si **Contabilidad** > **Soporte** > **[2] Genera asiento de costo de venta** muestra una advertencia de asiento no contabilizado, revisa en **Mantener asiento** la línea con cuenta **ND** (no definido).
- En **Herramientas TSI** > **TSI Reportes**, busca el reporte **1211** (**ARTICULOS SIN CLASE ASIGNADA PARA GENERAR EL ASIENTO DE COSTO DE VENTA (18 Y 19)**), elige **Periodo**, **Mes** y **Tipo de archivo** Excel, y pulsa **Exportar**.
- En **Archivos** > **Artículos** > **Clases** (tipo **1 - MERCADERÍA**), abre el menú de la fila **19** (**CUENTA CONTABLE DE COSTO DE VENTA**), entra a **Códigos**, pulsa **+ Nuevo**, llena **Código**, **Descripción** y **Abreviatura**, y pulsa **Guardar**.
- En **Archivos** > **Artículos** > **Mantenimiento**, selecciona **Modificar** en el artículo, abre la pestaña **Clases**, pulsa **+ Nuevo**, elige la **Clase** **19** y el **Código**, y confirma con **Continuar** y **Guardar y cerrar** (repite si falta la clase 18).
- Ejecuta **[2] Genera asiento de costo de venta** para el periodo y confirma en **Contabilidad** > **Mantener asientos** > **Consulta** que pase a situación **CONTABILIZADA**.

**Consejo:** Revisa antes el reporte **1211** para saber qué artículos tienen pendiente la clase 18 o 19; si son muchos, en el siguiente video se usa la carga masiva con Excel desde **Herramientas TSI**.',
  update_at = now()
WHERE id_company = 0 AND id_class = 310 AND id_video = 'SunPmbUAh1M';

-- rHCeIEIYmFs · Cuentas Contables en Artículos - Parte 2
UPDATE public.tbl_class SET description = 'Aprende a crear códigos contables y asignar masivamente la clase 19 en ERP TSI mediante plantillas de Excel para generar y contabilizar el asiento de costo de ventas.',
  markdown_content = 'En esta sesión verás cómo crear códigos contables y asignarlos en bloque a cientos de artículos en **ERP TSI** con plantillas de Excel, para generar correctamente el asiento de costo de ventas.

- Identifica los artículos pendientes al ejecutar **[2] Genera asiento de costo de venta** en **Contabilidad** > **Soporte** y revisar el reporte **1211** con la columna **CUENTA_CLASE19** en **ND**.
- En **Herramientas TSI** > **Exportar/Importar** > **Maestros** > **Clase artículo**, exporta por **Tipo de Inventario** y **Clase**, agrega el código en **Import_TSI** (**TIPINV**, **CLASE**, **CODIGO**, **DESCRIPCION**, **SITUACION** y **ES DEFECTO**) y súbelo en **Importar clase artículo**.
- En **Clase artículo código**, filtra por **Tipo de Inventario** y **Clase**, marca **Solo códigos sin definir** y descarga la plantilla en **Excel**.
- Toma el código de **Lista de Codigos por Clase**, pégalo en todas las filas pendientes de **Import_TSI** y súbelo en **Importar clase artículo código** verificando el **REPORTE DE IMPORTACIÓN - ARTICULOS CLASE**.
- Vuelve a **[2] Genera asiento de costo de venta**, selecciona **Periodo** y **Mes**, pulsa **Ejecutar** y confirma el estado **CONTABILIZADA** en **Contabilidad** > **Mantener asientos** > **Consulta** filtrando el libro **79 - ASIENTO DE COSTO DE VENTAS**.

**Consejo:** Aplica el pegado masivo solo si una misma cuenta corresponde a todo el bloque de artículos, ya que cada empresa define sus cuentas según su plan contable.

Con esta clase culminas el curso; te invitamos a rendir el examen del curso para validar lo aprendido.',
  update_at = now()
WHERE id_company = 0 AND id_class = 311 AND id_video = 'rHCeIEIYmFs';

-- tTN9PQse1kc · Introducción al proceso comercial
UPDATE public.tbl_class SET description = 'Conoce la estructura del menú Comercial en el ERP de TSI Oracle, el flujo habitual de documentos de venta y las opciones de consultas, reportes y soporte disponibles.',
  markdown_content = 'En este primer video conocerás la organización del menú **Comercial** en el módulo **ERP** de **TSI Oracle**, el flujo de documentos de venta y sus opciones de consulta y reporte.

- Ingresa al módulo **ERP** desde la pantalla inicial de **TSI Oracle** para abrir el **Dashboard** y el panel izquierdo.
- Despliega **Comercial** y revisa el flujo habitual de venta: **Cotizaciones**, **Órdenes de pedido**, **Guías de remisión** y **Comprobantes de venta**.
- Trabaja en modo cascada o de forma independiente según tu modelo de negocio, por ejemplo emitiendo primero el comprobante de venta y luego la guía de remisión.
- Recorre **Cotizaciones**, **Órdenes de pedido** y **Guías de remisión** para ver su diseño estandarizado, con pestañas como **Datos generales**, campos comunes (**Motivo**, **Serie**, **Fecha Doc.**, **Interl. comercial**, **Moneda**) y controles como **Buscar** y **Nuevo Doc.**
- Explora las demás opciones del menú: **Órdenes de devolución**, **Facturas/Guías**, **Consultas**, **Reportes** (**Registro de ventas**, **Costo de ventas**, **Margen de utilidad**, **Extracto de Ventas**) y **Soporte** (**Comprobante extemporáneo**, **Eliminar comprobantes extemporáneo**, **Guía remisión extemporáneo**).

**Consejo:** Familiarízate primero con la estructura de una pantalla comercial, ya que todas mantienen un formato estandarizado que facilita aprender las demás.',
  update_at = now()
WHERE id_company = 0 AND id_class = 401 AND id_video = 'tTN9PQse1kc';

-- 7XH3akdi2jI · Cotización
UPDATE public.tbl_class SET description = 'Aprende a crear, calcular y guardar una cotización en TSI Oracle reutilizando registros previos o añadiendo ítems, y a gestionar su visado, envío por correo y aprobación del cliente.',
  markdown_content = 'En **TSI Oracle**, desde **Comercial** en **Cotizaciones**, puedes registrar cotizaciones nuevas o reutilizar previas y gestionar su aprobación.

- En **Consulta de cotizaciones**, haz clic en **Nuevo Doc.** para abrir **Datos generales**.
- Pulsa **Reutilizar**, ingresa **Serie** y **Número**, y presiona **Buscar Cotización** para cargar una cotización anterior.
- Ajusta en la cabecera **F. Emisión**, **T.C.**, **Inc.I.G.V.** (**Si** o **No**), cliente, **Moneda**, **Vendedor**, **Condición pago**, **Referencia** y **Observación**.
- Agrega ítems por código directo según su tipo de inventario, con **+ Adicionar** (**Nuevo ítem**) o con **Búsqueda de artículos masivos** para añadir varios a la vez con **Cantidad**, **Precio** y descuentos.
- Marca los casilleros izquierdos y pulsa **Eliminar** si deseas quitar filas de la grilla.
- Revisa el bloque **Crédito: Disponible**, haz clic en **Calcular** y luego en **Guardar**.
- Vuelve con **Atrás**, aplica los filtros de fecha, vendedor, sucursal o interlocutor comercial y presiona **Buscar**.
- Desde el menú izquierdo de la fila, elige **Visar** (cambia de **Emitida** a **Visada**), usa **Enviar por correo** y luego cambia a **Aprobada por cliente** o pulsa **Imprimir**.

**Consejo:** Si no recuerdas el código en **Nuevo ítem** o **Búsqueda de artículos masivos**, escribe **%%%** para ver la lista completa de ese tipo de inventario.',
  update_at = now()
WHERE id_company = 0 AND id_class = 403 AND id_video = '7XH3akdi2jI';

-- hBKOppZfD5M · Órdenes de Pedido
UPDATE public.tbl_class SET description = 'Aprende a registrar una orden de pedido en TSI Oracle a partir de una cotización aprobada usando Doc. Padre, ajustar datos de entrega, aprobar el documento y consultar su trazabilidad.',
  markdown_content = 'En esta clase de **TSI Oracle** aprenderás a registrar una orden de pedido en el módulo **Comercial** a partir de una cotización aprobada, completar su aprobación y consultar su trazabilidad.

- Ingresa a **Órdenes de pedido** para ver **Consulta de orden de pedido**, donde además de los filtros tienes **Excel CEN estándar** y **Excel CEN extendido**.
- Pulsa **Nuevo Doc.** para abrir **Órdenes de pedido** y haz clic en **Doc. Padre**.
- En **Cotizaciones Aprobadas**, filtra por **Sucursal**, **Moneda**, **Periodo** y **Mes**, presiona **Buscar**, marca la cotización y pulsa **Continuar**.
- En **Datos generales**, ajusta **Entrega pactada**, **Hora pactada**, **2do transportista**, **Observación** o **Comentario**, y luego usa **Calcular** y **Guardar**.
- Desde **Consulta de orden de pedido**, cambia la situación del documento (visado y **Aprobación de documento**) y usa **Imprimir** si lo requieres.
- Abre **Trazabilidad** para revisar **Trazabilidad de documentos**, ver la cotización de origen y consultar la pestaña **Registro de transacciones**.

**Consejo:** Verifica que la cotización previa esté aprobada antes de usar **Doc. Padre**, ya que en situación **Emitida** o **Visada** no aparecerá en **Cotizaciones Aprobadas**.',
  update_at = now()
WHERE id_company = 0 AND id_class = 404 AND id_video = 'hBKOppZfD5M';

-- aJvrLSGpf14 · Guía de Remisión
UPDATE public.tbl_class SET description = 'Aprende a emitir una guía de remisión en TSI Oracle heredando los datos de una orden de pedido aprobada, generar su formato electrónico y enviarla a SUNAT.',
  markdown_content = 'En esta clase aprenderás a generar una **Guía de Remisión** dentro del módulo **Comercial** de **TSI Oracle**, continuando el flujo en cascada a partir de una orden de pedido aprobada.

- En **Consulta de guías de remisión**, haz clic en **Nuevo Doc.** para abrir el formulario de registro en la pestaña **Datos generales**.
- Selecciona el botón **Doc. Padre** para abrir la ventana emergente **Ordenes de pedidos pendientes**, donde el sistema filtra las órdenes de pedido aprobadas.
- Haz clic en **Buscar**, marca la orden de pedido correspondiente y presiona **Continuar** para heredar automáticamente los datos del cliente, el transporte y los artículos.
- Revisa la información cargada, pulsa **Calcular**, luego **Guardar** y confirma la generación del documento seleccionando **SI**.
- Ante la pregunta **¿Desea enviar la guía de remisión a SUNAT?**, elige **SI** para transmitirla de inmediato o **NO** si trabajas en un ambiente de prueba; luego el sistema mostrará automáticamente la **GUÍA DE REMISIÓN ELECTRÓNICA REMITENTE** en formato imprimible.
- Para verificar el documento en **Consulta de guías de remisión**, realiza una búsqueda y revisa la columna **Estado F.E**: si aparece en rojo como **No enviado**, abre el menú de acciones al lado izquierdo de la fila y selecciona **Enviar a SUNAT**.

**Consejo:** Si guardaste la guía sin enviarla en ese momento, recuerda ubicarla en la consulta y usar la opción **Enviar a SUNAT** desde el menú lateral del registro para actualizar su estado.',
  update_at = now()
WHERE id_company = 0 AND id_class = 406 AND id_video = 'aJvrLSGpf14';

-- aazqLEO3ync · Comprobante de Venta
UPDATE public.tbl_class SET description = 'Aprende a emitir un comprobante de venta en TSI Oracle heredando datos desde una guía de remisión, configurar sus pestañas, guardarlo para envío a SUNAT y adjuntar archivos de respaldo.',
  markdown_content = 'En **TSI Oracle**, puedes emitir un **Comprobante de venta** directamente o heredando los datos de un documento previo para agilizar el registro.

- Ingresa a **Comprobantes de venta** y haz clic en **Nuevo Doc.** para abrir el formulario de registro.
- En **Datos generales**, si emites de forma directa puedes elegir el **Comprobante** (factura, boleta, nota de crédito o nota de débito) y el **Motivo** (**VENTA**, **ANTICIPO** o **SERVICIO GRATUITO**).
- Para heredar datos, pulsa **Doc. Padre**; en **Guía de remisión relacionadas**, define el **Interlocutor comercial** y la **Moneda**, haz clic en **Buscar**, marca el documento y elige **Continuar**.
- Opcionalmente, registra información adicional en la pestaña **Clases** (como **GLOSAS** o **AFECTO A PERCEPCION**) o en **Comprobantes de origen**.
- De vuelta en **Datos generales**, puedes usar **Aplicar anticipos** en la parte inferior y luego pulsar **Calcular** y **Guardar**.
- En la confirmación de envío a **SUNAT**, selecciona **SI** en operación normal (en el video se elige **NO** por ser un ambiente de prueba).
- En **Consulta de comprobante de venta**, revisa **Estado F.E.** y abre el menú del registro para usar **Documentos adjuntos**, subir un archivo con **Importar archivo** y pulsar **Continuar**.

**Consejo:** En **Guía de remisión relacionadas**, ingresa siempre el **Interlocutor comercial** y la **Moneda** antes de pulsar **Buscar** para acotar la lista de resultados.',
  update_at = now()
WHERE id_company = 0 AND id_class = 407 AND id_video = 'aazqLEO3ync';

-- OeWh_pARNAo · Venta por Anticipado
UPDATE public.tbl_class SET description = 'Aprende a registrar una venta por anticipo en el módulo Comercial de TSI Oracle, desde la verificación de artículos hasta la emisión y aplicación del comprobante en la factura final.',
  markdown_content = 'En este video aprenderás a registrar una venta por anticipo en el módulo **Comercial** de **TSI Oracle**, registrando primero el adelanto del cliente y aplicándolo luego al emitir la factura o boleta de venta final.

- En **Archivos** y **Artículo**, abre **Mantenimiento de artículos**, elige **Tipo de inventario** **99 - OTROS** y verifica los cuatro ítems: **ANTICIPO SOLES**, **ANTICIPO EN DOLARES**, **APLICACION DE ANTICIPO SOLES** y **APLICACION DE ANTICIPO DOLARES**.
- En **Comercial** y **Comprobantes de venta**, pulsa **Nuevo Doc.**, cambia **Motivo** a **ANTICIPO**, busca al cliente en **Interl. comercial**, selecciona **CONTADO** en **Condición pago**, digita el monto en **Precio**, presiona **Calcular** y luego **Guardar**.
- Al entregar la mercadería, crea otro documento con **Nuevo Doc.** manteniendo **Motivo** en **VENTA**, selecciona al cliente y añade el producto desde **Búsqueda de artículos masivos** con **Continuar**.
- Haz clic en **Aplicar anticipos**, marca el comprobante previo en **Buscar anticipos**, indica el monto en **Aplicación** y presiona **Continuar** para agregarlo a la grilla.
- Presiona **Calcular** para verificar el **Importe total**, haz clic en **Guardar** y confirma; luego usa **Buscar** e **Imprimir** en **Consulta de comprobante de venta** para ver el documento final.

**Consejo:** Si facturas en euros u otra moneda, añade también sus artículos de anticipo en **Tipo de inventario** **99 - OTROS** antes de emitir.',
  update_at = now()
WHERE id_company = 0 AND id_class = 408 AND id_video = 'OeWh_pARNAo';

-- -skZnJNyriM · Orden de Devolución
UPDATE public.tbl_class SET description = 'Aprende a registrar una orden de devolución en TSI Oracle para reingresar mercadería con guía interna, emitir la nota de crédito y verificar el kardex.',
  markdown_content = 'En este video aprenderás a registrar una orden de devolución en **TSI Oracle** para retornar mercadería al inventario y emitir la nota de crédito cuando el negocio emite primero el comprobante y luego la guía.

- Ubica el comprobante a devolver en **Comercial** > **Comprobantes de venta**.
- Abre **Comercial** > **Ordenes de devolución**, pulsa **Nuevo Doc.**, selecciona **DEVOLUCION DE BOLETA** en **Motivo**, elige el cliente en **Interl. comercial**, carga el documento con **Doc. Padre**, y pulsa **Calcular** y **Guardar**.
- En **Consulta de orden de devolución**, abre el menú de acciones para **Visar** y **Aprobar** la orden (puedes revisarla con **Imprimir**).
- Ve a **Logística** > **Guía interna**, crea un **Nuevo Doc.** de **Ingreso** con motivo **DEVOLUCION DE BOLETAS**, jala la orden desde **Doc. Padre**, pulsa **Calcular** y **Guardar**, y selecciona **Enviar al kardex**.
- En **Comercial** > **Comprobantes de venta**, crea un **Nuevo Doc.** tipo **NOTA DE CREDITO** con motivo **DEVOLUCION VENTA CON BOLETA** y serie **B001**, carga **Doc. Padre**, elige **VENTA DIRECTA** en **Clases** y pulsa **Calcular** y **Guardar**.
- Verifica el ingreso en **Consulta de kardex por articulo** desde la barra superior, filtrando por **MERCADERIA** y el código en **Artículo** con **Buscar**.

**Consejo:** Este flujo aplica cuando emites primero el comprobante y luego la guía; recuerda enviar la guía interna al kardex para que el ingreso afecte tu inventario.',
  update_at = now()
WHERE id_company = 0 AND id_class = 410 AND id_video = '-skZnJNyriM';

-- YTWQFw3_lvc · Nota de Crédito
UPDATE public.tbl_class SET description = 'Aprende a emitir una nota de crédito en ERP TSI Suite vinculando facturas o boletas registradas mediante Doc. origen, o ingresando manualmente comprobantes de origen externos al sistema.',
  markdown_content = 'En **ERP TSI Suite** puedes emitir notas de crédito para facturas o boletas ya registradas en el sistema, o bien para comprobantes que no fueron registrados previamente en él, todo desde **Comprobante de venta**.

- Abre el módulo **Comercial** y haz clic en **Comprobantes de venta**.
- En la pestaña **Datos generales**, selecciona **NOTA DE CREDITO** en **Comprobante** y elige el **Motivo**.
- Si el documento está en el sistema, pulsa **Doc. origen** para abrir **Buscar comprobante de origen**.
- Indica **Interlocutor comercial**, **Tipo de documento**, **Sucursal** y **Moneda**, haz clic en **Buscar**, selecciona el comprobante, pulsa **Continuar** y luego **Guardar** para emitir la nota de crédito.
- Si el comprobante no se registró en el sistema, abre la pestaña **Comprobantes de origen** y completa **Documento**, **Serie**, **Número**, **F. Emisión**, **IGV %** y **T. Cambio**.
- Vuelve a **Datos generales**, selecciona **NOTA DE CREDITO** en **Comprobante**, indica el **Motivo** y el **Interlocutor comercial**, agrega los artículos con **+ Adicionar** y presiona **Guardar**.

**Consejo:** Cuando registres un comprobante de origen externo, asegúrate de ingresar el **IGV %**, el **T. Cambio** y los precios de los artículos tal como figuran en la factura original.

Con esta clase concluyes el curso; ahora puedes rendir el examen para evaluar tu aprendizaje.',
  update_at = now()
WHERE id_company = 0 AND id_class = 411 AND id_video = 'YTWQFw3_lvc';

-- KWgqu7gKsd8 · Facturación desde la App TSI Suite
UPDATE public.tbl_class SET description = 'Aprende a emitir una factura electrónica (CPE) desde la app móvil TSI Suite, configurando los datos de venta, cliente e ítems, imprimiendo el ticket y realizando el envío a SUNAT.',
  markdown_content = 'En este tutorial aprenderás a emitir un comprobante de pago electrónico (CPE) desde la app móvil **TSI Suite**, desde el acceso inicial hasta la impresión del ticket y su envío a **SUNAT**.

- Instala **TSI Suite** desde Play Store o App Store, ingresa el **Número de RUC** en **Verificar cliente de la app** y luego tus credenciales (**Usuario**, **Contraseña** y **Sucursal**) en **Verificar usuario**.
- En la pantalla principal, entra a **Punto de Venta** y selecciona **Nueva Factura** (también dispone de opciones para boletas y cotizaciones).
- En **Configuración**, elige la **Moneda** (soles o dólares), marca o desmarca **Incluye IGV** y pulsa **OK**.
- En **Buscar interlocutor**, selecciona **RAZÓN SOCIAL** para ubicar al cliente en **Interlocutor comercial** y revisa en **Cabecera** la **Condición de pago** antes de pulsar **OK**.
- En **Detalle**, toca **+** para ir a **Añadir item**, elige el **Tipo de inventario** (por ejemplo, **7 - SERVICIOS**), busca el artículo, ajusta **Precio**, descuento, **Cantidad** u **Observación**, y pulsa **OK** y **CONTINUAR**.
- Verifica los datos en **Resumen** y presiona **CONFIRMAR** para generar el comprobante.
- Usa **IMPRIMIR** para ver el ticket o **ENVIAR A SUNAT** seguido de **ACEPTAR** en **Confirmar el envío a SUNAT**.

**Consejo:** Antes de confirmar la emisión, puedes corregir cualquier dato desde la pantalla **Resumen** usando el botón **EDITAR** de **Configuración**, **Cabecera** o **Detalle**.',
  update_at = now()
WHERE id_company = 0 AND id_class = 501 AND id_video = 'KWgqu7gKsd8';

-- LnaJEbAnOpc · Emisión de CPE desde Punto de Venta
UPDATE public.tbl_class SET description = 'Aprende a emitir facturas o boletas electrónicas desde el módulo Punto de venta - Caja tienda en ERP TSI, registrando clientes, artículos y calculando montos hasta generar el ticket.',
  markdown_content = 'En este tutorial aprenderás a emitir un comprobante de pago electrónico (CPE), como factura o boleta, desde el módulo **Punto de venta** en **ERP TSI**, con un ejemplo del rubro hotelero.

- Ingresa al módulo **ERP** y, en el panel izquierdo, selecciona **Punto de venta** y luego **Caja tienda**.
- Pulsa **Nuevo Doc.** para abrir el formulario en la pestaña **Datos generales**.
- En **Comprobante**, elige **FACTURA** o **BOLETA** y verifica campos como **Motivo**, **Serie** y **Moneda**.
- En **Interlocutor comercial**, busca al cliente para cargar su **RUC/DNI/CE**, **Razón social** y **Dirección**. Si es nuevo, abre el icono de usuario superior derecho, entra a **Cliente**, pulsa **+ Nuevo** e importa los datos con **Importar de SUNAT** o **Importar DNI**.
- En la grilla inferior, ingresa el código en **Artículo** o usa **+ Adicionar** para buscarlo en **Nuevo item** y llenar **Cantidad**, **Precio**, descuentos y **Glosa** (puedes quitar filas marcando el check izquierdo y pulsando **Eliminar**).
- Haz clic en **Calcular** para verificar **Valor venta**, **I.G.V.** e **Importe total**, pulsa **Guardar**, elige si enviar directamente a SUNAT y obtén el ticket de impresión en PDF.

**Consejo:** Si no recuerdas el código del artículo, usa **+ Adicionar** para buscarlo por nombre y registrar cantidad, precio, descuento y glosa antes de calcular el total.',
  update_at = now()
WHERE id_company = 0 AND id_class = 503 AND id_video = 'LnaJEbAnOpc';

-- w7tTvvY5358 · Envío Masivo de CPE
UPDATE public.tbl_class SET description = 'Aprende a enviar de forma masiva tus comprobantes electrónicos pendientes a la SUNAT desde ERP TSI filtrando por tipo de documento y rango de fechas.',
  markdown_content = 'En **ERP TSI** puedes enviar a la **SUNAT** uno o múltiples CPE pendientes de envío en pocos pasos. Esto resulta útil cuando al guardar un comprobante eliges **No** enviarlo en ese momento por políticas de negocio, por emisión masiva en el proceso comercial o ante fallas externas como la saturación del portal de la SUNAT.

- En el menú lateral izquierdo, ingresa a **Facturación electrónica** y selecciona **Envío de comprobantes**.
- Elige el tipo de documento que deseas procesar entre las opciones disponibles: **Facturas**, **Boletas**, **Notas de crédito**, **Notas de débito**, **Retenciones**, **Percepciones**, **Guías de remisión**, **Resumen diario** o **Comunicación de baja**.
- Para este ejemplo, abre **Facturas** para acceder a la pantalla **Envío de Factura**.
- Define el rango en los campos **Fecha inicio** y **Fecha fin**, y haz clic en **Buscar** para listar los documentos pendientes de envío.
- Marca la casilla **Todos** para seleccionar toda la lista, o desmarca manualmente los comprobantes que no desees enviar.
- Haz clic en el botón **Enviar**; el sistema confirmará que se enviaron los comprobantes a la **SUNAT** con la indicación de verificar en 10 segundos y el botón **Aceptar**.

**Consejo:** Ten presentes los plazos de la SUNAT (hasta 7 días para boletas y 3 días para facturas) y utiliza **Resumen diario** cuando tengas muchas boletas por enviar para agilizar el proceso.',
  update_at = now()
WHERE id_company = 0 AND id_class = 504 AND id_video = 'w7tTvvY5358';

-- ZInIvpYWvh0 · Envío a SUNAT y Portal Web
UPDATE public.tbl_class SET description = 'Aprende a enviar comprobantes electrónicos a SUNAT desde el portal TSI Facturación Electrónica, actualizar su CDR pendiente y publicarlos en el portal de clientes.',
  markdown_content = 'En este tutorial aprenderás a enviar tus comprobantes electrónicos a SUNAT desde **TSI Facturación Electrónica** y a publicarlos en el portal web para que tus clientes puedan descargarlos.

- Ingresa al enlace asignado a tu empresa e inicia sesión en **Acceso al sistema** con tu **Usuario de TSI integrado** y **Contraseña**, luego pulsa **Continuar**.
- En el menú lateral, abre **Envío de comprobantes** y elige el tipo a enviar (como **Facturas**, **Boletas**, **Notas de crédito**, **Guías de remisión** o **Resumen diario**).
- En **Envío de facturas**, indica la **Fecha inicio** y **Fecha fin** y haz clic en **Buscar** para listar los comprobantes pendientes.
- Selecciona uno o todos los comprobantes y pulsa **Enviar**; en **Resultado de envío** verás el detalle y resumen de **Aceptados**, **Con excepción**, **Rechazados**, **Observados** y **Otros errores**.
- Si un comprobante figura como observado o sin CDR devuelto por SUNAT, entra a **Actualización de CDR**, elige **Facturas** y presiona **Buscar** para consultarlo y actualizarlo.
- Para habilitar la descarga a tus clientes, abre **Portal de clientes** y **Comprobantes**; en **Actualizar comprobantes en portal web**, pulsa **Buscar comprobantes**, selecciona los pendientes y haz clic en **Enviar**.

**Consejo:** Envía tus facturas electrónicas a SUNAT dentro del plazo máximo de 7 días calendario desde el día siguiente a su emisión, ya que pasado ese límite SUNAT no las aceptará y tendrás que anularlas y emitir nuevas.',
  update_at = now()
WHERE id_company = 0 AND id_class = 505 AND id_video = 'ZInIvpYWvh0';

-- OqBnHBz7I9E · Anular una Factura
UPDATE public.tbl_class SET description = 'Aprende a anular una factura aceptada en ERP TSI mediante la comunicación de baja ante la SUNAT, actualizando y descargando el CDR hasta verificar su baja.',
  markdown_content = 'En **ERP TSI** puedes anular una factura o comprobante de pago electrónico (CPE) aceptado por la SUNAT mediante la comunicación de baja.

- Entra a **Comercial** > **Comprobantes de venta**, pulsa **Buscar** y verifica que el **Estado F.E.** sea **Aceptado**.
- Abre el menú de la fila, elige **Anular**, ingresa el motivo y confirma con **Sí** para cambiarlo a **Anulada** y **Pendiente por comunicación de baja**.
- Ve a **Facturación electrónica** > **Genera comunicación de baja**, indica la **Fecha** de emisión, pulsa **Buscar** y haz clic en **Generar** (puedes activar **Generados** para verlo).
- Entra a **Facturación electrónica** > **Envío de comprobantes** > **Comunicación de baja**, pulsa **Buscar**, selecciona el registro y envíalo a la SUNAT desde su menú.
- En **Facturación electrónica** > **Actualización de CDR** > **Comunicación de baja**, ubica el registro por **Id**, **F.Emisión** y **F.Generada**, y actualiza su CDR desde el menú.
- Ingresa a **Comercial** > **Consultas** > **Comunicación de baja**, filtra por **Fecha generación**, pulsa **Buscar** y elige **Descargar CDR** para confirmar la aceptación en el XML.
- Verifica en la consulta individual de la SUNAT ingresando los datos del comprobante hasta confirmar el estado **ANULADO**.

**Consejo:** Usa la fecha de emisión al generar la comunicación de baja y realiza el trámite dentro de los tres días de tolerancia que otorga la SUNAT.',
  update_at = now()
WHERE id_company = 0 AND id_class = 507 AND id_video = 'OqBnHBz7I9E';

-- VzUgl_m04oE · Anular una Boleta
UPDATE public.tbl_class SET description = 'Aprende a anular una boleta electrónica en ERP TSI mediante la generación y envío del resumen diario a SUNAT, la actualización y descarga del CDR, y su validación en el portal de consultas de SUNAT.',
  markdown_content = 'En este tutorial aprenderás a anular una boleta en **ERP TSI** mediante el resumen diario, desde la anulación interna hasta el envío a SUNAT y la descarga del CDR.

- Ve en el panel izquierdo a **Comercial** > **Comprobantes de venta**, selecciona la fecha de emisión en **Filtrar por fecha** y pulsa **Buscar**.
- Comprueba que la boleta muestre **Estado F.E** en **Aceptado**, abre su menú, elige **Anular**, ingresa el motivo y confirma con **Sí** para pasarla a **Pendiente de resumen por anulación**.
- Ingresa a **Facturación electrónica** > **Genera resumen diario**, coloca la **Fecha** de emisión, pulsa **Buscar** y haz clic en **Generar**.
- Ve a **Facturación electrónica** > **Envío de comprobantes** > **Resumen diario**, pulsa **Buscar**, marca el registro, abre su menú y envíalo a SUNAT.
- Entra a **Facturación electrónica** > **Actualización de CDR** > **Resumen diario**, pulsa **Buscar** y actualiza el CDR desde el menú del registro.
- Accede a **Comercial** > **Consultas** > **Resumen diario**, busca por **Fecha de resumen** y selecciona **Descargar CDR** en el menú para verificar en el XML que fue aceptado.
- Opcionalmente, verifica la boleta en **CONSULTA INDIVIDUAL DE COMPROBANTES DE PAGO** de SUNAT pulsando **Consultar** para confirmar el estado **ANULADO**.

**Consejo:** Al buscar en **Genera resumen diario**, introduce la fecha de emisión de la boleta (SUNAT da hasta cinco días de tolerancia); si no figura anulada de inmediato en SUNAT, espera a que la página actualice.',
  update_at = now()
WHERE id_company = 0 AND id_class = 508 AND id_video = 'VzUgl_m04oE';

-- AG5gYAQHp4M · Activar Documentos Anulados
UPDATE public.tbl_class SET description = 'Aprende a reactivar en ERP TSI Suite un comprobante electrónico anulado que sigue vigente en SUNAT, revisando su detalle antes de devolverlo a Cuentas por Cobrar.',
  markdown_content = 'En **ERP TSI Suite** puedes reactivar un comprobante anulado en el sistema que sigue vigente en **SUNAT**. Al hacerlo, vuelve a **Cuentas por Cobrar** (o a **Kardex** si es guía de remisión) para coincidir con lo informado.

- En **Comercial**, despliega **Soporte** y abre **Activar documentos anulados** (o encuéntralo presionando **F2**).
- Revisa el aviso de **Atención**: la reversión envía el documento a **Cuentas por Cobrar**, pero no restablece su enlace con la **Guía de Remisión** u **Orden de Pedido** de origen.
- Elige el **Tipo de documento** (**FACTURA**, **BOLETA**, **NOTA DE CREDITO**, **NOTA DE DEBITO** o **GUIA DE REMISION**), ingresa la **Fecha de emisión** y pulsa **Buscar**.
- En el menú de la fila, abre **+ Detalle documento** para comprobar los datos del comprobante en la ventana **Detalle documento**.
- Selecciona **Activar comprobante** y pulsa **Aceptar** en **Confirmar acción** para cambiar su situación a **Cta.Cte.** (acción irreversible).
- Comprueba en **Comercial** > **Factura / Boleta** (**Consulta de Factura / Boleta**) que el documento ya figura con **Situación** **En Cta.Cte.** listo para cobranza.

**Consejo:** Verifica en **+ Detalle documento** antes de activar el comprobante que sea el correcto y que su guía u orden de pedido no haya sido facturada en otro documento.',
  update_at = now()
WHERE id_company = 0 AND id_class = 509 AND id_video = 'AG5gYAQHp4M';

-- x7fgdlYJfPk · Descarga de Comprobantes en el Portal
UPDATE public.tbl_class SET description = 'Aprende a consultar y descargar tus CPE en formato PDF, XML y CDR desde el portal web de Grupo TSI ingresando los datos del comprobante emitido.',
  markdown_content = 'En este tutorial aprenderás a buscar y descargar tus comprobantes de pago electrónicos (**CPE**) en el portal web de **Grupo TSI**, accesible desde una PC o un celular.

- En el portal de **Grupo TSI**, haz clic en **cpe** arriba a la derecha (o ve a **SERVICIOS** abajo) y elige **CPE - TSI** o **CPE - TSI Oracle**, según el pie de página de tu comprobante.
- En el formulario, selecciona el **Tipo de comprobante**: **Factura**, **Boleta**, **Nota de crédito**, **Nota de débito**, **Retención** o **Percepción**.
- Ingresa la **Serie y Número** en sus casillas y elige la **Fecha de comprobante** exacta en el calendario.
- Digita el **Monto total** con decimales tal como figura en el documento e indica el **Ruc Emisor (Proveedor)**.
- Marca la casilla **No soy un robot** en **Captcha** y haz clic en **Consultar Ahora**.
- En los resultados, revisa los datos y usa los botones **Descargar** para obtener el **PDF**, **XML** y **CDR**, o selecciona **Consultar nuevo documento**.

**Consejo:** Revisa el pie de página de tu comprobante o consulta con tu proveedor para elegir entre **CPE - TSI** y **CPE - TSI Oracle**, e incluye siempre los decimales en **Monto total**.

Con esta clase concluyes el curso; ya puedes rendir el examen para evaluar lo aprendido.',
  update_at = now()
WHERE id_company = 0 AND id_class = 510 AND id_video = 'x7fgdlYJfPk';

-- n1XAKFxFnOE · Plan de Cuentas
UPDATE public.tbl_class SET description = 'Aprende a gestionar el plan de cuentas en TSI ERP y a configurar cuentas contables de activo y pasivo mediante sus datos generales, analítica y clasificación SUNAT.',
  markdown_content = 'En **TSI ERP**, el mantenimiento del plan de cuentas te permite administrar el catálogo contable y configurar cuentas de activo y pasivo.

- Ingresa a **Contabilidad** y abre **Plan de cuentas** (**Cont001u - Plan de cuentas**) para crear, modificar, eliminar cuentas sin uso y refrescar el listado.
- Busca **por código** o **por descripción**, o genera **Plan de cuentas - Hoja vertical**, **Plan de cuentas - Hoja horizontal** y **Plan de cuentas - Excel**.
- Ubica el código 1212 y modifica la cuenta 121202 (**FACTURAS BOLETAS CPTES POR COBRAR - M.E.**) en **Cont002u - Mantenimiento de plan de cuentas**.
- En **Datos Generales**, configura **Debe/Haber** (DEBE), **Nivel** (Nivel 3), **Moneda 01** (dólares), **Moneda 02** (soles), **Analítica** (1 CUENTAS X COBRAR CLIENTES), **Documento Origen** (Clientes), **Columna de balance** (Inventario), **Imputable** e **Incluir en el balance**.
- Pulsa **Guardar** para habilitar **Clases** y asigna **Relación de Cuentas SUNAT** (1212), **Clasificación de Cuentas** (1 Activos) y **SITUACION** (1 ACTIVO).
- Revisa la cuenta de pasivo 421201 (**FACTURAS BOL CPTES POR PAGAR - M.N.**) con **Moneda 01** en soles, **Analítica** (5 CUENTAS X PAGAR PROVEEDORES), **Documento Origen** Proveedor, **Columna del registro de compras** TOTAL GENERAL y **Clasificación de Cuentas** (2 Pasivos).

**Consejo:** Verifica en la pestaña **Clases** que **SITUACION** tenga el código 1 (**ACTIVO**), para que la cuenta quede habilitada al contabilizar asientos.',
  update_at = now()
WHERE id_company = 0 AND id_class = 602 AND id_video = 'n1XAKFxFnOE';

-- kpgtIJ1RADs · Cuentas por Libros
UPDATE public.tbl_class SET description = 'Aprende a configurar las cuentas contables asociadas a cada libro en ERP TSI, incluyendo la búsqueda en el plan contable, la asignación y la eliminación de cuentas.',
  markdown_content = 'En **ERP TSI**, los libros contables permiten llevar la contabilidad ordenada y con una secuencia cronológica de las operaciones. Para poder cargar asientos en un libro, primero debes configurar las cuentas que utilizará.

- Ingresa al menú **Archivo** y haz clic en **[00011] Cuentas por Libros** para abrir la ventana **Cuentas para libros**, con el panel **Plan contable** a la izquierda y **Cuentas por libro** a la derecha.
- En la lista **Libro :**, elige el libro que deseas revisar o configurar, como **0 - Registro de compras**, **1 - Caja chica**, **2 - Gastos de viaje**, **3 - Bancos**, **4 - Caja tienda** o **5 - Costeo de importación**.
- Si el libro aparece vacío, cambia el selector **Busca :** a **por descripción** en **Plan contable**, presiona la lupa y escribe el término de búsqueda en la ventana **Buscar por nombre**.
- Haz doble clic sobre las cuentas de gasto encontradas, por ejemplo **631104 PASAJES INTERNACIONALES** y **631103 PASAJES NACIONALES**, para agregarlas al libro.
- Cambia **Busca :** a **por código** para ubicar cuentas de banco de pago, como **104101 BANCO DE CREDITO M.N.** o **104104 BANCO SCOTIABANK PERU**, y añádelas con doble clic.
- Para retirar una cuenta ya asignada, marca su casilla en la columna **Selec.** y presiona el botón eliminar.

**Consejo:** Antes de registrar operaciones en un libro, revisa que tenga configuradas tanto sus cuentas de gasto como las cuentas bancarias con las que realizarás los pagos.',
  update_at = now()
WHERE id_company = 0 AND id_class = 603 AND id_video = 'kpgtIJ1RADs';

-- IHT00Cs3RLE · Mantener Asientos
UPDATE public.tbl_class SET description = 'Aprende a gestionar libros contables en Mantener asientos del ERP TSI: carga el asiento de apertura con Excel o cierre previo, genera asientos de venta y replica planillas mensuales.',
  markdown_content = 'En el módulo **Contabilidad** del **ERP TSI**, la opción **Mantener asientos** centraliza la gestión de los libros contables de la empresa. Aquí ves cómo registrar el asiento de apertura, generar asientos de ventas y replicar asientos mensuales.

- Abre **Contabilidad** › **Mantener asientos** y filtra por **Situación**, **Libro**, **Periodo** y **Mes**.
- Elige **00 - ASIENTO DE APERTURA**, **Periodo**, **Mes** (**Apertura**) y pulsa **+ Nuevo**.
- Descarga **Formato importación de asiento** (estándar) o **Formato importación de asiento desglosado** (**IMPORTE SOLES** e **IMPORTE DOLARES** por concepto) e importa tu archivo con **Elegir archivo**, teniendo en cuenta que prima la cuenta contable.
- Ejecuta **Calcular**, **Guardar** y **Contabilizar**; en el listado puedes **Descontabilizar**, abrir **Impresión de asiento contabilizado** o usar **Exportar Excel detalle del asiento**.
- Si la empresa ya tiene cierre del año previo, pulsa **+ Nuevo** y usa el botón azul **Genera asiento de apertura** para cargar las cuentas automáticamente.
- En libros sin **+ Nuevo** como **01 - REGISTRO DE FACTURAS**, ve a **Contabilidad** › **Soporte**, abre **Genera asiento de venta**, elige **Consolidado** o **Detallado**, **Periodo**, **Mes**, **Tipo de Documento** y pulsa **Ejecutar**.
- En **14 - PLANILLA DE EMPLEADOS**, exporta un mes con **Exportar Excel detalle del asiento**, selecciona el mes siguiente, pulsa **+ Nuevo**, importa el archivo y aplica **Calcular**, **Guardar** y **Contabilizar**.

**Consejo:** Utiliza **Exportar Excel detalle del asiento** en libros repetitivos como la planilla de empleados para cargar el mes siguiente con mayor rapidez.',
  update_at = now()
WHERE id_company = 0 AND id_class = 604 AND id_video = 'IHT00Cs3RLE';

-- bAsQ0AneDbo · Registro de Compras - Parte 1
UPDATE public.tbl_class SET description = 'Aprende a registrar comprobantes de compra en TSI Oracle desde Contabilidad, configurando datos del proveedor, importes, detracción, cuenta gasto y centro de costo.',
  markdown_content = 'En este tutorial aprenderás a registrar un comprobante de compra en **TSI Oracle**, configurando proveedor, importes, detracción y cuentas de gasto.

- Ingresa a **Contabilidad**, abre **Registro de compras** y entra a **Contabilizar documentos**.
- Verifica el **Periodo**, ajusta el **Mes** si corresponde, elige el **Libro** y pulsa **+ Nuevo**.
- En **Contabilización de documentos de proveedor**, revisa el periodo superior y selecciona **Sucursal** y **Proveedor**.
- Con el ícono de proveedor abres **Mantenimiento de Proveedor** para **Nuevo Proveedor**, **Importar de SUNAT** o **Modificar Proveedor**.
- Elige el **Comprobante**, valida la **Cuenta** asignada y define **D/H** (**DEBE** o **HABER**).
- Ingresa **Serie**, **Número**, **Emisión**, **Vencimiento**, **Moneda**, **I.G.V.**, **Bien y Servicio** SUNAT y **Motivo**.
- Define el **Régimen** (**0-Normal**, **2-Detracción** o retención), digita **Importe total** y presiona tabulador para calcular **I.G.V.** y **Base imponible**.
- Si usas **2-Detracción**, pulsa **Detracción**, llena **Tasa de detracción**, **Tipo de operación** y **Tipo de bien o servicio**, revisa **Monto del depósito (S/)** y guarda.
- Digita **Concepto**, selecciona **Cuenta gasto** y **Centro costo** si aplica, y pulsa **Guardar**.
- En **Registro de compras** podrás **Contabilizar**, **Modificar** o **Anular** el documento.

**Consejo:** En comprobantes con detracción, completa **Número de comprobante** al pagarla en el Banco de la Nación.',
  update_at = now()
WHERE id_company = 0 AND id_class = 606 AND id_video = 'bAsQ0AneDbo';

-- GDwKDM7zUEw · Registro de Compras - Parte 2
UPDATE public.tbl_class SET description = 'Aprende a registrar una factura por servicio de publicidad en el módulo Contabilidad de TSI Oracle, asignando cuenta de gasto y centro de costo, hasta generar, contabilizar e imprimir su asiento contable.',
  markdown_content = 'En este tutorial del módulo **Contabilidad** de **TSI Oracle** aprenderás a registrar una factura por servicio de publicidad, contabilizarla y verificar su asiento contable.

- Ingresa a **Contabilidad**, luego a **Registro de compras** y **Contabilizar documentos**, y pulsa **+ Nuevo** para abrir **Contabilización de documentos de proveedor**.
- Selecciona al **Proveedor**, el **Comprobante** (como **01 - Factura**), e ingresa **Serie**, **Número**, **Emisión** y **Vencimiento**.
- Indica la **Moneda**, el **I.G.V.**, el tipo de **Bien y Servicio** y el **Motivo** de la operación (gravada, mixta o no gravada).
- Escribe el **Importe total** y el **Concepto**, elige la **Cuenta gasto** en **Búsqueda de Plan Cuenta** y el **Centro costo**, y pulsa **Guardar**.
- En el documento en estado **Libre**, elige **Contabilizar**, usa **Cuentas Predeterminadas**, pulsa **Calcular** para verificar los importes y confirma en **Contabilizar**.
- En **2-Contabilizado**, selecciona **Imprimir asiento contabilizado** para revisar el reporte **IMPRESIÓN DE ASIENTO CONTABILIZADO**.

**Consejo:** Revisa los totales tras pulsar **Calcular** antes de confirmar con **Contabilizar** y valida el asiento en el reporte impreso.',
  update_at = now()
WHERE id_company = 0 AND id_class = 607 AND id_video = 'GDwKDM7zUEw';

-- dnvht-JOotc · Registro de Compra Afecta a Detracción
UPDATE public.tbl_class SET description = 'Aprende a registrar y contabilizar una factura de compra afecta a detracción en ERP TSIntegrado, configurar su tasa y verificar los saldos divididos para el proveedor y el Banco de la Nación.',
  markdown_content = 'En este tutorial aprenderás a registrar y contabilizar una factura de compra afecta a detracción en **ERP TSIntegrado**, separando el saldo para el proveedor del monto destinado al Banco de la Nación.

- Ingresa a **Contabilidad**, **Registro de compras**, **Contabilizar documentos** y pulsa **Nuevo**.
- En **Contabilización de documentos de proveedores**, elige el **Proveedor** e ingresa **Comprobante**, **Número**, **F. emisión**, **F. vencimiento**, **Moneda**, **I.G.V.**, **Bien y servicio** y **Motivo**.
- Digita el **Importe Total** para calcular **I.G.V.** y **Base Imponible**, y completa **Concepto**, **Cuenta gasto** y **Centro costo**.
- Cambia **Régimen** a **Detracción** y haz clic en **Guardar** para habilitar el botón **Detracción**.
- Pulsa **Detracción** y, en **Actualizar información de detracción**, define **Tasa de detracción**, **Tipo de operación**, **Tipo de bien o servicio** y **Fecha de documento**; verifica el monto en soles y presiona **Guardar**.
- Haz clic en **Contabilizar**, genera el asiento, carga **Cuentas predeterminadas** y confirma en **Contabilizar**.
- Ve a **Cuentas por Pagar**, **Estado de cuenta**, **Estados de cuenta**, busca al **Proveedor** y pulsa **Refrescar** para ver ambos montos.

**Consejo:** El **Monto de detracción** siempre se calcula en soles según el tipo de cambio cargado, y el **Número de comprobante** se registra cuando la detracción haya sido pagada en el Banco de la Nación.',
  update_at = now()
WHERE id_company = 0 AND id_class = 608 AND id_video = 'dnvht-JOotc';

-- rpjPY69WOoA · Registro de Recibos por Honorarios
UPDATE public.tbl_class SET description = 'Aprende a registrar y contabilizar recibos por honorarios por servicios de terceros en el libro de honorarios profesionales de ERP TSI, configurando la retención del 8% de cuarta categoría y verificando el asiento contable.',
  markdown_content = 'En este tutorial aprenderás a registrar y contabilizar recibos por honorarios por servicios de terceros en **ERP TSI**, hasta la impresión del asiento.

- Ingresa a **Contabilidad**, ve a **Registro de compras** y abre **Contabilizar documentos**.
- En **Libro**, elige **HONORARIOS PROFESIONALES** y pulsa **Nuevo** para abrir **Contabilización de documentos de proveedores**.
- En **Código**, busca al emisor en **Visualiza interlocutor comercial** para completar **Razón social**, **Tipo doc.** e **Identidad**.
- En **Comprobante**, selecciona **02 Recibos por honorarios**, ingresa serie y número en **Número** y registra **Emisión** y **Vencimiento**.
- Elige la **Moneda**, marca **Retención 8 %** en **Retención** si aplica renta de cuarta categoría y selecciona el **Motivo**.
- Ingresa el monto en **Total honorarios** para calcular **Retención** y **Total a pagar**; luego llena **Concepto**, **Cuenta gasto** y **Centro costo**.
- Pulsa **Guardar** y luego **Contabilizar** para pasar a **Contabilización de comprobantes de compras**.
- Haz clic en **Generar N°** y **Cuentas predeterminadas** para validar las cuentas 63, 40 y 42, pulsa **Contabilizar** y revisa el resultado con **Imprimir asiento**.

**Consejo:** El **Motivo** elegido no afecta el registro porque los honorarios no van al registro de compras; verifica siempre el destino del gasto y el saldo neto en **Imprimir asiento**.',
  update_at = now()
WHERE id_company = 0 AND id_class = 609 AND id_video = 'rpjPY69WOoA';

-- D7lAarKRSBg · Asiento de Venta: corrección de cuenta ND
UPDATE public.tbl_class SET description = 'Aprende a generar el asiento de venta en ERP TSI y a corregir el error de cuenta ND asignando las clases contables del artículo mediante el reporte 1212 y verificando el asiento contabilizado.',
  markdown_content = 'En este tutorial verás cómo generar el asiento de venta en **ERP TSI** y corregir el error de cuenta **ND** (no definida) por falta de clases contables en el artículo.

- Entra a **Contabilidad** > **Soporte** > **[1] Genera asiento de venta**, elige **Por documento**, **Periodo**, **Mes** y **1 - FACTURA**, marca **Solo pendientes** y pulsa **Ejecutar**.
- Si aparece el error de cuenta **ND** y el asiento queda **EN PROCESO**, abre el reporte **1212** desde el enlace de ayuda en **Herramientas TSI** > **TSI Reportes** y expórtalo a **Excel** para hallar el artículo con **ND**.
- Ve a **Archivos** > **Artículos** > **Mantenimiento**, abre la pestaña **Clases**, cambia la clase **70** de **ND** a **704101**, agrega la **69** y guarda; en servicios no toques la **31**, y si el artículo está bien, revisa la clase del cliente.
- Vuelve a **[1] Genera asiento de venta** con **Solo pendientes** marcado y ejecuta **1 - FACTURA**, **3 - BOLETA**, **7 - NOTA DE CRÉDITO** (asiento invertido) y **8 - NOTA DE DÉBITO**.
- En **Contabilidad** > **Mantener asientos** > **Consulta**, verifica que el asiento figure **CONTABILIZADA** con la cuenta **704101** y el **Debe** igual al **Haber**.
- En **Por documento**, **Solo pendientes** marcado procesa solo documentos sin asiento o **EN PROCESO**; desmarcado borra y regenera todo el libro del mes conservando su numeración.

**Consejo:** Revisa las clases contables cada vez que crees un artículo nuevo para evitar cuentas ND al generar los asientos.',
  update_at = now()
WHERE id_company = 0 AND id_class = 611 AND id_video = 'D7lAarKRSBg';

-- jfshAzc7GDQ · Inicializar un Nuevo Periodo
UPDATE public.tbl_class SET description = 'Aprende a inicializar un nuevo periodo contable en ERP TSI creando el periodo por módulos, generando correlativos de libros contables y migrando el inventario inicial de apertura al kardex.',
  markdown_content = 'Para registrar operaciones de un nuevo ejercicio en **ERP TSI**, debes inicializar el periodo contable, crear los correlativos de libros y, si controlas stock, migrar el inventario inicial.

- En **Archivos** > **Periodos Contables**, abre **Mantenimiento de periodos contables**, pulsa nuevo, digita el año en **Periodo** y haz clic en **Guardar**. El periodo se crea en todos los módulos y su estado se muestra en **Leyenda** (**Abierto** o **Cerrado**).
- En **Archivos** > **Libros Contables**, indica el año en **Correlativos de libros contables por año de proceso**, marca **Todos los libros**, pulsa **Crear correlativos**, selecciona **Todos los meses** y haz clic en **Ejecutar**.
- Si gestionas inventarios en el sistema, selecciona **Periodo** en la barra superior, elige el nuevo año y **Enero** en **Cambiar periodo de trabajo** y presiona **Aceptar**.
- Ve a **Logística** > **Toma de inventario** > **Inventario apertura**. En la **Guía de inventario de Apertura**, completa **Serie**, **T. Inventario** y **Almacén**, pulsa **Guardar**, usa **Importar artículos** y luego **Enviar al kardex**.

**Consejo:** Genera la guía de inventario de apertura por cada tipo de inventario y almacén, asegurándote de tener costeado el inventario del periodo anterior.

Has culminado las clases de este módulo; te invitamos a rendir el examen del curso para evaluar lo aprendido.',
  update_at = now()
WHERE id_company = 0 AND id_class = 612 AND id_video = 'jfshAzc7GDQ';

-- rwSWt3B2qIs · Configurar Cuenta de Pago de Caja Chica
UPDATE public.tbl_class SET description = 'Aprende a configurar cuentas bancarias en el plan de cuentas de ERP TSI para habilitarlas en el campo Cuenta de pago del módulo Caja chica.',
  markdown_content = 'En **ERP TSI**, las opciones disponibles para el pago al registrar una caja chica dependen de la configuración previa en el plan de cuentas. En esta clase aprenderás a habilitar cuentas bancarias para que aparezcan en la lista de selección correspondiente.

- Ingresa al menú **Contabilidad** y abre **[06204] Caja chica** para verificar en el campo **Cuenta de pago** que aún no existen cuentas asignadas al pulsar **Nuevo**.
- Dirígete nuevamente a **Contabilidad** y selecciona **[06201] Plan de cuentas** para ubicar la cuenta contable o bancaria que deseas habilitar.
- Abre la cuenta deseada (o selecciona otra cuenta y pulsa el ícono de modificar) e ingresa a la pestaña **Clases** dentro de **Mantenimiento de plan de cuentas**.
- Agrega una nueva fila en **Clases**, elige la clase **9 - Cuentas pago de caja chica** en la ventana **Clase de Cuentas** y activa la casilla de la columna **Reg.** (flag de activo).
- Vuelve a **Caja chica**, haz clic en **Nuevo** y despliega **Cuenta de pago** para comprobar que las cuentas configuradas ya aparecen disponibles.

**Consejo:** Si necesitas habilitar más de un banco o cuenta contable para tus cajas chicas, repite el proceso en cada cuenta del **Plan de cuentas** y verifica en **Cuenta de pago** que todas figuren disponibles.',
  update_at = now()
WHERE id_company = 0 AND id_class = 802 AND id_video = 'rwSWt3B2qIs';

-- pBbpBUTtTU0 · Asiento de Saldo Inicial de Caja Chica
UPDATE public.tbl_class SET description = 'Aprende a registrar y contabilizar el asiento de saldo inicial de caja chica en ERP TSIntegrado desde el mantenimiento de asientos de diario.',
  markdown_content = 'En este tutorial registrarás el asiento de saldo inicial para inicializar la caja chica en **ERP TSIntegrado**, cargando el monto a la cuenta de caja y abonando la cuenta de origen mediante un asiento de diario.

- Ingresa a **TSIntegrado** y accede al menú **Contabilidad** > **[06102] Mantener asientos** para abrir la ventana **Mantenimiento de asiento de diario**.
- Haz clic en **Nuevo**, selecciona el **Libro** 05 (**ASIENTO DE DIARIO**), verifica la **Moneda** en **PEN** (**SOLES**), escribe la **Glosa** del movimiento y pulsa **Guardar** en la cabecera.
- En **Detalle de asiento**, haz clic en **Nuevo** para registrar la cuenta de destino: selecciona la **Cuenta** 101010 (**CAJA M.N.**), ingresa el **Importe** de 1,000.00, elige **D** en **D/H** y pulsa **Guardar**.
- Agrega la contrapartida con **Nuevo**: busca y selecciona la **Cuenta** 104010 (**BANCO MN**), ingresa el **Importe** de 1,000.00, cambia **D/H** a **HABER**, selecciona **EFECTIVO** en **T. Operación** y pulsa **Guardar**.
- Comprueba que el **Debe** y el **Haber** totalicen 1,000.00 con **Diferencia** en cero y haz clic en **Contabilizar** para cambiar el estado de **En proceso** a **Contabilizado**.

**Consejo:** Antes de pulsar **Contabilizar**, asegúrate de que el **Debe** y el **Haber** tengan el mismo monto y que el campo **Diferencia** marque cero para validar correctamente el saldo inicial.',
  update_at = now()
WHERE id_company = 0 AND id_class = 803 AND id_video = 'pBbpBUTtTU0';

-- iV203sMH_C0 · Caja Chica - Parte 1
UPDATE public.tbl_class SET description = 'Aprende el concepto de caja chica y cómo crear su cabecera en el módulo Rendiciones de TSI Oracle, configurando responsable, centro de costo, medio de pago y monto del fondo.',
  markdown_content = 'En esta primera parte conocerás el concepto de caja chica como un fondo destinado a cubrir gastos menores de la empresa durante un periodo determinado. Además, aprenderás a crear las cabeceras de caja chica desde el módulo correspondiente en **TSI Oracle**.

- En el menú principal, despliega **Contabilidad** y selecciona **Rendiciones** para visualizar las cajas creadas y su menú contextual (**Anular**, **Modificar**, **Detalle** e **Imprimir caja chica**).
- Haz clic en el botón superior **+ Nuevo** para abrir el formulario de cabecera en **Rendiciones**.
- Completa los campos requeridos: selecciona al responsable en **Personal**, asigna el **Centro de costo**, indica el **Medio de pago** del depósito y escribe el **Concepto**.
- Revisa la **Moneda** e ingresa el importe asignado en **Fondo** (por ejemplo, 1,000.00 soles), junto con el **Motivo** y la **Cta de pago**.
- Haz clic en **Guardar** para registrar la cabecera; al guardarse correctamente, se activará el botón inferior **+ Nuevo**, que abre **Contabilización de documentos de proveedor** para cargar gastos como en un registro de compra.

**Consejo:** Verifica que todos los datos de la cabecera estén correctos antes de hacer clic en **Guardar**, para habilitar el botón **+ Nuevo** y continuar sin errores con el registro de gastos.',
  update_at = now()
WHERE id_company = 0 AND id_class = 804 AND id_video = 'iV203sMH_C0';

-- BZYF-nNDshc · Caja Chica - Parte 2
UPDATE public.tbl_class SET description = 'Aprende a registrar comprobantes de gastos, configurar tipos de documento, contabilizar compras y aprobar el cuadre final de Caja Chica en TSI Suite.',
  markdown_content = 'En esta segunda parte del proceso de Caja Chica en **TSI Suite**, registrarás comprobantes de gasto, los contabilizarás y aprobarás el cuadre final en **Contabilidad**.

- En **Contabilización de documentos de proveedor**, busca al **Proveedor** para cargar sus datos y despliega **Comprobante** para elegir el tipo de documento.
- Para añadir o editar definiciones sin perder lo avanzado, duplica la pestaña y entra a **Contabilidad**, **Configuración** y **Tipos de documento**.
- Elige el comprobante (por ejemplo, **01 - Factura**), ingresa **Serie**, **Número**, **I.G.V.**, **Importe total**, **Concepto**, **Cuenta gasto**, **Centro de costo** y **Sub centro costo**, y pulsa **Guardar**.
- En **Rendiciones**, abre las opciones del registro, selecciona **Contabilizar**, usa **Cuentas Predeterminadas**, pulsa **Calcular** para validar el cuadre y confirma en **Contabilizar**.
- Contabiliza los documentos pendientes en estado **Proceso** hasta verlos como **Contabilizado** y haz clic en **Imprimir** para revisar el reporte de cuadre.
- Tras verificar el cuadre, marca **Aprobación**, pulsa **Guardar** y haz clic en el botón superior **Contabilizar** para completar la rendición.

**Consejo:** Duplica la pestaña del navegador antes de entrar a **Tipos de documento** en **Configuración** para no perder los datos ya cargados en el comprobante.',
  update_at = now()
WHERE id_company = 0 AND id_class = 805 AND id_video = 'BZYF-nNDshc';

-- 3B7G76uJeqc · Registro de Activo Fijo
UPDATE public.tbl_class SET description = 'Aprende a registrar activos fijos en ERP TSIntegrado, configurar sus clases y especificaciones, calcular la depreciación contable y financiera, generar reportes e importar asientos contables.',
  markdown_content = 'En este tutorial aprenderás a registrar bienes en el módulo **Activo Fijo** de **ERP TSIntegrado**, calcular su depreciación, emitir reportes y generar el asiento contable.

- **Alcance**: diferencia la depreciación contable (Impuesto a la Renta) de la financiera (vida útil según analista), controlando ubicación, movimientos y reportes para SUNAT.
- **Datos principales**: en **Mantenimiento de artículos - Activo fijo** (**Artículos**), pulsa **Nuevo**, completa **Tipo de inventario**, **Descripción** y **Fecha de matrícula**, y guarda.
- **Clases y especificaciones**: en **Clases** configura **FAMILIA**, **TASA DE DEPRECIACION ANUAL**, método y cuentas contables; en **Especificaciones** registra **FECHA DE COMPRA**, valores, factura, proveedor, **MESES A DEPRECIAR** y **FECHA INICIO DEPRECIACION**.
- **Cálculo**: en **Depreciación** y **Depreciación alternativa** presiona **Procesar** para generar el cronograma mensual.
- **Etiquetas y reportes**: imprime códigos de barras en **Imprimir etiquetas - Activo fijo** y emite en **Activo Fijo › Reportes** el **[14401] Depreciación de Activos fijos** (exportable a Excel), **Formato 7.1** y **Formato 7.4**.
- **Contabilización**: en **Cont010u - Mantenimiento de asiento de diario**, usa **Importar › Importar asiento de depreciación de activos fijos** para contabilizarlo.

**Consejo:** Revisa las cuentas en **Clases** y los valores de compra en **Especificaciones** antes de pulsar **Procesar** para importar el asiento sin errores.',
  update_at = now()
WHERE id_company = 0 AND id_class = 807 AND id_video = '3B7G76uJeqc';

-- GgWok7ovRIc · Depreciación de Activos Fijos
UPDATE public.tbl_class SET description = 'Aprende a registrar activos fijos en TSI Oracle, configurar su tasa y valores de compra para calcular la depreciación mensual y revisar sus especificaciones, imágenes y clases contables.',
  markdown_content = 'En el módulo **Activos Fijos** de **TSI Oracle** dispones de las opciones **Activos** y **Reportes**. En esta sesión aprenderás a registrar un bien, calcular su depreciación mensual y revisar sus pestañas complementarias.

- Ingresa a **Activos**, escribe `%%%` en **Artículo** y busca para listar todos los bienes registrados.
- Haz clic en **+ Nuevo**, pulsa **Generar código**, escribe la descripción y elige **Unidad de medida**; conserva **Fecha de matrícula** y **Control de stock**, agrega datos opcionales (**Código de barra**, **Comentario/Aplicación**, **Proveedor**) y haz clic en **Guardar**.
- Abre el bien en **Modificar Activo** y ve a **Depreciación**; elige **Tipo de activo** y **Tasa de depreciación anual** (`25% EQUIPOS DE COMPUTO`, de 48 meses).
- Ingresa **Fecha de inicio de depreciación**, **Fecha de compra**, **Valor de compra S/.** y **Valor de compra $/.** para obtener el **Tipo de cambio para compra**.
- Pulsa **Guardar**, **Procesar** y **Refrescar** para mostrar en la grilla las cuotas y la depreciación acumulada en soles y dólares.
- En **Especificaciones**, revisa los valores cargados y completa **NRO. FACTURA**, **MARCA**, **MODELO** o **SERIE-PLACA**.
- En **Imágenes**, sube una foto con **Seleccionar archivo** y **Guardar Imagen** (**.JPG**, máx. 2 MB, 600x400 px).
- En **Clases**, completa las **cuentas contables** requeridas para el reporte y el asiento contable.

**Consejo:** Completa todas las cuentas contables en la pestaña **Clases** para asegurar la correcta generación de reportes y del asiento contable.',
  update_at = now()
WHERE id_company = 0 AND id_class = 808 AND id_video = 'GgWok7ovRIc';

-- 6NjlXu7Yq9Q · Reportes de Activos Fijos
UPDATE public.tbl_class SET description = 'Aprende a completar las clases contables de tus activos, generar los reportes de depreciación y formatos 7.1 y 7.4, y exportar e importar el asiento de depreciación en ERP TSI.',
  markdown_content = 'En esta sesión completarás las clases de un activo, consultarás los reportes de **Activos Fijos** y llevarás el asiento de depreciación hacia **ERP TSI**.

- En **Modificar Activo**, abre **Clases**, asigna **FAMILIA**, **Cuenta Contable Compras** y **Cuenta Contable Gasto** con **Editar clase**, y pulsa **Guardar**.
- Abre **Reportes** para acceder a **Depreciación de activos fijo**, **Formato 7.1: detalle de activos fijos**, **Formato 7.4: activos en leasing** y **Exportar asiento de depreciación**.
- En **Depreciación de activos fijo**, define **Periodo** y **Mes**, elige **Con clase** (por ejemplo **2 - FAMILIA**) o **Sin clase**, y usa **Imprimir** o **Excel** para ver los activos agrupados por familia.
- Genera los formatos establecidos en **Excel** desde **Formato 7.1: detalle de activos fijos** y **Formato 7.4: activos en leasing**.
- Descarga el asiento en **Excel** desde **Exportar asiento de depreciación** indicando **Periodo** y **Mes**.
- En **ERP TSI**, ve a **Contabilidad** y **Mantener asientos**, pulsa **+ Nuevo**, elige el libro **16 - PROVISION DE DEPRECIACION Y AMORTIZACION**, selecciona **Excel - Formato desglosado** e importa el archivo desde **Elegir archivo** para generar el debe y haber.

**Consejo:** Verifica en **Clases** la **FAMILIA** y las cuentas de compra y gasto y guarda antes de generar reportes o exportar el asiento.

Al terminar esta clase, rinde el examen del curso para validar lo aprendido.',
  update_at = now()
WHERE id_company = 0 AND id_class = 809 AND id_video = '6NjlXu7Yq9Q';

-- tZmiC0ZPypA · Flujo de Caja con TSI Suite Web
UPDATE public.tbl_class SET description = 'Conoce la funcionalidad de flujo de caja en TSI Suite Web (ERP TSI) para controlar ingresos y egresos reales por operación, inversión y finanzas en Contabilidad, cuentas por cobrar y por pagar.',
  markdown_content = 'El proceso de flujo de caja en **TSI Suite Web** (**ERP TSI**) es una herramienta de control gerencial para conocer con exactitud las entradas y salidas de dinero de la empresa y complementar los estados financieros.

- En la pantalla de **Dashboard** de **ERP TSI**, se observan paneles como **Pendientes envío a SUNAT**, **Recordatorios** y **Saldos pendientes** de **Cuenta por cobrar** y **Cuenta por pagar**.
- El flujo de caja clasifica los movimientos en tres actividades: **Operación** (ventas, pagos a proveedores e impuestos), **Inversión** (como compra de equipos) y **Finanzas** (como ingresos extraordinarios).
- A diferencia de un estado de resultados, te muestra cuánto efectivo ingresa realmente de la facturación y cuánto se paga efectivamente en cuentas por pagar.
- En **Contabilidad**, desde **Mantener asientos**, el botón **Flujo de caja** abre una ventana con **Generar**, cabecera (**Operaciones**, **Importe**, **Moneda**, **Importe MN**, **Importe ME**), detalle (**Concepto**, **Cuenta**, **DH**, **Importe**, **Moneda**, **Importe S/**, **Importe $**, **Unidad de Negocio**, **Flujo de Caja**) y los botones **Guardar** y **Cancelar**.
- Esta opción se implementa en distintas modalidades del sistema: **Mantener asientos**, **Cuentas por pagar**, **Cuentas por cobrar** y anticipos.

**Consejo:** Emplea el flujo de caja como apoyo a tus estados financieros para monitorear las entradas y salidas reales de efectivo en cada operación.',
  update_at = now()
WHERE id_company = 0 AND id_class = 701 AND id_video = 'tZmiC0ZPypA';

-- YiS--Sy9z70 · Pago Directo en la Planilla de Cobranza
UPDATE public.tbl_class SET description = 'Aprende a registrar, calcular y contabilizar una planilla de cobranza con pago directo en soles o dólares dentro de TSI Suite, desde la selección del comprobante hasta la emisión del asiento contable.',
  markdown_content = 'En **TSI Suite** puedes registrar una planilla de cobranza con pago directo, en soles o dólares, vinculando los comprobantes del cliente con su pago hasta generar el asiento contable.

- En el menú lateral, ingresa a **Cuentas por cobrar** y luego a **Planilla de cobranza**.
- En **Registro de planilla de cuentas por cobrar**, ubica el **Periodo** y el **Mes**, y pulsa **+ Nuevo**.
- En **Planilla de cobranza de documentos**, ingresa el **Concepto** y elige la **Moneda**.
- En **Cuentas por Cobrar**, haz clic en **+ CP. por cobrar**, ubica al **Interlocutor**, filtra por **T.Documento** si aplica, elige el **Medio de pago** y pulsa **Buscar**.
- Selecciona uno o varios comprobantes y pulsa **+ Adicionar**; si te equivocas, usa **Eliminar** en la fila agregada.
- En la pestaña **Operaciones**, pulsa **+ Operación**, indica la **Operación**, el **Medio de pago**, el **N° op.** y el **Importe**, y haz clic en **+ Adicionar**.
- Presiona **Calcular** para actualizar los importes y comprueba que **Diferencia MN** quede en **0.00**.
- Haz clic en **Guardar** para contabilizar después, o en **Contabilizar** para aprobar la planilla y generar el **Asiento**.
- Desde la fila aprobada puedes elegir **Imprimir planilla**, **Imprimir asiento contabilizado** o **Descontabilizar**.

**Consejo:** En **Concepto** escribe el nombre del cliente y el número de comprobante para ubicarlo rápido; si no tienes el número de operación del pago, coloca **SN** (sin número).',
  update_at = now()
WHERE id_company = 0 AND id_class = 703 AND id_video = 'YiS--Sy9z70';

-- 4SEcuvkjm5E · Pago Amortizado en la Planilla de Cobranza
UPDATE public.tbl_class SET description = 'Aprende a registrar el pago en partes de un comprobante en TSI Oracle mediante la Planilla de cobranza de documentos, controlando la amortización parcial, las operaciones de pago y el saldo pendiente.',
  markdown_content = 'En **TSI Oracle** puedes cancelar un comprobante pagado en distintas partes generando una planilla por cada abono desde **Planilla de cobranza de documentos**. Así controlas cada pago parcial hasta saldar el documento por completo.

- En **Planilla de cobranza de documentos**, ingresa el **Concepto** del primer pago y selecciona la **Moneda** del comprobante.
- En la pestaña **Cuentas por Cobrar**, haz clic en **+ CX por cobrar** para abrir la ventana **Cuenta por cobrar**; elige el **Interlocutor**, el **Medio de pago** y presiona **Buscar**.
- Selecciona el comprobante y haz clic en **+ Adicionar**; luego digita el monto del primer abono en la columna **Amortización**.
- Ingresa a la pestaña **Operaciones**, pulsa **+ Operación** y selecciona la **Operación**, el **Medio de pago**, el **Nro. Operación** y el **Importe** pagado antes de pulsar **+ Adicionar**.
- Presiona **Calcular** para verificar que **Diferencia MN** sea 0.00 y haz clic en **Contabilizar**; la planilla aparecerá como **APROBADA** en el **Registro de planilla de cuentas por cobrar**.
- Para el siguiente abono, crea una nueva planilla con el **Concepto** del segundo pago, busca nuevamente el comprobante (verás actualizado su **Saldo** pendiente), registra la operación por el monto restante, presiona **Calcular** y vuelve a **Contabilizar**.

**Consejo:** Si no cuentas con el número de la operación al registrar el pago en la ventana **Operación**, puedes ingresar S/N en **Nro. Operación** para indicar que no tiene número.',
  update_at = now()
WHERE id_company = 0 AND id_class = 704 AND id_video = '4SEcuvkjm5E';

-- cqkwiMSEXvo · Cobranza por Depósito de Detracción
UPDATE public.tbl_class SET description = 'Aprende a registrar y aprobar una planilla de cobranza en ERP TSI para cancelar el importe de detracción de una factura mediante transferencia al Banco de la Nación.',
  markdown_content = 'En este tutorial aprenderás a usar la **Planilla de cobranza** en **ERP TSI** para cancelar comprobantes pendientes de cobro, mediante el ejemplo de una factura por servicios de consultoría afecta a detracción.

- Ingresa al menú **Cuentas por Cobrar** y selecciona **[0220] Planilla de cobranza** para abrir la ventana **Cta0020 - Planilla de cobranza**.
- En la cabecera, registra el **Día**, elige al personal en **Cobrador**, escribe el detalle en **Concepto** (detracción, cliente y factura) y pulsa **Guardar**.
- En la pestaña **Documentos**, haz clic en **Nuevo**, selecciona al cliente en **Cliente** y elige **FACTURA** en **Tipo comprobante**.
- Pulsa la lupa de **Comprobante** para ver los documentos pendientes y selecciona la factura a cancelar.
- Selecciona **TRANSFERENCIAS** en **Medio de pago**, cambia **Moneda de pago** a **SOLES**, ingresa el **Importe** de la detracción y pulsa **Guardar**.
- Abre la pestaña **Depósitos**, haz clic en **Nuevo**, elige **BANCO DE LA NACION** en **Operación** y **TRANSFERENCIAS** en **Medio de pago**; verifica el **Importe depósito** preestablecido y pulsa **Guardar**.
- Presiona **Aprobar** en la barra superior y confirma con **Sí** para cambiar la **Situación** de la planilla a **APROBADO**.

**Consejo:** Ingresa primero la **Moneda de pago** en **SOLES** y el **Importe** de la detracción en la pestaña **Documentos** para que en **Depósitos** el monto quede preestablecido y la planilla cuadre sin diferencias antes de aprobarla.',
  update_at = now()
WHERE id_company = 0 AND id_class = 705 AND id_video = 'cqkwiMSEXvo';

-- HgQdhDd-pRI · Compensación de Deuda en Planilla de Cobranza
UPDATE public.tbl_class SET description = 'Aprende a compensar comprobantes de venta y compra de un mismo interlocutor comercial en una planilla de cobranza dentro de TSI Oracle, validando que la diferencia entre debe y haber sea cero antes de contabilizar.',
  markdown_content = 'En **TSI Oracle**, puedes realizar una compensación desde la **Planilla de cobranza de documentos** cuando el interlocutor comercial está registrado como cliente y proveedor a la vez. El video muestra cómo compensar parcialmente una factura de venta de 600 soles con dos facturas de compra que suman 500 soles.

- Digita el **Concepto** y selecciona el tipo de **Moneda** (por ejemplo, **PEN - SOLES**).
- En la pestaña **Cuentas por Cobrar**, haz clic en **+ CR por cobrar**, ubica al cliente en **Búsqueda de interlocutor comercial**, marca su comprobante y presiona **+ Adicionar**.
- Modifica el campo **Amortización** con el monto a compensar (500.00 en el ejemplo).
- Ingresa a la pestaña **Cuentas por Pagar**, haz clic en **+ CP por pagar**, elige al mismo interlocutor en **Búsqueda de proveedores**, selecciona las facturas de compra y presiona **+ Adicionar**.
- Haz clic en **Calcular** y comprueba en el resumen que **Total debe MN** y **Total haber MN** coincidan, dejando **Diferencia MN** en **0.00**.
- Presiona **Contabilizar** y confirma en **Aceptar** para registrar la planilla en **Registro de planilla de cuentas por cobrar**.

**Consejo:** Si queda un saldo pendiente por cobrar en la factura original, cancélalo luego en una nueva planilla según el tipo de cobranza correspondiente.',
  update_at = now()
WHERE id_company = 0 AND id_class = 707 AND id_video = 'HgQdhDd-pRI';

-- 55DBbkj0UPI · Planilla de Pagos
UPDATE public.tbl_class SET description = 'Aprende a registrar, completar y aprobar una planilla de pagos en ERP TSI para cancelar facturas, recibos por honorarios u otras obligaciones con proveedores.',
  markdown_content = 'En ERP TSI, la herramienta **Planilla de pagos** permite cancelar comprobantes de obligaciones con proveedores, como facturas por pagar, recibos por honorarios, recibos de servicios públicos o comprobantes afectos a detracción.

- Abre el menú **Cuentas por Pagar** y selecciona **Planilla de pagos**.
- En la cabecera de **Pago0000 - Planilla de pagos**, ajusta el **Día** de la operación, ingresa la descripción en **Concepto**, elige la cuenta en **Banco** y pulsa **Guardar**.
- En la pestaña **Comprobantes de pago**, haz clic en **Nuevo** y busca al **Proveedor** escribiendo **%** seguido de sus primeras letras en **Visualiza interlocutor comercial**; haz doble clic para cargar su RUC y razón social.
- Selecciona el tipo en **T. Comprobante**, usa la lupa de **Comprobante** para elegir el documento en **Documentos pendientes de un proveedor**, indica el **Medio de Pago** y pulsa **Guardar**.
- Pasa a la pestaña **Forma de pago** y presiona **Cuentas predeterminadas** para completar automáticamente el banco, el medio de pago y el importe desde la cabecera.
- Haz clic en **Aprobar** y confirma con **Sí** para que la **Situación** cambie a **APROBADO**.

**Consejo:** Utiliza **%** al buscar al proveedor y apoya la carga final con **Cuentas predeterminadas** en **Forma de pago** para dejar la diferencia en cero antes de aprobar la planilla.',
  update_at = now()
WHERE id_company = 0 AND id_class = 708 AND id_video = '55DBbkj0UPI';

-- KFO6cFYpR3M · Pago Masivo a Proveedores
UPDATE public.tbl_class SET description = 'Aprende a configurar cuentas bancarias y la clase de medio de pago del proveedor, generar una planilla de pago masivo en TSI Oracle y exportar el archivo TXT para BCP o BBVA.',
  markdown_content = 'En este tutorial aprenderás a registrar pagos masivos a proveedores en **TSI Oracle** usando planillas de pago y archivos TXT bancarios.

- Ve a **Cuentas por pagar** > **Reportes** > **Documentos Pendientes**, filtra por **F.Vencimiento** y pulsa **Imprimir** para ver los documentos por pagar.
- Abre **Proveedor** arriba y en **Clases** verifica o añade con **+Nuevo** la **Clase** **13** (**MEDIO DE PAGO**) y **Código** **3** (**TRANSFERENCIA DE FONDOS**).
- En **Bancos**, revisa las cuentas o usa **+Nuevo** para ingresar **Financiera**, **Tipo cuenta**, **Moneda** y **N° cuenta**, luego **Continuar** y **Guardar**.
- Entra a **Cuentas por pagar** > **Planilla** > **Planilla de pago**, pulsa **+Nuevo** y escribe un **Concepto**.
- Haz clic en **+CP. por pagar - Medio pago**, desmarca **Todos**, elige al **Interlocutor**, cambia **Modo de pago** a **3-TRANSFERENCIAS DE FONDOS**, revisa **Moneda** y pulsa **Buscar**.
- Marca los documentos, pulsa **+ Adicionar** y haz clic en **Calcular** para obtener el total.
- En **Operaciones**, pulsa **+ Operación**, ingresa los datos del pago y selecciona **Guardar** y **Contabilizar**.
- En **Registro de planilla de cuentas por pagar**, abre el menú para **Descontabilizar**, **Imprimir planilla**, **Enviar por correo** o generar el TXT en **Archivo de pago masivo** (**BCP** o **BBVA**).

**Consejo:** Revisa la **Moneda** antes de buscar documentos y configura los correos de tu empresa y del proveedor si usarás **Enviar por correo**.',
  update_at = now()
WHERE id_company = 0 AND id_class = 709 AND id_video = 'KFO6cFYpR3M';

-- HVU22RArqSc · Pago Masivo de Detracciones
UPDATE public.tbl_class SET description = 'Aprende a verificar códigos TFactor, configurar la cuenta del Banco de la Nación del proveedor, contabilizar compras con detracción y generar el archivo de texto para el pago masivo en SUNAT.',
  markdown_content = 'Genera el archivo de texto para el pago masivo de detracciones a proveedores en SUNAT, verificando la configuración previa y contabilizando el comprobante de compra.

- En el panel izquierdo, ve a **Configuración** > **Archivos del sistema** > **TFactor** y busca en **Tipo** los códigos **300** y **301** para validar la tabla de SUNAT.
- Abre **Proveedores** en la barra superior, edita al proveedor y en **Bancos** pulsa **+ Nuevo** para registrar **18 - NACION**, **CUENTA BANCO DE LA NACION**, **Moneda** y **N° cuenta**, luego guarda.
- Ve a **Contabilidad** > **Registro de compras** > **Contabilizar documentos**, pulsa **+ Nuevo**, ingresa el **Importe total** y en **Régimen** selecciona **2-Detracción**.
- Pulsa **Detracción**, elige **Tasa de detracción**, **Tipo de operación** y **Tipo de bien o servicio**, da clic en **Continuar**, completa **Concepto**, **Cuenta gasto** y **Centro costo**, y guarda.
- En **Registro de compras**, abre el menú del registro, elige **Contabilizar**, pulsa **Cuentas Predeterminadas** y confirma en **Contabilizar**.
- En **Declaraciones y Tributos** > **Contabilidad** > **Detracciones**, filtra por **Periodo** y **Mes**, pulsa **Buscar**, selecciona los registros y haz clic en **Generar**; en **Lotes enviados** puedes descargarlo de nuevo desde el menú.

**Consejo:** Antes de generar el archivo, verifica que no aparezca **NO HAY DATA** en rojo en **Cuenta B. Nación**, pues indica que falta la cuenta bancaria del proveedor.',
  update_at = now()
WHERE id_company = 0 AND id_class = 710 AND id_video = 'HVU22RArqSc';

-- eKAwbG_Wpz0 · Flujo de Caja en CxC y CxP
UPDATE public.tbl_class SET description = 'Aprende a asignar y dividir conceptos en el Flujo de caja desde las planillas de Cuentas por cobrar y Cuentas por pagar en ERP TSI antes de liquidar cada operación.',
  markdown_content = 'En esta clase de cierre aprenderás a registrar y detallar el flujo de caja desde las planillas de **Cuentas por cobrar** y **Cuentas por pagar** en **ERP TSI**.

- En **Cuentas por cobrar** › **Planilla** › **Cobranza**, haz clic en **+ Nuevo**, completa la cabecera, agrega al cliente y sus facturas desde **+ CP por cobrar** y pulsa **Calcular**.
- En la pestaña **Operaciones**, registra el movimiento en **Operación** hasta cuadrar la planilla, luego selecciona **Contabilizar** y **Flujo de caja**.
- En la ventana **Flujo de caja**, abre **Busqueda flujo de caja** para asignar un concepto distinto por documento, presiona **Guardar** y termina con **Liquidar**.
- En **Cuentas por pagar**, ingresa a la planilla de pago, pulsa **+ Nuevo** para abrir **Planilla de documentos**, define el **Flujo de caja** de cabecera, selecciona al proveedor y su factura en **+ CP por pagar** y haz clic en **Calcular**.
- Registra la salida bancaria en la pestaña **Operaciones**, vuelve a presionar **Calcular** y selecciona **Contabilizar** seguido de **Flujo de caja**.
- Usa el botón izquierdo del ítem y elige **Dividir** para abrir **Replicar registro**, reparte el importe con **+ Continuar**, asigna el flujo de caja a cada fila y cierra con **Guardar** y **Liquidar**.

**Consejo:** Cuando un mismo documento cubra distintos conceptos, divídelo desde **Flujo de caja** antes de liquidar para especificar con exactitud a qué se destina cada monto.

Has completado todas las clases de este curso; ya puedes rendir el examen del curso para evaluar tus conocimientos.',
  update_at = now()
WHERE id_company = 0 AND id_class = 711 AND id_video = 'eKAwbG_Wpz0';

-- AiflQ8a40YU · Introducción al módulo de Producción
UPDATE public.tbl_class SET description = 'Conoce la interfaz inicial del módulo de Producción en TSI Oracle, los accesos de su barra superior, la configuración de materiales estándar y las opciones del menú lateral.',
  markdown_content = 'En este video se presenta el temario del módulo de **Producción** en **TSI Oracle** y los elementos básicos de su espacio de trabajo. Conocerás los accesos de la barra superior, la configuración de materiales estándar y las opciones del menú principal.

- Al abrir el módulo verás los **Recordatorios** y, arriba a la derecha, tres botones: búsqueda (**Por NumInt** y **Por Serie-Número**), mantenimiento de **Artículos** y carpeta (**Materiales estándar** y **Kardex por artículo**).
- En **Materiales estándar**, elige el **Tipo de inventario** (como **3 - PRODUCTO TERMINADO**), el **Artículo** y la **Clase**, y pulsa **Buscar** para ver los componentes del producto.
- Con **+ Adicionar** se abre **Nuevo material**, donde seleccionas el artículo, ingresas **Cantidad** y **Unidad medida**, confirmas con **+ Adicionar** y pulsas **Guardar**.
- En el panel izquierdo de **Producción** aparecen **Órdenes de pedido**, **Órdenes de producción**, **Órdenes de trabajo / servicio**, **Guías internas**, **Certificados de calidad**, **Liquidación**, **Reportes** y **Soporte**.

**Consejo:** Define si el proceso iniciará desde **Órdenes de pedido** o directamente desde **Órdenes de producción** según la dinámica de tu empresa.',
  update_at = now()
WHERE id_company = 0 AND id_class = 901 AND id_video = 'AiflQ8a40YU';

-- 4MZ1LdvL-Bk · Visión General de Producción
UPDATE public.tbl_class SET description = 'Recorre el flujo completo de producción en ERP TSIntegrado, desde la configuración del artículo, presupuesto y orden de pedido hasta la orden de producción, compras, consumos, ingreso y costeo.',
  markdown_content = 'En **ERP TSIntegrado**, la gestión de producción integra el proceso comercial, la planificación de materiales, las compras, los consumos e ingresos de almacén y el costeo.

- En **Artículos** agrega **Glosa**, **Imagen** y **Adjuntos**; luego emite el **Presupuesto** y, al aprobarse, registra y visa la **Orden de pedido**.
- Crea la **Orden de producción** jalando la orden de pedido, indica la **Clase** y pulsa **Importar materiales estándar**.
- Usa **Actualizar stock** y **Actualizar precios de proveedor**, marca **O. Compra** en los materiales sin stock, revisa el **Borrador de Orden de compra** y visa para imprimir los formatos.
- En **Consulta - Orden de producción**, usa **Generar Orden de compra**: para **Nacional** realiza la **Guía de ingreso por Órdenes de compra**, y para **Importación** agrupa en **Documento de importación** antes de la **Guía de ingreso por Documento de importación**.
- Registra consumos reales y servicios en **Guía de salida orden de producción** con **Importar materiales desde una Orden de producción**, e ingresa el producto en **Guía de ingreso orden de producción**.
- Ejecuta **Cálculo de costo promedio**, corre **Asignar costo por Orden de producción** e imprime los costos en **Salidas e Ingresos por Orden de Producción**.

**Consejo:** Antes de marcar **O. Compra** en la orden de producción, consulta el stock y movimientos del artículo para calcular con exactitud cuánto comprar.',
  update_at = now()
WHERE id_company = 0 AND id_class = 903 AND id_video = '4MZ1LdvL-Bk';

-- gdG_0-sPYio · Órdenes de Producción
UPDATE public.tbl_class SET description = 'Aprende a registrar una orden de producción desde cero en el módulo Producción: carga de artículos, importación de materiales precargados, visado del documento e impresión del formato con materiales.',
  markdown_content = 'En esta clase aprenderás a registrar una orden de producción en el módulo **Producción** de TSI (con tecnología Oracle), desde la carga de artículos e importación de materiales hasta su visado e impresión.

- Ingresa a **Producción**, elige **Órdenes de producción** y pulsa **Nuevo Doc.**
- Usa **Doc. Padre** para heredar desde **Órdenes de pedidos pendientes**, **Reutilizar** para copiar por **Num. Int**, o registra desde cero el **Interlocutor comercial**, **Observación** y **Comentario**.
- En **Detalles**, pulsa **+ Adicionar**, elige **Tipo de inventario** 3 (**PRODUCTO TERMINADO**), selecciona cada **Artículo** y su **Cantidad**, agrégalos y cierra con **Cancelar**.
- Haz clic en **Calcular** y en el botón bajo **Mat.** de cada fila para abrir **Materiales**; luego pulsa **Importar materiales** y ajusta o quita insumos con **Eliminar**.
- Repite la importación para los demás artículos y haz clic en **Guardar**.
- En **Consulta de orden de producción**, abre el menú junto a **# Interno**: usa **Visar** para pasar de Emitida a Visada e **Imprimir formato con materiales** para generar **ORDEN DE PRODUCCION CON MATERIALES**.
- Ten en cuenta que **Órdenes de trabajo / servicio** usa la misma lógica, pero aplica a servicios en lugar de bienes.

**Consejo:** Si necesitas excluir algún insumo precargado en una orden puntual, importa la lista en **Materiales** y quita solo los elementos que no usarás con **Eliminar** antes de guardar.',
  update_at = now()
WHERE id_company = 0 AND id_class = 904 AND id_video = 'gdG_0-sPYio';

-- qxgWkS8MnzM · Guías Internas - Parte 1
UPDATE public.tbl_class SET description = 'Aprende los tipos de guías internas en el módulo Producción de TSI Oracle y realiza la salida de materiales por consumo y el ingreso parcial por producción con envío al kárdex.',
  markdown_content = 'En esta clase conocerás los tipos de documentos en **Guías internas** del módulo **Producción** de **TSI Oracle** y registrarás una atención parcial de una orden de producción.

- Ingresa a **Producción** > **Guías internas** y pulsa **Nuevo Doc.** para ver las cuatro opciones: **Guía de salida por consumo**, **Guía de ingreso por devolución**, **Guía de ingreso por producción** y **Guía de salida por servicio (terceros)**.
- Elige **Guía de salida por consumo**, haz clic en **Importar materiales** e ingresa la **O. Producción** para cargar los insumos automáticamente.
- Para una producción parcial, elimina los materiales del producto que no fabricarás aún, y luego presiona **Calcular** y **Guardar**.
- En **Consulta de guía interna de órdenes de producción**, abre el menú de la guía en estado **Emitida** y elige **Enviar al kardex** para cambiarla a **En Kardex**.
- Abre **Guía de ingreso por producción**, busca la orden en **Doc. Padre** filtrando por **Interlocutor comercial**, elimina los ítems pendientes, pulsa **Calcular**, **Guardar** y ejecuta **Enviar al kardex**.
- Revisa en **Producción** > **Órdenes de producción** que la **Situación** del documento aparezca como **Atendida Parcialmente**.

**Consejo:** Emite las guías de forma parcial o total según la capacidad de tu empresa, y recuerda enviar cada guía al kárdex tras guardarla para actualizar el estado de la orden.',
  update_at = now()
WHERE id_company = 0 AND id_class = 906 AND id_video = 'qxgWkS8MnzM';

-- WYMk4FI-EZ0 · Guías Internas - Parte 2
UPDATE public.tbl_class SET description = 'Completa una orden de producción en TSI Oracle registrando las guías de salida e ingreso restantes, envíalas al kárdex y genera una guía de salida por servicio para terceros.',
  markdown_content = 'En esta clase de **TSI Oracle** completarás una orden de producción pendiente en **Guías internas** y registrarás una **Guía de salida por servicio (terceros)**.

- En **Producción** > **Órdenes de producción**, confirma la orden en estado **Atendida Parcialmente** y abre **Guías internas**.
- Crea una **Guía de salida por consumo**, usa **Importar materiales** para traer solo los insumos restantes y pulsa **Calcular** y **Guardar**.
- Crea la **Guía de ingreso**, importa el documento padre desde **Orden de producción** para cargar las unidades faltantes, y presiona **Calcular** y **Guardar**.
- En **Consulta de guía interna de órdenes de producción**, envía ambas guías al kárdex para pasar a estado **En Kardex** y dejar la orden como **Atendida Completamente**.
- Abre una **Guía de salida por servicio (terceros)**, selecciona el **Interlocutor comercial** y elige **+ Adicionar O.P.** (o **+ Adicionar O.T.** para una orden de trabajo).
- En **Nuevo item produccion**, busca la **O. Producción** con la lupa, elige un **Nro de Item.** específico si deseas recargar un producto o déjalo general, selecciona el **Artículo** de servicio, pulsa **+ Adicionar**, **Calcular**, **Guardar** y envíalo al kárdex.

**Consejo:** Si el servicio aplica a un solo producto de la orden, indícalo en **Nro de Item.**; si es general para toda la orden, déjalo vacío y recuerda enviar la guía al kárdex.',
  update_at = now()
WHERE id_company = 0 AND id_class = 907 AND id_video = 'WYMk4FI-EZ0';

-- zbg2CRqjivg · Webinar: Proceso de Producción
UPDATE public.tbl_class SET description = 'Recorre el flujo completo de producción por venta en ERP TSI: desde la cotización y orden de pedido hasta la compra de insumos, consumos, ingreso de producto terminado, guías de remisión y facturación electrónica.',
  markdown_content = 'En este webinar recorres el proceso completo de producción a partir de una venta en **ERP TSI**, conectando **Comercial**, **Logística** y **Producción** mediante documentos enlazados.

- **Comercial › Cotizaciones**: registra cliente, moneda y producto terminado; guarda, visa y marca la cotización como aprobada por el cliente.
- **Comercial › Órdenes de pedido**: hereda la cotización con **Doc. Padre**, ingresa costos si controlas margen de utilidad, guarda, visa y aprueba por créditos.
- **Producción › Órdenes de producción**: jala el pedido con **Doc. Padre**, carga la receta en **Materiales** con **Importar materiales** (o manualmente), revisa stock, guarda y visa.
- **Logística › Orden de compra** y **Guía interna**: compra los componentes faltantes, visa y aprueba la orden, y registra el ingreso al almacén desde **Doc. Padre** enviándolo al kardex.
- **Producción › Guías internas** (salidas): descarga insumos con **Importar materiales** y suma trabajos tercerizados con motivo **SERVICIOS**; envía al kardex y consulta **MOVIMIENTOS POR ORDEN DE PRODUCCIÓN**.
- **Producción › Guías internas** (ingresos): registra el ingreso del producto terminado con motivo **PRODUCCION** desde **Doc. Padre** y envíalo al kardex.
- **Comercial › Guías de remisión** y **Comprobantes de venta**: emite guías electrónicas (parciales o totales) desde el pedido y agrúpalas con **Doc. Padre** en una **FACTURA ELECTRONICA** para **SUNAT**.

**Consejo:** Envía siempre las guías internas al kardex para evitar bloqueos de stock, y remite tus guías de remisión y facturas a SUNAT al momento de emitirlas para prevenir retrasos si el servicio falla.',
  update_at = now()
WHERE id_company = 0 AND id_class = 909 AND id_video = 'zbg2CRqjivg';

-- h0-_7XefN5Y · Reportes, Liquidación y Soporte
UPDATE public.tbl_class SET description = 'Aprende a asignar costos mensuales en Soporte, liquidar o habilitar órdenes de producción en TSI Oracle y emitir el reporte de movimientos con el detalle de costos por ítem.',
  markdown_content = 'En el cierre del módulo de **Producción** de **TSI Oracle**, revisarás cómo prorratear los costos mensuales, concluir órdenes de producción y emitir su reporte de movimientos.

- **Soporte › Cálculo de producción**: En **Asignar costo por Orden de producción**, indica **Año**, **Mes**, **Motivo**, **Total de mano de obra (S/)** y **Total de gasto de fabricación (S/)**, y haz clic en **Ejecutar** para prorratearlos en el periodo.
- **Liquidación › Órdenes de producción**: Filtra por **Documento**, **Interlocutor comercial** o **Serie - Nro**, presiona **Buscar** y usa **Liquidar** para cerrar los ítems de la orden o **Habilitar** para revertirlo.
- **Acceso desde Órdenes de producción**: En **Consulta de orden de producción**, abre el menú del documento y selecciona **Liquidar** para acceder directamente a la misma ventana de cierre.
- **Reportes › Ingresos y salidas por orden de producción**: Filtra por **Tipo** (**Salidas/Devoluciones** o **Ingresos**), **Motivos**, **Interlocutor comercial**, **Tipo de inventario** y **Artículo**; elige **Rango de fechas** u **Ord. Producción** y presiona **Imprimir** para ver **MOVIMIENTOS POR ORDEN DE PRODUCCIÓN**.

**Consejo:** Ingresa los montos en **Soporte** una vez al mes antes de revisar los reportes para que los costos prorrateados aparezcan en tus órdenes.

Has completado todas las clases de Gestión de Producción; ya puedes rendir el examen del curso.',
  update_at = now()
WHERE id_company = 0 AND id_class = 910 AND id_video = 'h0-_7XefN5Y';

-- MAvawJrJTkA · Gestión de solicitudes de vacaciones, licencias y permisos en TSI
UPDATE public.tbl_class SET description = 'Aprende a registrar solicitudes de vacaciones en el módulo Gestión de Solicitudes de TSI, validando saldos, aprobador inmediato, auditoría y detalle por aniversario.',
  markdown_content = 'En el módulo **Gestión de Solicitudes** de TSI centralizas el control de vacaciones, licencias y permisos sin usar hojas de cálculo. Aquí verás cómo registrar una solicitud, validar el saldo y revisar el historial por aniversario.

- En el menú **Solicitudes** accedes a **Vacaciones**, **Licencias**, **Permisos**, **Mis pendientes de aprobación**, **Calendario de ausencias** y **Saldo de vacaciones**, además de **+ Nuevo**, **Buscar** y filtros por situación, fecha o trabajador.
- En **Nueva solicitud de vacaciones**, indica **Concepto** y **Motivo**, y marca un día en el calendario o usa **7 días**, **8 días**, **15 días** o **30 días** para llenar **Fechas** en un clic.
- Antes de guardar, ves los días **Pendientes**, **Truncos**, **Programados** y **Disponible** y el saldo restante; si la solicitud excede el saldo, el sistema muestra una alerta y bloquea **Guardar**.
- El campo **Aprobador** (jefe inmediato) se completa solo y, al desplegar cada registro, ves su estado y **Datos de auditoría** con quién lo creó y cuándo.
- En **Saldo de vacaciones** revisas **Generados**, **Gozados** y **Pendiente** de todo el personal, y en la ficha del trabajador ves **Aniversarios**, **Consumo Histórico** y **Consumo ERP**.

**Consejo:** Revisa siempre el saldo disponible del trabajador antes de definir los días de la solicitud para evitar bloqueos al intentar guardarla.',
  update_at = now()
WHERE id_company = 0 AND id_class >= 1000 AND id_video = 'MAvawJrJTkA' AND id_video = 'MAvawJrJTkA';

-- 0fDF0BGTjjw · Nuevo módulo TSI Analytics: acceso y reportes principales
UPDATE public.tbl_class SET description = 'Conoce cómo ingresar al módulo TSI Analytics con tus credenciales de TSI Oracle y explora sus reportes preconfigurados. Revisa el dashboard de ventas, rankings comerciales y el análisis de cotizaciones.',
  markdown_content = 'El módulo **TSI Analytics** reúne los datos de **TSI Oracle** en reportes listos, evitando el trabajo manual en Excel o Power BI. Se incluye sin costo adicional y su acceso se controla por permisos.

- En la página principal, entra a **Productos** y selecciona **Analytics** para abrir el portal.
- Inicia sesión con tus credenciales del ERP, elige la sede en **Seleccionar sucursal** (como **PRINCIPAL**) y pulsa **Continuar**.
- En **Accesos rápidos**, usa **Explorar** para abrir módulos como **Cubo de ventas**, **Costos y Rentabilidad**, **Cobranza de Ventas**, **Cotizaciones**, **Contabilidad**, **Órdenes de compra**, **Inventarios**, **Cuentas por pagar**, **Administración de licencias** y **Configuración**.
- En el **Dashboard de ventas**, revisa la **Evolución de ventas** por **Mes** o **Trimestre** (**Venta bruta**, **Devoluciones**, **Venta neta** y **Meta**), la **Composición de ventas** y las **Ventas por sucursal**.
- Consulta **Ranking clientes**, **Ranking artículos** y **Ranking de vendedores** para ver qué productos se venden más, quiénes son tus principales clientes y qué vendedores destacan.
- En **Cotizaciones**, analiza la **Evolución de cotizaciones**, el **Embudo conversión**, las **Cotizaciones pendientes por antigüedad** y las **Cotizaciones por situación** para seguir qué oportunidades pasan a pedido.

**Consejo:** Configura los permisos de acceso por usuario y utiliza estos reportes listos para dedicar más tiempo a analizar tus datos y tomar decisiones.',
  update_at = now()
WHERE id_company = 0 AND id_class >= 1000 AND id_video = '0fDF0BGTjjw' AND id_video = '0fDF0BGTjjw';

-- jSotWQvhQJA · Control de Asistencia: Preferencias y configuraciones
UPDATE public.tbl_class SET description = 'Aprende a configurar tus preferencias de usuario, enrolar tu rostro con datos biométricos y registrar una ubicación remota en el módulo Control de Asistencia de ERP TSI Suite.',
  markdown_content = 'Configura tus preferencias de usuario, enrola tu rostro y registra una ubicación remota en Control de Asistencia de **ERP TSI Suite**.

- Toca el ícono de engranaje junto a **F2** para abrir **Preferencias** y recorre el tutorial (**Vincule su personal**, **Marcación automática**, **Ingreso inicial** y **Guarde los cambios**) hasta **Entendido**.
- En **CÓDIGO DE PERSONAL**, busca tu nombre en **Personal** (**Búsqueda de personal**) o digita tu código; ajusta **Marcación automática**, elige **Marcación** con cámara automática en **INGRESO INICIAL** y pulsa **Guardar**.
- Abre el menú izquierdo e ingresa a **Personal** para abrir tu ficha (un administrador ve la lista completa de trabajadores).
- Pulsa **Enrolar rostro**, acepta la autorización biométrica (**Ley 29733**), toca **Continuar a las fotos**, permite la cámara y presiona **Empezar captura** moviendo despacio la cabeza hasta completar las 12 fotos.
- En **Ubicaciones**, toca **+ Nuevo**, entra a **Google Maps** y **Abrir Google Maps**, coloca un pin en tu domicilio y copia solo las coordenadas numéricas (no el enlace).
- Pega el valor en **Link o coordenadas**, confirma **Coordenadas detectadas**, pulsa **Continuar**, llena **Nombre**, **Dirección** y **Radio (m)** (10 a 50 m recomendados) y presiona **Guardar** (quedará **Pendiente**).

**Consejo:** Reintenta con calma si la luz o cámara dificultan el enrolamiento, y usa Google Maps para obtener coordenadas exactas en lugar del mapa integrado.',
  update_at = now()
WHERE id_company = 0 AND id_class >= 1000 AND id_video = 'jSotWQvhQJA' AND id_video = 'jSotWQvhQJA';

-- ygMRIi37kmw · Marcación de asistencia en Control de asistencia TSI
UPDATE public.tbl_class SET description = 'Aprende a registrar tu ingreso o salida en la aplicación Control de asistencia TSI de ERP TSI Suite, desde la selección de sucursal y autenticación facial hasta la verificación del registro en la sección Asistencia.',
  markdown_content = 'En este tutorial aprenderás a registrar tu asistencia desde la aplicación **Control de asistencia TSI** de **ERP TSI Suite**. Verás cómo elegir tu sucursal, validar tu identidad y verificar que la marcación quede guardada.

- Al ingresar a la aplicación, en **Seleccionar sucursal**, elige tu sucursal y presiona **Continuar**.
- En la pantalla principal verás habilitada por defecto la **Autenticación facial**, junto con la opción de **Documento de identidad** (DNI, CE o RUC) y el selector de cámara.
- En el apartado **¿Qué vas a marcar?**, revisa la opción **Entrada** o **Salida** sugerida según tu turno.
- Ubica tu rostro frente a la cámara hasta que aparezca **Foto tomada** junto con tus datos, turno, motivo y ubicación.
- Al tener desactivada la marcación automática, pulsa **Marcar entrada** y espera la barra de confirmación **Éxito**; si está habilitada desde el módulo web de **TSI Suite**, el registro se guarda al instante.
- Abre el menú y entra a **Asistencia**, donde puedes usar los filtros **Fecha inicio**, **Fecha fin**, **Motivo** o **Trabajador** para corroborar el tipo, sucursal, fecha y hora de tu registro.

**Consejo:** Revisa siempre la barra de confirmación **Éxito** al marcar y comprueba tu registro en la sección **Asistencia** para asegurar que quedó guardado.',
  update_at = now()
WHERE id_company = 0 AND id_class >= 1000 AND id_video = 'ygMRIi37kmw' AND id_video = 'ygMRIi37kmw';

-- wvB-2Cnsbh0 · Instalar acceso directo de Control de Asistencia TSI en tu celular
UPDATE public.tbl_class SET description = 'Aprende a instalar el módulo Control de asistencia de ERP TSI Suite como acceso directo en tu celular desde Google Chrome, guardar tu RUC y usuario por defecto e iniciar sesión más rápido.',
  markdown_content = 'En este tutorial aprenderás a instalar tu módulo favorito de **ERP TSI Suite** como un acceso directo en tu celular, usando como ejemplo **Control de asistencia**, para ingresar más rápido todos los días.

- Abre **Google Chrome** en tu celular, busca **Grupo TSI**, ingresa al portal web y selecciona el módulo **Control de asistencia**.
- En la pantalla **Bienvenido de vuelta**, completa únicamente los campos **RUC** y **Usuario** antes de realizar la instalación para que queden guardados por defecto.
- Presiona el botón **Instalar app** en la parte inferior izquierda, selecciona **Instalar ahora** en la ventana **Instalar Control de asistencia TSI** y confirma tocando **Instalar**.
- Abre la aplicación instalada desde tu celular; verás que los campos **RUC** y **Usuario** ya aparecen cargados, por lo que solo debes escribir tu **Contraseña** y presionar **Ingresar**.
- Si cierras sesión y vuelves a entrar, toca el campo **RUC** para desplegar el listado **CUENTAS RECIENTES**, selecciona tu sesión reciente, ingresa tu **Contraseña** y presiona **Ingresar**.

**Consejo:** Completa tu **RUC** y **Usuario** antes de presionar **Instalar app** para que ambos datos queden guardados automáticamente cada vez que abras el acceso directo.',
  update_at = now()
WHERE id_company = 0 AND id_class >= 1000 AND id_video = 'wvB-2Cnsbh0' AND id_video = 'wvB-2Cnsbh0';

-- Ugu9wGAGLLo · Control de Asistencia con autenticación facial en TSI Suite
UPDATE public.tbl_class SET description = 'Conoce el módulo de Control de Asistencia de TSI Suite para configurar sedes, radios de marcación y permisos por rol, y registrar ingresos, descansos y salidas desde la app con reconocimiento facial.',
  markdown_content = 'El módulo de **Control de Asistencia** de **TSI Suite** integra la configuración web de horarios, turnos y sedes con la marcación móvil del equipo. Desde la aplicación, cada colaborador registra su jornada mediante reconocimiento facial y validación de ubicación.

- En el panel **Control de asistencia** visualizas las secciones **Home**, **Marcación** (rápida, automática o manual), **Asistencia**, **Personal** y **Reportes**.
- Desde la web configuras horarios, turnos, sucursales y ubicaciones remotas, definiendo la zona en el mapa y el **Radio de marcación** exacto en metros.
- En **Acceso por rol** asignas los permisos por usuario: **Personal** para marcar asistencia y **Supervisor** para consultar registros.
- Desde el celular, el colaborador registra su **Ingreso**, **Descanso** o **Salida** (con botones de **Entrada** y **Salida**, o en modo automático).
- Cada registro solicita **Autenticación facial** y validación de ubicación hasta confirmar el mensaje de persona detectada.
- Al finalizar, se genera el registro al instante con los campos **TURNO**, **MOTIVO**, **TIPO**, **SUCURSAL** y la confirmación con fecha y hora.

**Consejo:** Configura el **Radio de marcación** de tus sedes o ubicaciones remotas y revisa los permisos en **Acceso por rol** para asegurar registros válidos desde el inicio.',
  update_at = now()
WHERE id_company = 0 AND id_class >= 1000 AND id_video = 'Ugu9wGAGLLo' AND id_video = 'Ugu9wGAGLLo';

-- rJNmVMhbmEc · Factoring y letras: introducción y configuración previa
UPDATE public.tbl_class SET description = 'Conoce qué son el factoring y las letras de cambio, y revisa las operaciones, cuentas contables y clases necesarias en ERP TSI Suite antes de registrar una planilla de cobranza.',
  markdown_content = 'En **ERP TSI Suite** conocerás las definiciones básicas de factoring y letras de cambio, junto con las configuraciones contables previas necesarias en el sistema antes de registrar una planilla de cobranza.

- Ingresa a **Contabilidad**, selecciona **Configuración** y abre **Operaciones** (en **Config. de contabilidad**) para revisar las operaciones bancarias o crear una con **+ Nuevo**.
- Abre la operación bancaria correspondiente (como **FACTORING FACTURAS SCOTIABANK**) en la pestaña **Modificar operación** y verifica **Cuenta contable** y **Cuenta CtaCte**, obligatorios para el registro.
- Configura las cuentas del proceso según tu plan contable: **Cuenta descuento**, **Cuenta envío** (que debe coincidir con la de descuento), **Cuenta orden D1**, **Cuenta garantía** y **Cuenta cobranza**.
- Vuelve a **Operaciones** y comprueba que exista una operación para comisiones, intereses o descuentos (en el ejemplo, **DESCUENTOS CONCEDIDOS DOLARES**) con sus cuentas contables asignadas.
- En esa operación, abre la pestaña **Clases** y activa con **+ Nuevo** o revisa en **Modificar clase** la clase **2 - Planilla de cobranza** con sus campos **Decimal**, **Entero**, **Cadena**, **Caracter** y **Fecha** antes de pulsar **Guardar**.

**Consejo:** Asegúrate de que **Cuenta descuento** y **Cuenta envío** utilicen la misma cuenta contable y adapta todas las cuentas de tus operaciones al plan de cuentas de tu empresa.',
  update_at = now()
WHERE id_company = 0 AND id_class >= 1000 AND id_video = 'rJNmVMhbmEc' AND id_video = 'rJNmVMhbmEc';

-- 9DZOGaMlNqU · Factoring en Cuentas por cobrar: proceso regular de planillas
UPDATE public.tbl_class SET description = 'Aprende el flujo regular de factoring en Cuentas por cobrar: envío de facturas al banco, registro de planilla de ingreso con depósito y comisión, y cancelación final del descuento.',
  markdown_content = 'En el módulo de **Cuentas por cobrar** de **TSI** puedes gestionar el flujo regular de factoring cuando el banco acepta las facturas enviadas. El proceso abarca el envío al banco, el registro del abono bancario y la cancelación final.

- Entra a **Cuentas por cobrar** > **Consulta** > **Documentos** para ubicar al cliente y revisar las facturas en estado **Cartera**.
- Ve a **Planilla** > **Planilla bancos** > **Envió de documentos al banco**, pulsa **+ Nuevo** y completa **Día**, **Moneda**, **Concepto**, **Operación** y **Tipo de envío** en **DESCUENTO**.
- Agrega las facturas con **+ Nuevo** o **Carga rápida** (**T.Documento** y **Comprobante**), pulsa **+ Adicionar**, **Guardar** y **Contabilizar**; el documento pasará a **Descuento**.
- Abre **Planilla de ingreso a banco**, pulsa **+ Nuevo**, carga las facturas y usa **Calcular** para referenciar los importes.
- En **Depósito**, usa **+ Depósito** para registrar el abono neto del banco y otra línea por la comisión o descuento para cuadrar la planilla; luego pulsa **Guardar** y **Contabilizar**.
- Ingresa a **Planilla de cancelación de descuento**, crea la planilla, carga los documentos, guarda, contabiliza y revisa **IMPRESIÓN DE ASIENTO CONTABILIZADO**.

**Consejo:** Usa **Carga rápida** cuando ya tengas el número de comprobante y recuerda que una factura pasada a descuento queda marcada en planilla y no puede usarse en otra cobranza.',
  update_at = now()
WHERE id_company = 0 AND id_class >= 1000 AND id_video = '9DZOGaMlNqU' AND id_video = '9DZOGaMlNqU';

-- JCtO2a0Rn7A · Anulación de facturas y comunicación de baja en Declaraciones y Tributos
UPDATE public.tbl_class SET description = 'Aprende a anular una factura aceptada por SUNAT desde ERP TSI, generar y enviar su comunicación de baja en Declaraciones y Tributos TSI, y actualizar el CDR hasta confirmar el estado Dado de baja.',
  markdown_content = 'En este video aprenderás a anular una factura aceptada por SUNAT en **ERP TSI**, desde su anulación interna hasta la comunicación de baja en **Declaraciones y Tributos TSI**.

- En **Comercial** > **Factura / Boleta** > **Consulta de Factura / Boleta**, ubica la factura en **Estado F.E.** **Aceptado**, abre sus opciones y haz clic en **Anular**.
- En **Confirmar acción**, escribe en **Ingresar motivo...** y pulsa **Aceptar**; pasará a **Situación** **Anulada** y **Estado F.E.** **Pendiente por comunicación de baja**.
- Abre **Declaraciones y tributos** para entrar a **Declaraciones y Tributos TSI** y ve a **Procesos SUNAT** > **Comunicación de baja** > **Generación**.
- En **Comunicación de baja de comprobantes**, elige **Documento** (**1 - Factura**), coloca la **Fecha de emisión**, pulsa **Buscar**, marca la factura y haz clic en **Generar**.
- En **Envío a SUNAT**, pulsa **Buscar**, ubica el registro **A - No enviado**, revisa **Ver detalle** si es necesario y elige **Enviar a SUNAT**.
- En **Actualización de CDR**, pulsa **Buscar**, abre el menú de la fila y selecciona **Actualizar CDR** para pasar a **F - Aceptado**.
- Vuelve a **Consulta de Factura / Boleta** y verifica el **Estado F.E.** **Dado de baja**.

**Consejo:** Si la factura nunca se envió a SUNAT o fue rechazada, no requiere comunicación de baja; de lo contrario, envíala en un máximo de 7 días calendario desde la fecha de emisión.',
  update_at = now()
WHERE id_company = 0 AND id_class >= 1000 AND id_video = 'JCtO2a0Rn7A' AND id_video = 'JCtO2a0Rn7A';

-- qp_F412UXTQ · Anulación de boletas mediante resumen diario | Declaraciones y tributos
UPDATE public.tbl_class SET description = 'Aprende a anular boletas de venta aceptadas por SUNAT en ERP TSI Suite, desde la anulación en Comercial hasta la generación, envío y actualización de CDR del resumen diario.',
  markdown_content = 'En este tutorial aprenderás a anular una boleta de venta aceptada por SUNAT en **ERP TSI Suite**. A diferencia de las facturas, las boletas requieren gestionar un resumen diario en **Declaraciones y Tributos TSI**.

- Entra a **Comercial** > **Factura / Boleta**, filtra por fecha y tipo de documento **Boleta**, y pulsa **Buscar**.
- Ubica la boleta en estado **Aceptado**, abre su menú, elige **Anular**, escribe el motivo en **Confirmar acción** y pulsa **Aceptar**.
- Comprueba en **Consulta de Factura / Boleta** que la **Situación** pase a **Anulada** y el **Estado F.E** a **Pendiente de resumen por anulación**.
- Ve a **Declaraciones y tributos** > **Procesos SUNAT** > **Resumen diario** > **Generación**, elige **3 - BOLETA** y la **Fecha de emisión**, pulsa **Buscar**, marca la boleta y haz clic en **Generar**.
- Entra a **Envío a SUNAT**, pulsa **Buscar**, ubica el registro en estado **A - No enviado** y elige **Enviar a SUNAT** en su menú.
- Abre **Actualización de CDR**, pulsa **Buscar** y selecciona **Actualizar CDR** en el menú del resumen hasta obtener el estado **F - Aceptada**.
- Vuelve a **Consulta de Factura / Boleta** para confirmar que la boleta figure con el **Estado F.E** **Dado baja sunat**.

**Consejo:** Si la boleta no fue enviada a SUNAT o fue rechazada, el proceso termina al anularla en Comercial; además, el envío de resúmenes diarios a SUNAT tiene un plazo máximo de 7 días.',
  update_at = now()
WHERE id_company = 0 AND id_class >= 1000 AND id_video = 'qp_F412UXTQ' AND id_video = 'qp_F412UXTQ';

-- zOm6B9IPzQ4 · Desbloquear documentos en ERP TSI Suite | Comercial
UPDATE public.tbl_class SET description = 'Aprende a liberar documentos bloqueados en el módulo Comercial de ERP TSI Suite desde Desbloqueo de documentos, evitando registros duplicados y retomando tu operación.',
  markdown_content = 'Cuando tomas un documento padre (como una cotización o una orden de pedido) para generar un comprobante en **ERP TSI Suite** y aparece el aviso **Algo salió mal**, el sistema indica el número de documento, el usuario en uso y la fecha y hora del bloqueo. Aquí verás cómo liberar el registro sin generar duplicados.

- Revisa el mensaje **Algo salió mal**: aparece cuando otro usuario trabaja en el documento o si cerraste la pestaña sin usar **Atrás**; valida que el usuario indicado no siga operando antes de desbloquear.
- Haz clic en **Movimientos** en la barra superior derecha de **ERP TSI** y elige **Desbloqueo de documentos**.
- En **Desbloqueo documentos**, filtra por fecha (**Desde** y **Hasta**), selecciona el **Tipo de documento** (por ejemplo, **COTIZACIÓN**) y pulsa **Buscar**.
- Ubica el registro por su **Número**, **Numint** y la columna **Bloqueado por**, marca su casilla y haz clic en el botón verde **Desbloquear**.
- En **Confirmar acción**, comprueba el **Numint** mostrado y pulsa **Aceptar** para completar el desbloqueo irreversible; aparecerá el aviso **Éxito**.
- Vuelve a tu operación en **Factura / Boleta**, abre **Doc. Padre** y selecciona el documento liberado para continuar.

**Consejo:** Sal siempre de los formularios usando el botón **Atrás** antes de cerrar la pestaña o ventana del navegador para evitar futuros bloqueos.',
  update_at = now()
WHERE id_company = 0 AND id_class >= 1000 AND id_video = 'zOm6B9IPzQ4' AND id_video = 'zOm6B9IPzQ4';

-- ooAAolllTc8 · Carga Masiva de Recibos por Honorarios con TXT de SUNAT
UPDATE public.tbl_class SET description = 'Aprende a importar recibos por honorarios en ERP TSI Suite usando el archivo TXT de SUNAT. Verás cómo cargar el libro 15, validar cuentas de gasto y centros de costo, y contabilizar los comprobantes.',
  markdown_content = 'En este video aprenderás a registrar recibos por honorarios de forma masiva en **ERP TSI Suite** mediante la importación del archivo TXT descargado desde **SUNAT**.

- Descarga el archivo TXT desde **SUNAT** en **SEE - SOL**, **Recibo por Honorarios Electrónicos**.
- En **ERP TSI Suite**, ve a **Contabilidad**, **Registro de compras**, **Contabilizar documento**.
- En **Libro**, elige **15-HONORARIOS PROFESIONALES**, indica **Período** y **Mes**, y pulsa **Buscar**.
- Haz clic en **Documentos pendientes** y en **Importar** para cargar el TXT; verifica el reporte de importación.
- En **Documentos Pendientes**, asigna **Cta.Gasto** y **Cta.C.Costo** (y **Sub.C.Costo** o **Proyecto** si aplica).
- Pulsa **Validar** (los errores se marcan en rojo en **Errores del documento**); corrige, selecciona y haz clic en **Guardar**.
- Cierra la ventana y pulsa **Buscar** para ver los recibos **En proceso**; usa **Modificar** para revisar o **Contabilizar** directo.
- En **Contabilización de comprobantes de compras**, presiona **Calcular** para confirmar el cuadre y finaliza en **Contabilizar**.

**Consejo:** Antes de importar el TXT, ingresa el libro, período y mes y pulsa **Buscar** para verificar que no existan registros previos.',
  update_at = now()
WHERE id_company = 0 AND id_class >= 1000 AND id_video = 'ooAAolllTc8' AND id_video = 'ooAAolllTc8';

-- D1G1Kp8v-XY · Panel de control - Parte 1: datos, contraseña, firma y foto
UPDATE public.tbl_class SET description = 'Aprende a acceder al Panel de control de ERP TSI Suite para actualizar tus datos de usuario, cambiar tu clave de acceso y configurar tu firma digital y foto de perfil.',
  markdown_content = 'En **ERP TSI Suite** (mostrado en pantalla como **ERP TSI**), el **Panel de control** centraliza la configuración de tu perfil. Desde esta ventana actualizas tus datos personales, tu clave de acceso, tu firma digital y tu foto.

- En la esquina superior derecha, haz clic en tu icono o foto de perfil y selecciona **Panel de control**.
- En la pestaña **Datos generales**, revisa **INFORMACIÓN DEL USUARIO** para actualizar **Nombre y apellido**, **Puesto** o **Correo**.
- En **CLAVE DE ACCESO**, activa **Modificar clave** y completa **Clave actual**, **Nueva clave** y **Confirmar clave** cumpliendo al menos 8 caracteres, mayúscula, minúscula, número y símbolo; usa el icono del ojo para verificar lo escrito y pulsa **Guardar**.
- En la pestaña **Firma**, selecciona el **Tipo de firma** (como **1 - Logística General**), pulsa **Subir firma** con una imagen JPG de hasta 1 MB y 600 x 400 px recomendados para documentos de logística, y usa **Cambiar firma** o **Eliminar** si necesitas modificarla.
- En la pestaña **Foto**, haz clic en **Subir foto** para cargar una imagen JPG o PNG de hasta 5 MB, que se recorta al centro en 256 x 256 px para mostrarse en el encabezado de los módulos y en el organigrama; luego puedes usar **Cambiar foto** o **Eliminar**.

**Consejo:** Usa una contraseña estrictamente personal, renuévala cada año y verifícala con el icono del ojo antes de guardarla.',
  update_at = now()
WHERE id_company = 0 AND id_class >= 1000 AND id_video = 'D1G1Kp8v-XY' AND id_video = 'D1G1Kp8v-XY';

-- qQTdBrBwaSk · Envío de correos por TSI Alertas
UPDATE public.tbl_class SET description = 'Aprende a programar el envío automático diario de reportes de TSI Reportes mediante Alertas por correo en TSI Suite. Configura el asunto, los destinatarios, el mensaje en HTML y verifica la bandeja de salida genérica.',
  markdown_content = 'En este video aprenderás a configurar el envío automático diario de reportes en **TSI Suite** mediante la herramienta **Alertas por correo**. Con esta función podrás programar la entrega de reportes específicos hacia los usuarios designados.

- Ingresa al módulo **Herramientas** y abre **TSI Reportes** para ubicar el código o descripción del reporte que necesitas enviar, como el reporte **1552 - PRODUCTOS POR VENCER A 90 DIAS**.
- Entra a **Alertas por correo** para ver los reportes programados que se envían diariamente de 5:00 a 6:00 am y haz clic en **+ Nuevo**.
- En **Nueva alerta por correo**, completa el campo **Asunto** y usa **Buscar reporte** para seleccionar el reporte por su código o descripción.
- Ve a la pestaña **Emails** y utiliza **+ nuevo** para añadir las direcciones de los destinatarios en la columna **Correo**.
- De forma opcional, completa **Cabecera de mensaje (html)** y **Pie de mensaje (html)** guiándote de las etiquetas HTML del recuadro lateral, y presiona **Guardar**.
- Si deseas probar el envío de inmediato sin esperar al horario automático, haz clic en el icono de correo de la alerta registrada, confirma el envío y revisa tu bandeja de entrada.

**Consejo:** Para que el envío funcione con normalidad, asegúrate en **Configuración**, dentro de **Compañía** y la pestaña **Config. correo**, de tener configurado el código **7** (**--- Generico ----**) de la bandeja de salida de tu empresa.',
  update_at = now()
WHERE id_company = 0 AND id_class >= 1000 AND id_video = 'qQTdBrBwaSk' AND id_video = 'qQTdBrBwaSk';

-- vU0oL8qLMoU · TSI Reportes: Configuración de usuarios, grupos y permisos
UPDATE public.tbl_class SET description = 'Aprende a habilitar el catálogo de TSI Reportes en ERP TSI mediante la asignación de usuarios a grupos, el uso de las pestañas de consulta y la restricción de permisos de administración.',
  markdown_content = 'En **ERP TSI**, si un usuario entra a **TSI Reportes** en **Herramientas TSI** y no ve reportes, necesita pertenecer a un grupo con acceso. A continuación se muestra cómo asignar grupos, operar un reporte y limitar permisos.

- Abre **Herramientas TSI** > **TSI Reportes** para verificar si muestra **No hay reportes**.
- Entra a **Configuración TSI** como administrador, despliega **Administración** y selecciona **Grupos** (**Mantenimiento de grupos de usuarios**).
- Crea un grupo con **+ Nuevo** (**Código**, **Descripción**, **Activo**) o abre **GRUPO GENERAL DE USUARIOS** y entra a **Usuarios**.
- Haz clic en **+ Usuario**, marca uno o más usuarios y presiona **Continuar**.
- Actualiza **TSI Reportes** y elige un reporte: en **General** llena los filtros, usa **Exportar** (**Excel**) o **Visualizar**, y consulta **Guía de uso** en la parte superior.
- Revisa las pestañas **Usuario** y **Grupo**, destinadas a usuarios funcionales para dar o quitar acceso a reportes puntuales.
- En **Configuración TSI** > **Administración** > **Usuarios**, edita al usuario, abre **Propiedades**, busca el código **143** (**Administra usuarios y grupos de TSIReportes**), desactiva **Activo** y pulsa **Actualizar**.
- Comprueba en **TSI Reportes** que las pestañas **Usuario** y **Grupo** ya no están visibles.

**Consejo:** Gestiona los permisos desde **Grupo** en lugar de usar excepciones en **Usuario**, así evitas asignar reporte por reporte cada vez que ingresa alguien nuevo.',
  update_at = now()
WHERE id_company = 0 AND id_class >= 1000 AND id_video = 'vU0oL8qLMoU' AND id_video = 'vU0oL8qLMoU';

-- The self-hosted copies (media server) get the same short description
UPDATE public.tbl_media_video m SET description = c.description, update_at = now()
FROM public.tbl_class c
WHERE c.id_company = 0 AND c.id_media_video = m.id_video AND c.description IS NOT NULL
  AND m.description IS DISTINCT FROM c.description;
