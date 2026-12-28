\pset pager off
\set ON_ERROR_STOP on

\i /sql/02-seed-correctness.sql

\echo '=== A1: Baseline comparison ==='

\echo 'Offset pagination - Page 1'

SELECT id, title, created_at
FROM posts
ORDER BY created_at DESC, id DESC
LIMIT 3 OFFSET 0;

\echo 'Offset pagination - Page 2'

SELECT id, title, created_at
FROM posts
ORDER BY created_at DESC, id DESC
LIMIT 3 OFFSET 3;

\echo 'Keyset pagination - Page 1'

SELECT id, title, created_at
FROM posts
ORDER BY created_at DESC, id DESC
LIMIT 3;

\echo 'Keyset pagination - Page 2'

SELECT id, title, created_at
FROM posts
WHERE (created_at, id) <
    (TIMESTAMPTZ '2026-01-01 12:04:00+00', 10)
ORDER BY created_at DESC, id DESC
LIMIT 3;

\echo '=== A2: Insertion between page requests ==='

\i /sql/02-seed-correctness.sql

\echo 'Page 1 - Before insertion (both methods)'

SELECT id, title, created_at
FROM posts
ORDER BY created_at DESC, id DESC
LIMIT 3;

\echo 'Insert a new post'

INSERT INTO posts (title, content, created_at)
VALUES (
    'Post 13',
    'Content of post 13',
    TIMESTAMPTZ '2026-01-01 12:06:00+00'
);

\echo 'Offset pagination - Page 2 after insertion'

SELECT id, title, created_at
FROM posts
ORDER BY created_at DESC, id DESC
LIMIT 3 OFFSET 3;

\echo 'Keyset pagination - Page 2 after insertion'

SELECT id, title, created_at
FROM posts
WHERE (created_at, id) <
    (TIMESTAMPTZ '2026-01-01 12:04:00+00', 10)
ORDER BY created_at DESC, id DESC
LIMIT 3;

\echo '=== A3: Deletion between page requests ==='

\i /sql/02-seed-correctness.sql

\echo 'Page 1 - Before deletion (both methods)'

SELECT id, title, created_at
FROM posts
ORDER BY created_at DESC, id DESC
LIMIT 3;

\echo 'Delete a previously retrieved post'

DELETE FROM posts
WHERE id = 12;

\echo 'Offset pagination - Page 2 after deletion'

SELECT id, title, created_at
FROM posts
ORDER BY created_at DESC, id DESC
LIMIT 3 OFFSET 3;

\echo 'Keyset pagination - Page 2 after deletion'

SELECT id, title, created_at
FROM posts
WHERE (created_at, id) <
    (TIMESTAMPTZ '2026-01-01 12:04:00+00', 10)
ORDER BY created_at DESC, id DESC
LIMIT 3;

\echo '=== A4: Identical timestamps ==='

\i /sql/02-seed-correctness.sql

\echo 'Page 1 - Deterministic ordering'

SELECT id, title, created_at
FROM posts
ORDER BY created_at DESC, id DESC
LIMIT 3;

\echo 'Keyset pagination - Page 2 using timestamp only'

SELECT id, title, created_at
FROM posts
WHERE created_at < TIMESTAMPTZ '2026-01-01 12:04:00+00'
ORDER BY created_at DESC, id DESC
LIMIT 3;

\echo 'Keyset pagination - Page 2 using composite cursor'

SELECT id, title, created_at
FROM posts
WHERE (created_at, id) <
    (TIMESTAMPTZ '2026-01-01 12:04:00+00', 10)
ORDER BY created_at DESC, id DESC
LIMIT 3;