TRUNCATE TABLE posts RESTART IDENTITY;

INSERT INTO posts (title, content, created_at)
SELECT
    'Post ' || n,
    'Content of post ' || n,
    TIMESTAMPTZ '2026-01-01 12:00:00+00'
        + ((n - 1) / 2) * INTERVAL '1 minute'
FROM generate_series(1, 12) AS n
ORDER BY n;

SELECT id, title, created_at
FROM posts
ORDER BY created_at DESC, id DESC;