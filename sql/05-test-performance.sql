\pset pager off
\set ON_ERROR_STOP on
\timing on

\echo '=== Performance experiment ==='

\echo '=== Existing indexes ==='

SELECT indexname, indexdef
FROM pg_indexes
WHERE tablename = 'posts';

\echo '=== B1: Page 1 ==='

\echo 'Offset pagination - Page 1'

EXPLAIN (ANALYZE, BUFFERS)
SELECT id, title, created_at
FROM posts
ORDER BY created_at DESC, id DESC
LIMIT 20 OFFSET 0;

\echo 'Keyset pagination - Page 1'

EXPLAIN (ANALYZE, BUFFERS)
SELECT id, title, created_at
FROM posts
ORDER BY created_at DESC, id DESC
LIMIT 20;

\echo '=== B2: Page 10 ==='

\echo 'Offset pagination - Page 10'

EXPLAIN (ANALYZE, BUFFERS)
SELECT id, title, created_at
FROM posts
ORDER BY created_at DESC, id DESC
LIMIT 20 OFFSET 180;

\echo 'Keyset pagination - Page 10'

EXPLAIN (ANALYZE, BUFFERS)
SELECT id, title, created_at
FROM posts
WHERE (created_at, id) < (
    TIMESTAMPTZ '2026-01-01 00:00:00+00'
        + ((999821 - 1) / 2) * INTERVAL '1 second',
    999821
)
ORDER BY created_at DESC, id DESC
LIMIT 20;

\echo '=== B3: Page 100 ==='

\echo 'Offset pagination - Page 100'

EXPLAIN (ANALYZE, BUFFERS)
SELECT id, title, created_at
FROM posts
ORDER BY created_at DESC, id DESC
LIMIT 20 OFFSET 1980;

\echo 'Keyset pagination - Page 100'

EXPLAIN (ANALYZE, BUFFERS)
SELECT id, title, created_at
FROM posts
WHERE (created_at, id) < (
    TIMESTAMPTZ '2026-01-01 00:00:00+00'
        + ((998021 - 1) / 2) * INTERVAL '1 second',
    998021
)
ORDER BY created_at DESC, id DESC
LIMIT 20;

\echo '=== B4: Page 1000 ==='

\echo 'Offset pagination - Page 1000'

EXPLAIN (ANALYZE, BUFFERS)
SELECT id, title, created_at
FROM posts
ORDER BY created_at DESC, id DESC
LIMIT 20 OFFSET 19980;

\echo 'Keyset pagination - Page 1000'

EXPLAIN (ANALYZE, BUFFERS)
SELECT id, title, created_at
FROM posts
WHERE (created_at, id) < (
    TIMESTAMPTZ '2026-01-01 00:00:00+00'
        + ((980021 - 1) / 2) * INTERVAL '1 second',
    980021
)
ORDER BY created_at DESC, id DESC
LIMIT 20;

\echo '=== B5: Page 10000 ==='

\echo 'Offset pagination - Page 10000'

EXPLAIN (ANALYZE, BUFFERS)
SELECT id, title, created_at
FROM posts
ORDER BY created_at DESC, id DESC
LIMIT 20 OFFSET 199980;

\echo 'Keyset pagination - Page 10000'

EXPLAIN (ANALYZE, BUFFERS)
SELECT id, title, created_at
FROM posts
WHERE (created_at, id) < (
    TIMESTAMPTZ '2026-01-01 00:00:00+00'
        + ((800021 - 1) / 2) * INTERVAL '1 second',
    800021
)
ORDER BY created_at DESC, id DESC
LIMIT 20;

\echo '=== B6: Page 40000 ==='

\echo 'Offset pagination - Page 40000'

EXPLAIN (ANALYZE, BUFFERS)
SELECT id, title, created_at
FROM posts
ORDER BY created_at DESC, id DESC
LIMIT 20 OFFSET 799980;

\echo 'Keyset pagination - Page 40000'

EXPLAIN (ANALYZE, BUFFERS)
SELECT id, title, created_at
FROM posts
WHERE (created_at, id) < (
    TIMESTAMPTZ '2026-01-01 00:00:00+00'
        + ((200021 - 1) / 2) * INTERVAL '1 second',
    200021
)
ORDER BY created_at DESC, id DESC
LIMIT 20;