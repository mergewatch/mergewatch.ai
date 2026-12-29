-- #785 — GitHub issue comment IDs exceed the 32-bit integer range.
-- Widen reviews.comment_id so Postgres accepts IDs above 2,147,483,647.
ALTER TABLE "reviews" ALTER COLUMN "comment_id" SET DATA TYPE bigint;