-- Report C: Your Recent Listening
-- Business question: What are listener 1's 50 most recent plays?

-- Reuse the covering index created for Report A.
-- This index supports filtering and chronological ordering
-- without creating another overlapping index.

CREATE INDEX IF NOT EXISTS idx_plays_user_played
ON plays (user_id, played_at)
INCLUDE (track_id);

ANALYZE plays;

-- Optimized query
EXPLAIN (ANALYZE, BUFFERS)
SELECT p.played_at, s.title
FROM plays p
JOIN songs s ON s.song_id = p.track_id
WHERE p.user_id = 1
ORDER BY p.played_at DESC
LIMIT 50;

-- Before: 31.385 ms (Index Scan Backward)
-- After: 0.117 ms (Index Only Scan Backward)
-- Measured execution time reduction: 99.63%
