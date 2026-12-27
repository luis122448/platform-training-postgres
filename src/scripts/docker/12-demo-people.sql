-- 12-demo-people.sql
-- Demo data clean-up: no placeholder names left on screen.
--  * Course 1 (Planilla de Recursos Humanos) and its classes get a real-looking teacher (id 5)
--    instead of the "DEMO TEACHER" placeholder (id 0, kept only as a neutral fallback).
--  * The demo accounts keep their login usernames (TEST, ADMIN, ...) but show a proper name
--    in the header, the home greeting and the comments. The header still marks them "Demo profile".
-- Idempotent: safe to run again.

INSERT INTO public.tbl_teacher (id_company, id_teacher, name, last_name, url_photo, status, create_at)
VALUES (0, 5, 'Andrea', 'Villanueva Castro', '/assets/images/platform/teachers/andrea-villanueva.svg', 'Y', now())
ON CONFLICT (id_company, id_teacher) DO UPDATE SET
    name = EXCLUDED.name, last_name = EXCLUDED.last_name, url_photo = EXCLUDED.url_photo, update_at = now();

-- Neutral fallback for any future content without an assigned teacher
UPDATE public.tbl_teacher SET name = 'Equipo de Capacitación', last_name = 'Grupo TSI', update_at = now()
WHERE id_company = 0 AND id_teacher = 0 AND name = 'DEMO TEACHER';

UPDATE public.tbl_course SET id_teacher = 5, update_at = now()
WHERE id_company = 0 AND id_course = 1 AND id_teacher = 0;

UPDATE public.tbl_class SET id_teacher = 5, update_at = now()
WHERE id_company = 0 AND id_course = 1 AND id_teacher = 0;

-- Display names of the demo accounts (usernames and passwords unchanged)
UPDATE public.tbl_user SET name = 'Valeria', last_name = 'Ramos' WHERE id_user = 1 AND username = 'TEST' AND name = 'TESTING';
UPDATE public.tbl_user SET name = 'Administrador', last_name = 'TSI' WHERE id_user = 0 AND username = 'ADMIN' AND name = 'ADMINISTRATOR';
-- USER writes most of the seeded questions in the comments: it reads as a student
UPDATE public.tbl_user SET name = 'Martín', last_name = 'Salas' WHERE id_user = 2 AND username = 'USER' AND name IN ('GENERIC USER', 'Usuario');
UPDATE public.tbl_user SET name = 'Visitante', last_name = NULL WHERE id_user = 3 AND username = 'ANONYMOUS' AND name = 'ANONYMOUS';
UPDATE public.tbl_user SET name = 'Soporte', last_name = 'TSI' WHERE id_user = 4 AND username = 'SUPPORT' AND name = 'SUPPORT TSI';
