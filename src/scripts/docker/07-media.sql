-- 07-media.sql: self-hosted video catalog used by platform-training-server (media-api + media-worker).
-- Idempotent: safe to re-run on a live database with psql.
--
-- Lifecycle: UPLOADED (original stored on the PVC) -> PROCESSING (worker running ffmpeg)
--            -> READY (HLS renditions in /data/media/<id_video>/) | FAILED (see error).

CREATE TABLE IF NOT EXISTS public.tbl_media_video (
    id_video                uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    title                   character varying(200)  NOT NULL,
    description             character varying(2000),
    status                  character varying(20)   NOT NULL DEFAULT 'UPLOADED',
    error                   character varying(4000),
    duration_seconds        numeric(10,3),
    width                   integer,
    height                  integer,
    renditions              character varying(500),          -- JSON array, e.g. [480,720]
    original_filename       character varying(500),
    size_bytes              bigint,
    credit                  character varying(1000),         -- license / attribution text
    source_url              character varying(1000),
    attempts                integer                 NOT NULL DEFAULT 0,
    heartbeat_at            timestamp(6) without time zone,  -- refreshed by the worker while transcoding
    processing_started_at   timestamp(6) without time zone,
    processing_finished_at  timestamp(6) without time zone,
    create_at               timestamp(6) without time zone NOT NULL DEFAULT now(),
    create_by               bigint,
    update_at               timestamp(6) without time zone NOT NULL DEFAULT now(),
    update_by               bigint,
    CONSTRAINT tbl_media_video_status_check
        CHECK (status IN ('UPLOADED', 'PROCESSING', 'READY', 'FAILED'))
);

CREATE INDEX IF NOT EXISTS idx_tbl_media_video_status ON public.tbl_media_video (status, create_at);

-- The init scripts run as the database owner; grant explicitly in case another role runs this file.
DO $$
BEGIN
    IF EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'platform_training') THEN
        EXECUTE 'GRANT SELECT, INSERT, UPDATE, DELETE ON public.tbl_media_video TO platform_training';
    END IF;
END $$;
