-- Resets the demo to its seed state: progress, exam attempts, votes and user comments.
-- Run after smoke tests: kubectl ... exec -i postgres-statefulset-0 -- psql -U platform_training < src/scripts/maintenance/reset-demo.sql
DELETE FROM tbl_comment_vote;
DELETE FROM tbl_user_exam;
DELETE FROM tbl_comment WHERE id_comment > 10;
DELETE FROM tbl_user_class;
DELETE FROM tbl_user_course;
SELECT setval('seq_tbl_comment_id_comment', 11, false);
UPDATE tbl_comment SET like_comment=5, dislike_comment=1 WHERE id_comment=1;
UPDATE tbl_comment SET like_comment=2, dislike_comment=0 WHERE id_comment=2;
UPDATE tbl_comment SET like_comment=1, dislike_comment=0 WHERE id_comment=3;
UPDATE tbl_comment SET like_comment=2, dislike_comment=0 WHERE id_comment=4;
UPDATE tbl_comment SET like_comment=1, dislike_comment=0 WHERE id_comment=5;
UPDATE tbl_comment SET like_comment=10, dislike_comment=0 WHERE id_comment=6;
UPDATE tbl_comment SET like_comment=8, dislike_comment=0 WHERE id_comment=7;
UPDATE tbl_comment SET like_comment=6, dislike_comment=0 WHERE id_comment=8;
UPDATE tbl_comment SET like_comment=2, dislike_comment=0 WHERE id_comment=9;
UPDATE tbl_comment SET like_comment=1, dislike_comment=0 WHERE id_comment=10;
