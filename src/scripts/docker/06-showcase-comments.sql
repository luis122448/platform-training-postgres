-- Showcase comments for course 1 (Planilla de Recursos Humanos): invented authors with illustrated avatars.
-- Replaces the old seed comments 1-10; seed range is now 1-99 (05 keeps 101-110). Idempotent: rerunning restores the seed.
-- Dates are relative to the day the script runs (Lima time).

BEGIN;

-- Demo authors (ids 10-20). Not usable for login: the password hash is not a valid BCrypt hash and status is N.
INSERT INTO public.tbl_user (id_company, id_user, username, encode, nivel, secret_code, role, name, last_name, url_photo, email, address, phone, comment, regist_date, expire_date, status, create_at) VALUES
(0, 10, 'María Quispe', '!demo-author-no-login', 1, NULL, 'USER', 'María', 'Quispe', '/assets/images/platform/users/maria-quispe.svg', '', '', '', 'Analista de planillas', NULL, NULL, 'N', now()),
(0, 11, 'Carlos Rojas', '!demo-author-no-login', 1, NULL, 'USER', 'Carlos', 'Rojas', '/assets/images/platform/users/carlos-rojas.svg', '', '', '', 'Contador general', NULL, NULL, 'N', now()),
(0, 12, 'Lucía Huamán', '!demo-author-no-login', 1, NULL, 'USER', 'Lucía', 'Huamán', '/assets/images/platform/users/lucia-huaman.svg', '', '', '', 'Asistente de RR HH', NULL, NULL, 'N', now()),
(0, 13, 'Jorge Castillo', '!demo-author-no-login', 1, NULL, 'USER', 'Jorge', 'Castillo', '/assets/images/platform/users/jorge-castillo.svg', '', '', '', 'Jefe de RR HH', NULL, NULL, 'N', now()),
(0, 14, 'Rosa Mamani', '!demo-author-no-login', 1, NULL, 'USER', 'Rosa', 'Mamani', '/assets/images/platform/users/rosa-mamani.svg', '', '', '', 'Analista de compensaciones', NULL, NULL, 'N', now()),
(0, 15, 'Diego Vargas', '!demo-author-no-login', 1, NULL, 'USER', 'Diego', 'Vargas', '/assets/images/platform/users/diego-vargas.svg', '', '', '', 'Asistente contable', NULL, NULL, 'N', now()),
(0, 16, 'Ana Flores', '!demo-author-no-login', 1, NULL, 'USER', 'Ana', 'Flores', '/assets/images/platform/users/ana-flores.svg', '', '', '', 'Supervisora de nóminas', NULL, NULL, 'N', now()),
(0, 17, 'Luis Chávez', '!demo-author-no-login', 1, NULL, 'USER', 'Luis', 'Chávez', '/assets/images/platform/users/luis-chavez.svg', '', '', '', 'Administrador', NULL, NULL, 'N', now()),
(0, 18, 'Karen Gutiérrez', '!demo-author-no-login', 1, NULL, 'USER', 'Karen', 'Gutiérrez', '/assets/images/platform/users/karen-gutierrez.svg', '', '', '', 'Practicante de RR HH', NULL, NULL, 'N', now()),
(0, 19, 'Pedro Ramírez', '!demo-author-no-login', 1, NULL, 'USER', 'Pedro', 'Ramírez', '/assets/images/platform/users/pedro-ramirez.svg', '', '', '', 'Gerente de administración', NULL, NULL, 'N', now()),
(0, 20, 'Soporte TSI', '!demo-author-no-login', 1, NULL, 'USER', 'Soporte', 'TSI', '/assets/images/platform/users/soporte-tsi.svg', '', '', '', 'Equipo de soporte TSI', NULL, NULL, 'N', now())
ON CONFLICT (id_company, id_user) DO UPDATE SET username = EXCLUDED.username, encode = EXCLUDED.encode, name = EXCLUDED.name,
    last_name = EXCLUDED.last_name, url_photo = EXCLUDED.url_photo, comment = EXCLUDED.comment, status = EXCLUDED.status, update_at = now();

-- Drop the 1-99 range (votes, user replies to it, then the comments themselves) and insert the new seed.
DELETE FROM public.tbl_comment_vote WHERE id_company = 0 AND id_comment BETWEEN 1 AND 99;
DELETE FROM public.tbl_comment_vote v USING public.tbl_comment c WHERE c.id_company = v.id_company AND c.id_comment = v.id_comment AND c.id_comment_ref BETWEEN 1 AND 99 AND c.id_comment NOT BETWEEN 1 AND 99;
DELETE FROM public.tbl_comment WHERE id_company = 0 AND id_comment_ref BETWEEN 1 AND 99 AND id_comment NOT BETWEEN 1 AND 99;
DELETE FROM public.tbl_comment WHERE id_company = 0 AND id_comment BETWEEN 1 AND 99 AND id_comment_ref IS NOT NULL;
DELETE FROM public.tbl_comment WHERE id_company = 0 AND id_comment BETWEEN 1 AND 99;

