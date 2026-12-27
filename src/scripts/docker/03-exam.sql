-- Exam module: per-user attempts and the question bank for exam 1 (course 1).
-- TYPE_QUESTION is stored as the ordinal of TypeQuestionEnum (0 = MULTI_CHOICE).

CREATE TABLE public.tbl_user_exam (
    id_company bigint NOT NULL,
    id_user bigint NOT NULL,
    id_exam bigint NOT NULL,
    attempt integer NOT NULL,
    score integer NOT NULL,
    max_score integer NOT NULL,
    correct_answers integer NOT NULL,
    total_questions integer NOT NULL,
    approved boolean NOT NULL,
    start_at timestamp(6) without time zone,
    finish_at timestamp(6) without time zone,
    create_at timestamp(6) without time zone,
    create_by bigint,
    update_at timestamp(6) without time zone,
    update_by bigint,
    CONSTRAINT tbl_user_exam_pkey PRIMARY KEY (id_company, id_user, id_exam, attempt)
);

INSERT INTO public.tbl_question (id_company, id_question, id_exam, type_question, position, question, alternative1, alternative2, alternative3, alternative4, alternative5, id_answer, answer, score)
VALUES
(0, 1, 1, 0, 1, '¿Qué entidad administra el Sistema Nacional de Pensiones (SNP)?', 'ONP', 'AFP', 'SUNAT', 'EsSalud', 'SUNAFIL', 1, 'ONP', 1),
(0, 2, 1, 0, 2, '¿Cuál es el aporte del empleador a EsSalud sobre la remuneración del trabajador?', '4%', '9%', '10%', '13%', '18%', 2, '9%', 1),
(0, 3, 1, 0, 3, '¿Cuál es la tasa de aporte al Sistema Nacional de Pensiones (ONP)?', '9%', '10%', '11%', '13%', '15%', 4, '13%', 1),
(0, 4, 1, 0, 4, '¿Cuál es el aporte obligatorio al fondo de pensiones en una AFP?', '8%', '9%', '10%', '12%', '13%', 3, '10%', 1),
(0, 5, 1, 0, 5, '¿En qué meses se pagan las gratificaciones legales?', 'Enero y junio', 'Mayo y noviembre', 'Julio y diciembre', 'Abril y octubre', 'Marzo y setiembre', 3, 'Julio y diciembre', 1),
(0, 6, 1, 0, 6, '¿En qué meses se deposita la CTS?', 'Enero y julio', 'Mayo y noviembre', 'Junio y diciembre', 'Febrero y agosto', 'Abril y octubre', 2, 'Mayo y noviembre', 1),
(0, 7, 1, 0, 7, '¿Cuántos días calendario de vacaciones corresponden por cada año completo de servicios?', '15 días', '20 días', '25 días', '30 días', '45 días', 4, '30 días', 1),
(0, 8, 1, 0, 8, 'La asignación familiar equivale al:', '5% de la RMV', '10% de la RMV', '15% de la RMV', '10% del sueldo básico', 'Un sueldo mínimo anual', 2, '10% de la RMV', 1),
(0, 9, 1, 0, 9, '¿Qué sobretasa mínima corresponde a las dos primeras horas extra diarias?', '10%', '15%', '25%', '35%', '50%', 3, '25%', 1),
(0, 10, 1, 0, 10, '¿Qué sobretasa mínima corresponde a partir de la tercera hora extra diaria?', '15%', '25%', '30%', '35%', '50%', 4, '35%', 1),
(0, 11, 1, 0, 11, 'La bonificación extraordinaria que acompaña a la gratificación (Ley 29351) equivale al aporte que se hubiera hecho a:', 'ONP', 'AFP', 'EsSalud', 'CTS', 'SCTR', 3, 'EsSalud', 1),
(0, 12, 1, 0, 12, '¿Qué impuesto se retiene mensualmente sobre las remuneraciones del trabajador dependiente?', 'Renta de cuarta categoría', 'Renta de quinta categoría', 'IGV', 'ITF', 'Renta de tercera categoría', 2, 'Renta de quinta categoría', 1),
(0, 13, 1, 0, 13, '¿Qué formulario virtual se usa para declarar la planilla electrónica ante SUNAT?', 'PDT 621', 'PLAME', 'Formulario 1662', 'PDT 601 antiguo', 'Formulario 710', 2, 'PLAME', 1),
(0, 14, 1, 0, 14, '¿En qué registro se da de alta a un trabajador al inicio de la relación laboral?', 'RUC', 'T-Registro', 'SIAF', 'RNP', 'SUNARP', 2, 'T-Registro', 1),
(0, 15, 1, 0, 15, '¿Cuál es el plazo máximo para pagar la liquidación de beneficios sociales tras el cese?', '24 horas', '48 horas', '5 días hábiles', '15 días', '30 días', 2, '48 horas', 1),
(0, 16, 1, 0, 16, 'Antes de procesar la planilla en el ERP, ¿qué se debe tener configurado?', 'Solo el logo de la empresa', 'Periodos, conceptos remunerativos y datos del personal', 'Únicamente la cuenta bancaria', 'El inventario de almacén', 'Los precios de venta', 2, 'Periodos, conceptos remunerativos y datos del personal', 1),
(0, 17, 1, 0, 17, '¿Qué documento se entrega al trabajador detallando sus ingresos, descuentos y aportes del mes?', 'Factura', 'Boleta de pago', 'Guía de remisión', 'Nota de crédito', 'Recibo por honorarios', 2, 'Boleta de pago', 1),
(0, 18, 1, 0, 18, 'Un concepto remunerativo es aquel que:', 'Nunca se paga en dinero', 'Es de libre disposición y retribuye el servicio prestado', 'Solo se paga al cese', 'Es un préstamo de la empresa', 'No forma parte de la boleta', 2, 'Es de libre disposición y retribuye el servicio prestado', 1),
(0, 19, 1, 0, 19, '¿Qué seguro es obligatorio para trabajadores que realizan actividades de alto riesgo?', 'SOAT', 'SCTR', 'Vida Ley opcional', 'Seguro vehicular', 'Seguro de desgravamen', 2, 'SCTR', 1),
(0, 20, 1, 0, 20, 'Al cerrar el periodo de planilla en el ERP, lo correcto es:', 'Borrar los cálculos del mes', 'Validar los cálculos, generar boletas y reportes, y luego cerrar el periodo', 'Cerrar sin revisar', 'Modificar el periodo anterior', 'Eliminar al personal cesado', 2, 'Validar los cálculos, generar boletas y reportes, y luego cerrar el periodo', 1);
