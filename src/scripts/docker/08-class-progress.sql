-- 08-class-progress.sql: real viewing progress per (company, user, class) and video source per class.
-- Idempotent: safe to re-run on a live database with psql.
--
-- tbl_user_class (existing row per user/class) is extended instead of adding a new table:
--   advance                -> progress percent 0-100, computed by the backend from the merged watched ranges
--                             (100 once completed; the client never sends it)
--   finalized              -> completed (>= 90 % of the video watched)
--   required_time          -> kept in sync with last_position_seconds for older clients
--   last_position_seconds  -> resume position (last reported playhead)
--   watched_ranges         -> merged, non-overlapping [[start,end],...] in seconds (jsonb)
--   watched_seconds        -> total seconds covered by watched_ranges
--   completed_at / last_watched_at -> timestamps for the UI ("Continuar donde lo dejaste")
-- tbl_user_course.advance = average advance of the course lessons (every type except TAG/SEPARATOR),
-- tbl_user_module.advance = average advance of the module courses; both recomputed on each progress save.

ALTER TABLE public.tbl_user_class ADD COLUMN IF NOT EXISTS last_position_seconds numeric(10,2) NOT NULL DEFAULT 0;
ALTER TABLE public.tbl_user_class ADD COLUMN IF NOT EXISTS watched_ranges        jsonb         NOT NULL DEFAULT '[]'::jsonb;
ALTER TABLE public.tbl_user_class ADD COLUMN IF NOT EXISTS watched_seconds       numeric(10,2) NOT NULL DEFAULT 0;
ALTER TABLE public.tbl_user_class ADD COLUMN IF NOT EXISTS completed_at          timestamp(6) without time zone;
ALTER TABLE public.tbl_user_class ADD COLUMN IF NOT EXISTS last_watched_at       timestamp(6) without time zone;

-- Carry over resume positions saved by the previous player
UPDATE public.tbl_user_class
   SET last_position_seconds = required_time
 WHERE last_position_seconds = 0 AND COALESCE(required_time, 0) > 0;

CREATE INDEX IF NOT EXISTS idx_tbl_user_class_last_watched
    ON public.tbl_user_class (id_company, id_user, last_watched_at DESC);

-- Module progress rows (the table existed but was never written); audit columns like the other user tables
ALTER TABLE public.tbl_user_module ADD COLUMN IF NOT EXISTS status    character varying(255);
ALTER TABLE public.tbl_user_module ADD COLUMN IF NOT EXISTS update_at timestamp(6) without time zone;

-- Video source per class: YOUTUBE (id_video = YouTube id) or HOSTED (id_media_video = tbl_media_video.id_video,
-- streamed by platform-training-server as signed HLS)
ALTER TABLE public.tbl_class ADD COLUMN IF NOT EXISTS video_source   character varying(20) NOT NULL DEFAULT 'YOUTUBE';
ALTER TABLE public.tbl_class ADD COLUMN IF NOT EXISTS id_media_video uuid;

DO $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'tbl_class_video_source_check') THEN
        ALTER TABLE public.tbl_class ADD CONSTRAINT tbl_class_video_source_check
            CHECK (video_source IN ('YOUTUBE', 'HOSTED'));
    END IF;
    -- 07-media.sql creates tbl_media_video; the FK is added only when it exists. Deleting a hosted video
    -- leaves the class without media (the player shows "video no disponible") instead of failing the delete.
    IF EXISTS (SELECT 1 FROM pg_class WHERE relname = 'tbl_media_video' AND relnamespace = 'public'::regnamespace)
       AND NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'tbl_class_media_video_fk') THEN
        ALTER TABLE public.tbl_class ADD CONSTRAINT tbl_class_media_video_fk
            FOREIGN KEY (id_media_video) REFERENCES public.tbl_media_video (id_video) ON DELETE SET NULL;
    END IF;
END $$;

-- Example (not applied): point a class to a hosted video
--   UPDATE tbl_class SET video_source = 'HOSTED', id_media_video = '<uuid from /media-api/videos>' WHERE id_class = 3;
