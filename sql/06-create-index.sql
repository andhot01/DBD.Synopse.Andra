\pset pager off
\set ON_ERROR_STOP on
\timing on

\echo '=== Create composite pagination index ==='

CREATE INDEX IF NOT EXISTS idx_posts_pagination
ON posts (created_at DESC, id DESC);

\echo '=== Update database statistics ==='

ANALYZE posts;

\echo '=== Existing indexes ==='

SELECT indexname, indexdef
FROM pg_indexes
WHERE tablename = 'posts';

\echo '=== Database storage size ==='

SELECT
    pg_size_pretty(pg_table_size('posts')) AS table_size,
    pg_size_pretty(pg_indexes_size('posts')) AS indexes_size,
    pg_size_pretty(pg_total_relation_size('posts')) AS total_size;

\echo '=== Composite index size ==='

SELECT pg_size_pretty(
    pg_relation_size('idx_posts_pagination')
) AS pagination_index_size;