INSERT INTO public.tbl_comment (id_company, id_comment, id_class, type_comment, register_user, register_date, like_comment, dislike_comment, markdown_content, id_comment_ref, status, create_at) VALUES
(0, 1, 1, 'CONTRIBUTION', 19, ((now() AT TIME ZONE 'America/Lima')::date - 50 + TIME '09:20' + INTERVAL '0 minutes'), 14, 0, 'Llevamos años haciendo la planilla en Excel. Con este curso por fin nos animamos a migrar 🙌', NULL, 'Y', now()),
(0, 2, 1, 'RESPONSE', 10, ((now() AT TIME ZONE 'America/Lima')::date - 50 + TIME '09:20' + INTERVAL '95 minutes'), 6, 0, 'Nosotros migramos el año pasado y el cierre de mes bajó de 3 días a medio día. Vale la pena.', 1, 'Y', now()),
(0, 3, 1, 'QUEST', 18, ((now() AT TIME ZONE 'America/Lima')::date - 41 + TIME '11:05' + INTERVAL '0 minutes'), 9, 0, '¿El módulo de planilla viene incluido en TSI Comercial o se contrata aparte?', NULL, 'Y', now()),
(0, 4, 1, 'RESPONSE', 20, ((now() AT TIME ZONE 'America/Lima')::date - 41 + TIME '11:05' + INTERVAL '40 minutes'), 7, 0, 'Es un módulo independiente de la suite TSI. Se integra con Contabilidad para generar el asiento de planilla automáticamente. Escríbenos y te mostramos una demo.', 3, 'Y', now()),
(0, 5, 1, 'RESPONSE', 18, ((now() AT TIME ZONE 'America/Lima')::date - 41 + TIME '11:05' + INTERVAL '75 minutes'), 1, 0, '¡Genial, gracias!', 3, 'Y', now()),
(0, 6, 1, 'QUEST', 17, ((now() AT TIME ZONE 'America/Lima')::date - 20 + TIME '16:30' + INTERVAL '0 minutes'), 6, 0, '¿El curso sirve para empresas del régimen MYPE o solo para el régimen general?', NULL, 'Y', now()),
(0, 7, 1, 'RESPONSE', 20, ((now() AT TIME ZONE 'America/Lima')::date - 20 + TIME '16:30' + INTERVAL '55 minutes'), 5, 0, 'Sirve para ambos. En la ficha del trabajador defines su régimen laboral y el sistema aplica los beneficios que correspondan (por ejemplo, en la microempresa no hay gratificaciones ni CTS).', 6, 'Y', now()),
(0, 8, 1, 'CONTRIBUTION', 16, ((now() AT TIME ZONE 'America/Lima')::date - 3 + TIME '10:15' + INTERVAL '0 minutes'), 3, 0, 'Recomiendo ver las clases en orden: la configuración inicial ahorra muchos problemas después en el cálculo.', NULL, 'Y', now()),
(0, 9, 3, 'QUEST', 14, ((now() AT TIME ZONE 'America/Lima')::date - 47 + TIME '08:45' + INTERVAL '0 minutes'), 11, 0, '¿Dónde configuro los **parámetros generales** como la RMV y el % de EsSalud? Este año cambiaron y no sé si se actualizan solos.', NULL, 'Y', now()),
(0, 10, 3, 'RESPONSE', 20, ((now() AT TIME ZONE 'America/Lima')::date - 47 + TIME '08:45' + INTERVAL '50 minutes'), 8, 0, 'En la opción de **parámetros** de la configuración. Los valores se registran por periodo: creas el nuevo valor desde el mes en que rige y los meses anteriores quedan intactos.', 9, 'Y', now()),
(0, 11, 3, 'RESPONSE', 14, ((now() AT TIME ZONE 'America/Lima')::date - 47 + TIME '08:45' + INTERVAL '80 minutes'), 2, 0, 'Perfecto, así no se recalculan las planillas cerradas 👌', 9, 'Y', now()),
(0, 12, 3, 'QUEST', 15, ((now() AT TIME ZONE 'America/Lima')::date - 33 + TIME '15:10' + INTERVAL '0 minutes'), 7, 0, 'Al crear un nuevo **cargo** no me aparece en la ficha del trabajador, ¿me falta algo?', NULL, 'Y', now()),
(0, 13, 3, 'RESPONSE', 20, ((now() AT TIME ZONE 'America/Lima')::date - 33 + TIME '15:10' + INTERVAL '30 minutes'), 4, 0, 'Revisa que el cargo esté en estado activo y vuelve a abrir la ficha; la lista se carga al ingresar.', 12, 'Y', now()),
(0, 14, 3, 'RESPONSE', 15, ((now() AT TIME ZONE 'America/Lima')::date - 33 + TIME '15:10' + INTERVAL '52 minutes'), 1, 0, 'Era eso, lo había dejado inactivo. ¡Gracias!', 12, 'Y', now()),
(0, 15, 3, 'CONTRIBUTION', 13, ((now() AT TIME ZONE 'America/Lima')::date - 15 + TIME '09:00' + INTERVAL '0 minutes'), 9, 0, 'Tip: antes de procesar la primera planilla revisen:

- tipos de planilla (empleados, obreros)
- conceptos de ingresos y descuentos
- régimen pensionario de cada trabajador

Nos evitó varios recálculos.', NULL, 'Y', now()),
(0, 16, 3, 'RESPONSE', 12, ((now() AT TIME ZONE 'America/Lima')::date - 15 + TIME '09:00' + INTERVAL '120 minutes'), 2, 0, 'Súper útil, lo guardo para el onboarding del equipo.', 15, 'Y', now()),
(0, 17, 3, 'QUEST', 18, ((now() AT TIME ZONE 'America/Lima')::date - 4 + TIME '17:40' + INTERVAL '0 minutes'), 2, 0, '¿Puedo tener una planilla de empleados y otra de obreros con periodos distintos (mensual y semanal)?', NULL, 'Y', now()),
(0, 18, 3, 'RESPONSE', 20, ((now() AT TIME ZONE 'America/Lima')::date - 4 + TIME '17:40' + INTERVAL '35 minutes'), 2, 0, 'Sí. Cada tipo de planilla tiene su propia periodicidad, así que puedes procesar obreros semanalmente y empleados mensualmente.', 17, 'Y', now()),
(0, 19, 4, 'QUEST', 11, ((now() AT TIME ZONE 'America/Lima')::date - 38 + TIME '10:20' + INTERVAL '0 minutes'), 10, 0, 'Si un trabajador apoya a dos áreas, ¿puedo distribuir su costo 60/40 entre centros de costo?', NULL, 'Y', now()),
(0, 20, 4, 'RESPONSE', 20, ((now() AT TIME ZONE 'America/Lima')::date - 38 + TIME '10:20' + INTERVAL '45 minutes'), 6, 0, 'Sí, asigna varios centros de costo con su porcentaje en la ficha del trabajador; la suma debe ser 100%. El asiento de planilla reparte el gasto con esos porcentajes.', 19, 'Y', now()),
(0, 21, 4, 'RESPONSE', 11, ((now() AT TIME ZONE 'America/Lima')::date - 38 + TIME '10:20' + INTERVAL '70 minutes'), 2, 0, 'Excelente, eso nos sirve para el reporte de costos por proyecto.', 19, 'Y', now()),
(0, 22, 4, 'CONTRIBUTION', 16, ((now() AT TIME ZONE 'America/Lima')::date - 21 + TIME '12:35' + INTERVAL '0 minutes'), 5, 0, 'Nosotros usamos un centro de costo por obra y nos ayudó un montón a ver el costo real de mano de obra de cada proyecto.', NULL, 'Y', now()),
(0, 23, 4, 'QUEST', 15, ((now() AT TIME ZONE 'America/Lima')::date - 9 + TIME '18:05' + INTERVAL '0 minutes'), 3, 0, 'Si cambio el centro de costo a mitad de mes, ¿afecta la planilla ya procesada?', NULL, 'Y', now()),
(0, 24, 4, 'RESPONSE', 20, ((now() AT TIME ZONE 'America/Lima')::date - 9 + TIME '18:05' + INTERVAL '40 minutes'), 3, 0, 'No, las planillas cerradas conservan la distribución con la que se calcularon. El cambio aplica a partir del siguiente proceso.', 23, 'Y', now()),
(0, 25, 5, 'QUEST', 12, ((now() AT TIME ZONE 'America/Lima')::date - 44 + TIME '09:50' + INTERVAL '0 minutes'), 12, 0, '¿El alta en el **T-Registro** se hace desde el sistema o igual tengo que entrar a SUNAT?', NULL, 'Y', now()),
(0, 26, 5, 'RESPONSE', 20, ((now() AT TIME ZONE 'America/Lima')::date - 44 + TIME '09:50' + INTERVAL '38 minutes'), 9, 0, 'El alta se presenta en SUNAT (T-Registro) y debe hacerse el mismo día en que el trabajador inicia labores. En la ficha del sistema registras los mismos datos para que la PLAME cuadre sin observaciones.', 25, 'Y', now()),
(0, 27, 5, 'RESPONSE', 12, ((now() AT TIME ZONE 'America/Lima')::date - 44 + TIME '09:50' + INTERVAL '60 minutes'), 1, 0, 'Entendido, gracias por la aclaración 🙏', 25, 'Y', now()),
(0, 28, 5, 'QUEST', 17, ((now() AT TIME ZONE 'America/Lima')::date - 27 + TIME '14:15' + INTERVAL '0 minutes'), 8, 0, '¿Qué datos son obligatorios para que un trabajador aparezca en la planilla?', NULL, 'Y', now()),
(0, 29, 5, 'RESPONSE', 20, ((now() AT TIME ZONE 'America/Lima')::date - 27 + TIME '14:15' + INTERVAL '42 minutes'), 6, 0, 'Como mínimo: documento de identidad, fecha de ingreso, tipo de planilla, régimen pensionario (AFP u ONP), remuneración básica y cuenta de abono.', 28, 'Y', now()),
(0, 30, 5, 'CONTRIBUTION', 10, ((now() AT TIME ZONE 'America/Lima')::date - 12 + TIME '11:30' + INTERVAL '0 minutes'), 6, 0, 'Ojo con la **asignación familiar**: es el 10% de la RMV y aplica si el trabajador tiene hijos menores de 18 (o hasta 24 si siguen estudios superiores).', NULL, 'Y', now()),
(0, 31, 5, 'RESPONSE', 14, ((now() AT TIME ZONE 'America/Lima')::date - 12 + TIME '11:30' + INTERVAL '90 minutes'), 3, 0, 'Y recuerden actualizarla cuando sube la RMV 😉', 30, 'Y', now()),
(0, 32, 5, 'QUEST', 19, ((now() AT TIME ZONE 'America/Lima')::date - 2 + TIME '16:20' + INTERVAL '0 minutes'), 1, 0, '¿Se puede adjuntar el contrato escaneado en la ficha del trabajador?', NULL, 'Y', now()),
(0, 33, 6, 'QUEST', 14, ((now() AT TIME ZONE 'America/Lima')::date - 36 + TIME '10:40' + INTERVAL '0 minutes'), 9, 0, 'Si otorgo un préstamo en 6 cuotas, ¿el descuento sale solo en cada planilla?', NULL, 'Y', now()),
(0, 34, 6, 'RESPONSE', 20, ((now() AT TIME ZONE 'America/Lima')::date - 36 + TIME '10:40' + INTERVAL '35 minutes'), 6, 0, 'Sí. Al registrar el préstamo defines el número de cuotas y el mes de inicio; cada proceso de planilla descuenta la cuota pendiente hasta cancelarlo.', 33, 'Y', now()),
(0, 35, 6, 'RESPONSE', 14, ((now() AT TIME ZONE 'America/Lima')::date - 36 + TIME '10:40' + INTERVAL '70 minutes'), 2, 0, '¿Y si el trabajador quiere adelantar el pago?', 33, 'Y', now()),
(0, 36, 6, 'RESPONSE', 20, ((now() AT TIME ZONE 'America/Lima')::date - 36 + TIME '10:40' + INTERVAL '110 minutes'), 4, 0, 'Registra un pago extraordinario en el préstamo y las cuotas restantes se recalculan.', 33, 'Y', now()),
(0, 37, 6, 'CONTRIBUTION', 13, ((now() AT TIME ZONE 'America/Lima')::date - 18 + TIME '08:55' + INTERVAL '0 minutes'), 7, 0, 'Recomendación: tengan siempre la **autorización escrita** del trabajador para descontar el préstamo por planilla. En una fiscalización de SUNAFIL es de lo primero que piden.', NULL, 'Y', now()),
(0, 38, 6, 'QUEST', 18, ((now() AT TIME ZONE 'America/Lima')::date - 6 + TIME '15:30' + INTERVAL '0 minutes'), 2, 0, 'Si el trabajador cesa con cuotas pendientes, ¿se descuentan en la liquidación?', NULL, 'Y', now()),
(0, 39, 6, 'RESPONSE', 20, ((now() AT TIME ZONE 'America/Lima')::date - 6 + TIME '15:30' + INTERVAL '45 minutes'), 2, 0, 'El sistema muestra las cuotas pendientes al calcular la liquidación para que puedas descontarlas, siempre que el trabajador lo haya autorizado por escrito.', 38, 'Y', now()),
(0, 40, 8, 'QUEST', 11, ((now() AT TIME ZONE 'America/Lima')::date - 30 + TIME '09:10' + INTERVAL '0 minutes'), 15, 0, 'Después de procesar, ¿cómo reviso que los descuentos de AFP y ONP estén bien antes de cerrar?', NULL, 'Y', now()),
(0, 41, 8, 'RESPONSE', 20, ((now() AT TIME ZONE 'America/Lima')::date - 30 + TIME '09:10' + INTERVAL '30 minutes'), 9, 0, 'Con el reporte de consistencia: muestra por trabajador la base afecta y el aporte (AFP: 10% + prima + comisión; ONP: 13%). Si algo no cuadra, corrige y reprocesa antes de cerrar.', 40, 'Y', now()),
(0, 42, 8, 'RESPONSE', 11, ((now() AT TIME ZONE 'America/Lima')::date - 30 + TIME '09:10' + INTERVAL '55 minutes'), 1, 0, 'Perfecto, no conocía ese reporte.', 40, 'Y', now()),
(0, 43, 8, 'RESPONSE', 10, ((now() AT TIME ZONE 'America/Lima')::date - 30 + TIME '09:10' + INTERVAL '140 minutes'), 4, 0, 'Tip: compárenlo con el mes anterior; si alguien cambió de AFP salta a la vista.', 40, 'Y', now()),
(0, 44, 8, 'QUEST', 15, ((now() AT TIME ZONE 'America/Lima')::date - 22 + TIME '17:25' + INTERVAL '0 minutes'), 6, 0, '¿Puedo reprocesar la planilla si ya generé las boletas?', NULL, 'Y', now()),
(0, 45, 8, 'RESPONSE', 20, ((now() AT TIME ZONE 'America/Lima')::date - 22 + TIME '17:25' + INTERVAL '40 minutes'), 4, 0, 'Mientras el periodo no esté cerrado, sí. Al reprocesar se regeneran las boletas; por eso conviene enviarlas solo después del cierre.', 44, 'Y', now()),
(0, 46, 8, 'CONTRIBUTION', 16, ((now() AT TIME ZONE 'America/Lima')::date - 13 + TIME '10:05' + INTERVAL '0 minutes'), 8, 0, 'Nuestro checklist de cierre mensual:

1. Ingresar faltas, tardanzas y horas extra
2. Procesar
3. Revisar consistencia
4. Cerrar y emitir boletas
5. Declarar la PLAME

¡Funciona!', NULL, 'Y', now()),
(0, 47, 8, 'RESPONSE', 12, ((now() AT TIME ZONE 'America/Lima')::date - 13 + TIME '10:05' + INTERVAL '85 minutes'), 2, 0, 'Lo adoptamos tal cual, ¡gracias Ana!', 46, 'Y', now()),
(0, 48, 8, 'QUEST', 17, ((now() AT TIME ZONE 'America/Lima')::date - 5 + TIME '12:50' + INTERVAL '0 minutes'), 3, 0, '¿Cuál es el plazo para entregar la boleta de pago al trabajador?', NULL, 'Y', now()),
(0, 49, 8, 'RESPONSE', 20, ((now() AT TIME ZONE 'America/Lima')::date - 5 + TIME '12:50' + INTERVAL '30 minutes'), 3, 0, 'A más tardar el tercer día hábil siguiente a la fecha de pago. También puedes enviarla en forma electrónica.', 48, 'Y', now()),
(0, 50, 8, 'QUEST', 19, ((now() AT TIME ZONE 'America/Lima')::date - 1 + TIME '09:35' + INTERVAL '0 minutes'), 0, 0, 'Me sale la observación "trabajador sin régimen pensionario", ¿cómo la corrijo?', NULL, 'Y', now()),
(0, 51, 9, 'QUEST', 12, ((now() AT TIME ZONE 'America/Lima')::date - 34 + TIME '11:15' + INTERVAL '0 minutes'), 13, 0, '¿Qué conceptos incluye una liquidación de beneficios sociales?', NULL, 'Y', now()),
(0, 52, 9, 'RESPONSE', 20, ((now() AT TIME ZONE 'America/Lima')::date - 34 + TIME '11:15' + INTERVAL '40 minutes'), 10, 0, 'Principalmente:

- **CTS trunca**
- **Vacaciones truncas** (y no gozadas, si las hay)
- **Gratificación trunca** + bonificación extraordinaria
- Remuneración pendiente

Se paga dentro de las **48 horas** del cese.', 51, 'Y', now()),
(0, 53, 9, 'RESPONSE', 12, ((now() AT TIME ZONE 'America/Lima')::date - 34 + TIME '11:15' + INTERVAL '65 minutes'), 1, 0, '¡Clarísimo, gracias!', 51, 'Y', now()),
(0, 54, 9, 'CONTRIBUTION', 14, ((now() AT TIME ZONE 'America/Lima')::date - 19 + TIME '16:00' + INTERVAL '0 minutes'), 7, 0, 'Para la gratificación trunca solo cuentan los **meses completos** del semestre; los días sueltos no suman. Nos pasó con un cese a mitad de mes 😅', NULL, 'Y', now()),
(0, 55, 9, 'RESPONSE', 11, ((now() AT TIME ZONE 'America/Lima')::date - 19 + TIME '16:00' + INTERVAL '60 minutes'), 3, 0, '¿Pasa lo mismo con la CTS trunca?', 54, 'Y', now()),
(0, 56, 9, 'RESPONSE', 20, ((now() AT TIME ZONE 'America/Lima')::date - 19 + TIME '16:00' + INTERVAL '95 minutes'), 5, 0, 'No, en la CTS trunca sí se consideran los días: se calcula por meses y días laborados en el periodo.', 54, 'Y', now()),
(0, 57, 9, 'QUEST', 13, ((now() AT TIME ZONE 'America/Lima')::date - 7 + TIME '10:25' + INTERVAL '0 minutes'), 4, 0, '¿El sistema genera el certificado de trabajo junto con la liquidación?', NULL, 'Y', now()),
(0, 58, 9, 'RESPONSE', 20, ((now() AT TIME ZONE 'America/Lima')::date - 7 + TIME '10:25' + INTERVAL '35 minutes'), 3, 0, 'Sí, al registrar el cese puedes imprimir la liquidación y el certificado de trabajo del trabajador.', 57, 'Y', now()),
(0, 59, 10, 'QUEST', 10, ((now() AT TIME ZONE 'America/Lima')::date - 25 + TIME '09:40' + INTERVAL '0 minutes'), 16, 0, '¿La gratificación está afecta a AFP/ONP y EsSalud?', NULL, 'Y', now()),
(0, 60, 10, 'RESPONSE', 20, ((now() AT TIME ZONE 'America/Lima')::date - 25 + TIME '09:40' + INTERVAL '30 minutes'), 11, 0, 'No. Por la **Ley 30334** no está afecta a aportes (sí a renta de 5ta categoría). En su lugar se paga una **bonificación extraordinaria del 9%** (6.75% si el trabajador está en una EPS).', 59, 'Y', now()),
(0, 61, 10, 'RESPONSE', 10, ((now() AT TIME ZONE 'America/Lima')::date - 25 + TIME '09:40' + INTERVAL '50 minutes'), 2, 0, 'Gracias, justo se lo estaba explicando a mi jefe 😄', 59, 'Y', now()),
(0, 62, 10, 'RESPONSE', 18, ((now() AT TIME ZONE 'America/Lima')::date - 25 + TIME '09:40' + INTERVAL '180 minutes'), 2, 0, 'Esto no lo sabía, súper útil.', 59, 'Y', now()),
(0, 63, 10, 'CONTRIBUTION', 11, ((now() AT TIME ZONE 'America/Lima')::date - 16 + TIME '08:30' + INTERVAL '0 minutes'), 9, 0, 'Recordatorio: la gratificación de **diciembre** se paga hasta el 15. Si alguien ingresó en el semestre, le corresponde proporcional por meses completos.', NULL, 'Y', now()),
(0, 64, 10, 'QUEST', 17, ((now() AT TIME ZONE 'America/Lima')::date - 10 + TIME '15:45' + INTERVAL '0 minutes'), 5, 0, 'Un trabajador ingresó el 10 de agosto, ¿cuánto le toca de gratificación en diciembre?', NULL, 'Y', now()),
(0, 65, 10, 'RESPONSE', 20, ((now() AT TIME ZONE 'America/Lima')::date - 10 + TIME '15:45' + INTERVAL '35 minutes'), 6, 0, 'Cuentan los meses completos: setiembre, octubre, noviembre y diciembre. Le corresponde **4/6** de su remuneración computable más la bonificación del 9%.', 64, 'Y', now()),
(0, 66, 10, 'RESPONSE', 17, ((now() AT TIME ZONE 'America/Lima')::date - 10 + TIME '15:45' + INTERVAL '60 minutes'), 1, 0, 'Clarísimo 👍', 64, 'Y', now()),
(0, 67, 10, 'QUEST', 15, ((now() AT TIME ZONE 'America/Lima')::date - 3 + TIME '11:20' + INTERVAL '0 minutes'), 2, 0, '¿La gratificación se procesa junto con la planilla de diciembre o va aparte?', NULL, 'Y', now()),
(0, 68, 10, 'RESPONSE', 20, ((now() AT TIME ZONE 'America/Lima')::date - 3 + TIME '11:20' + INTERVAL '40 minutes'), 2, 0, 'Va en su propia planilla de gratificación, con boleta y reportes independientes. Luego ambas se declaran en la PLAME del mes.', 67, 'Y', now()),
(0, 69, 11, 'QUEST', 16, ((now() AT TIME ZONE 'America/Lima')::date - 29 + TIME '10:10' + INTERVAL '0 minutes'), 11, 0, '¿Se pueden fraccionar las vacaciones? Un trabajador quiere tomar 3 días ahora y el resto en marzo.', NULL, 'Y', now()),
(0, 70, 11, 'RESPONSE', 20, ((now() AT TIME ZONE 'America/Lima')::date - 29 + TIME '10:10' + INTERVAL '45 minutes'), 7, 0, 'Sí, de común acuerdo y respetando los tramos mínimos del D. Leg. 1405. En el sistema registras cada tramo como un goce independiente.', 69, 'Y', now()),
(0, 71, 11, 'QUEST', 18, ((now() AT TIME ZONE 'America/Lima')::date - 17 + TIME '14:40' + INTERVAL '0 minutes'), 8, 0, '¿Qué pasa si un trabajador no goza sus vacaciones dentro del año siguiente?', NULL, 'Y', now()),
(0, 72, 11, 'RESPONSE', 20, ((now() AT TIME ZONE 'America/Lima')::date - 17 + TIME '14:40' + INTERVAL '40 minutes'), 6, 0, 'Le corresponde una remuneración por el trabajo realizado, otra por el descanso no gozado y una **indemnización** equivalente a una remuneración (la "triple vacacional").', 71, 'Y', now()),
(0, 73, 11, 'CONTRIBUTION', 14, ((now() AT TIME ZONE 'America/Lima')::date - 11 + TIME '09:25' + INTERVAL '0 minutes'), 6, 0, 'Dato: se pueden **vender hasta 15 días** de vacaciones con acuerdo escrito. Los otros 15 sí o sí se gozan.', NULL, 'Y', now()),
(0, 74, 11, 'RESPONSE', 10, ((now() AT TIME ZONE 'America/Lima')::date - 11 + TIME '09:25' + INTERVAL '75 minutes'), 3, 0, 'Y esa compensación sí está afecta a AFP/ONP y EsSalud, ojo con eso.', 73, 'Y', now()),
(0, 75, 11, 'QUEST', 13, ((now() AT TIME ZONE 'America/Lima')::date - 2 + TIME '18:10' + INTERVAL '0 minutes'), 1, 0, '¿El récord vacacional considera las licencias sin goce de haber?', NULL, 'Y', now()),
(0, 76, 13, 'QUEST', 15, ((now() AT TIME ZONE 'America/Lima')::date - 26 + TIME '09:05' + INTERVAL '0 minutes'), 12, 0, '¿Hasta cuándo se pagan los aportes en **AFP NET**?', NULL, 'Y', now()),
(0, 77, 13, 'RESPONSE', 20, ((now() AT TIME ZONE 'America/Lima')::date - 26 + TIME '09:05' + INTERVAL '30 minutes'), 8, 0, 'Dentro de los primeros **5 días hábiles** del mes siguiente. El sistema genera el archivo para cargarlo en AFP NET sin digitar trabajador por trabajador.', 76, 'Y', now()),
(0, 78, 13, 'RESPONSE', 15, ((now() AT TIME ZONE 'America/Lima')::date - 26 + TIME '09:05' + INTERVAL '70 minutes'), 2, 0, 'Nos salvó el cierre, somos 120 trabajadores 😅', 76, 'Y', now()),
(0, 79, 13, 'QUEST', 11, ((now() AT TIME ZONE 'America/Lima')::date - 14 + TIME '16:15' + INTERVAL '0 minutes'), 9, 0, '¿Cómo se calcula la remuneración computable de la CTS?', NULL, 'Y', now()),
(0, 80, 13, 'RESPONSE', 20, ((now() AT TIME ZONE 'America/Lima')::date - 14 + TIME '16:15' + INTERVAL '35 minutes'), 7, 0, 'Remuneración básica + conceptos regulares (como la asignación familiar) + **1/6 de la gratificación** del semestre. Se deposita en mayo y noviembre, dentro de los primeros 15 días.', 79, 'Y', now()),
(0, 81, 13, 'CONTRIBUTION', 12, ((now() AT TIME ZONE 'America/Lima')::date - 8 + TIME '11:45' + INTERVAL '0 minutes'), 5, 0, 'Diferencia rápida que siempre me preguntan:

- **ONP:** 13%
- **AFP:** 10% al fondo + prima de seguro + comisión

La prima y la comisión varían según la AFP.', NULL, 'Y', now()),
(0, 82, 13, 'RESPONSE', 18, ((now() AT TIME ZONE 'America/Lima')::date - 8 + TIME '11:45' + INTERVAL '100 minutes'), 2, 0, 'Justo lo que necesitaba para explicárselo a un trabajador nuevo 🙌', 81, 'Y', now()),
(0, 83, 14, 'QUEST', 13, ((now() AT TIME ZONE 'America/Lima')::date - 24 + TIME '10:30' + INTERVAL '0 minutes'), 10, 0, '¿Puedo crear una fórmula para un bono de productividad que dependa de las ventas del mes?', NULL, 'Y', now()),
(0, 84, 14, 'RESPONSE', 20, ((now() AT TIME ZONE 'America/Lima')::date - 24 + TIME '10:30' + INTERVAL '40 minutes'), 6, 0, 'Sí. Crea un concepto de ingreso y usa una variable en su fórmula, por ejemplo `VENTAS_MES * 0.02`. La variable se carga cada mes antes de procesar.', 83, 'Y', now()),
(0, 85, 14, 'RESPONSE', 13, ((now() AT TIME ZONE 'America/Lima')::date - 24 + TIME '10:30' + INTERVAL '90 minutes'), 3, 0, 'Lo probé y funciona perfecto 👏', 83, 'Y', now()),
(0, 86, 14, 'CONTRIBUTION', 10, ((now() AT TIME ZONE 'America/Lima')::date - 15 + TIME '13:20' + INTERVAL '0 minutes'), 7, 0, 'Tip: antes de modificar una fórmula, dupliquen el concepto y pruébenlo en una planilla de prueba. Así no alteran meses cerrados.', NULL, 'Y', now()),
(0, 87, 14, 'QUEST', 17, ((now() AT TIME ZONE 'America/Lima')::date - 6 + TIME '17:05' + INTERVAL '0 minutes'), 3, 0, '¿Las fórmulas permiten condiciones? Ej.: pagar movilidad solo si el trabajador asistió más de 20 días.', NULL, 'Y', now()),
(0, 88, 14, 'RESPONSE', 20, ((now() AT TIME ZONE 'America/Lima')::date - 6 + TIME '17:05' + INTERVAL '35 minutes'), 2, 0, 'Sí, puedes usar condicionales como `SI(DIAS_LAB > 20, 150, 0)`. En la clase se muestran los operadores disponibles.', 87, 'Y', now()),
(0, 89, 16, 'QUEST', 11, ((now() AT TIME ZONE 'America/Lima')::date - 21 + TIME '09:55' + INTERVAL '0 minutes'), 11, 0, '¿Qué cuentas usa el asiento de planilla?', NULL, 'Y', now()),
(0, 90, 16, 'RESPONSE', 20, ((now() AT TIME ZONE 'America/Lima')::date - 21 + TIME '09:55' + INTERVAL '45 minutes'), 8, 0, 'Con el PCGE, típicamente:

- **62** Gastos de personal (debe)
- **40** Tributos: EsSalud y ONP
- **417** AFP
- **41** Remuneraciones por pagar

Las cuentas se configuran por concepto.', 89, 'Y', now()),
(0, 91, 16, 'RESPONSE', 11, ((now() AT TIME ZONE 'America/Lima')::date - 21 + TIME '09:55' + INTERVAL '80 minutes'), 2, 0, 'Perfecto, cuadra con nuestro plan de cuentas.', 89, 'Y', now()),
(0, 92, 16, 'QUEST', 15, ((now() AT TIME ZONE 'America/Lima')::date - 9 + TIME '15:20' + INTERVAL '0 minutes'), 4, 0, '¿El asiento se genera solo al cerrar la planilla o tengo que lanzarlo?', NULL, 'Y', now()),
(0, 93, 16, 'RESPONSE', 20, ((now() AT TIME ZONE 'America/Lima')::date - 9 + TIME '15:20' + INTERVAL '40 minutes'), 3, 0, 'Se genera desde la opción de contabilizar una vez cerrada la planilla, y puedes revisarlo antes de enviarlo al libro diario.', 92, 'Y', now()),
(0, 94, 16, 'CONTRIBUTION', 19, ((now() AT TIME ZONE 'America/Lima')::date - 4 + TIME '12:10' + INTERVAL '0 minutes'), 3, 0, 'Desde que contabilizamos la planilla desde el sistema ya no tenemos diferencias entre RR HH y contabilidad. Recomendadísimo.', NULL, 'Y', now());

SELECT setval('public.seq_tbl_comment_id_comment', GREATEST((SELECT max(id_comment) FROM public.tbl_comment), (SELECT last_value FROM public.seq_tbl_comment_id_comment)));

COMMIT;
