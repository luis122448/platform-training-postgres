-- Real video durations (seconds, from YouTube) and one vote per user per comment.

ALTER TABLE public.tbl_class ADD COLUMN IF NOT EXISTS duration integer;

UPDATE public.tbl_class SET duration = 83 WHERE id_video = '0qGCO7cH_kg';
UPDATE public.tbl_class SET duration = 265 WHERE id_video = 'koWWF7jwdK8';
UPDATE public.tbl_class SET duration = 167 WHERE id_video = '89U_qY29s-g';
UPDATE public.tbl_class SET duration = 435 WHERE id_video = 'gvdFeK2HpHM';
UPDATE public.tbl_class SET duration = 141 WHERE id_video = 'ZSGHWCe-A_E';
UPDATE public.tbl_class SET duration = 501 WHERE id_video = 'IdBJbjKuMHw';
UPDATE public.tbl_class SET duration = 364 WHERE id_video = 'p_GalfWzeyU';
UPDATE public.tbl_class SET duration = 173 WHERE id_video = 'rCwozymO18c';
UPDATE public.tbl_class SET duration = 227 WHERE id_video = 'VLMxcD9Gy0E';
UPDATE public.tbl_class SET duration = 228 WHERE id_video = 'XZ10e7B9pBc';
UPDATE public.tbl_class SET duration = 423 WHERE id_video = 'uYx-Wm7BCWc';
UPDATE public.tbl_class SET duration = 136 WHERE id_video = 'XkbXAp_dGyI';

CREATE TABLE IF NOT EXISTS public.tbl_comment_vote (
    id_company bigint NOT NULL,
    id_comment bigint NOT NULL,
    id_user bigint NOT NULL,
    vote smallint NOT NULL,
    create_at timestamp(6) without time zone,
    update_at timestamp(6) without time zone,
    CONSTRAINT tbl_comment_vote_pkey PRIMARY KEY (id_company, id_comment, id_user),
    CONSTRAINT tbl_comment_vote_vote_check CHECK (vote IN (-1, 1))
);
