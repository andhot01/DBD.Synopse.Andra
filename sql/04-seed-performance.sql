\pset pager off
\set ON_ERROR_STOP on
\timing on

\echo '=== Generate performance dataset ==='

DROP INDEX IF EXISTS idx_posts_pagination;

TRUNCATE TABLE posts RESTART IDENTITY;

INSERT INTO posts (title, content, created_at)
SELECT
    'Post ' || n,
    'Content of post ' || n || ' ' || repeat('x', 200),
    TIMESTAMPTZ '2026-01-01 00:00:00+00'
        + ((n - 1) / 2) * INTERVAL '1 second'
FROM generate_series(1, 1000000) AS n
ORDER BY n;

\echo '=== Update database statistics ==='

VACUUM ANALYZE posts;

\echo '=== Verify dataset ==='

SELECT
    COUNT(*) AS total_posts,
    MIN(id) AS min_id,
    MAX(id) AS max_id,
    MIN(created_at) AS oldest_post,
    MAX(created_at) AS newest_post
FROM posts;

\echo '=== Database storage size ==='

SELECT
    pg_size_pretty(pg_table_size('posts')) AS table_size,
    pg_size_pretty(pg_indexes_size('posts')) AS indexes_size,
    pg_size_pretty(pg_total_relation_size('posts')) AS total_size;

\echo '=== Existing indexes ==='

SELECT indexname, indexdef
FROM pg_indexes
WHERE tablename = 'posts';