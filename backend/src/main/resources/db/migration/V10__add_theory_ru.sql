-- ============================================================
-- V10: Add Russian translation column to theory_blocks
-- ============================================================

ALTER TABLE theory_blocks
    ADD COLUMN IF NOT EXISTS content_ru TEXT;
