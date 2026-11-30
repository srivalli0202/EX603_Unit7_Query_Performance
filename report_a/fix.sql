-- Report A: Your Top Songs This Year
-- Business question: What are listener 1's
-- 20 most-played songs in 2025?

-- Bottleneck: Parallel Sequential Scan on plays.
-- Fix: Create a composite covering index.

CREATE INDEX IF NOT EXISTS idx_plays_user_played
ON plays (user_id, played_at)
INCLUDE (track_id);

ANALYZE plays;

-- Optimized query
EXPLAIN (ANALYZE, BUFFERS)
SELECT s.song_id, s.title, COUNT(*) AS play_count
FROM plays p
JOIN songs s ON s.song_id = p.track_id
WHERE p.user_id = 1
    AND p.played_at >= '2025-01-01'
    AND p.played_at < '2026-01-01'
GROUP BY s.song_id, s.title
ORDER BY play_count DESC, s.song_id ASC
LIMIT 20;

-- Performance comparison:
-- Before: Parallel Seq Scan - 818.605 ms
-- After: Index Only Scan - 10.321 ms
-- Speedup: 79.31 times
-- Execution time reduction: 98.74%
-- Heap Fetches: 0
