-- Unit 7: Query Performance Optimization

-- Supports Report B by enabling efficient date-range filtering.
CREATE INDEX IF NOT EXISTS idx_plays_played_at
ON plays (played_at);

-- Supports Reports A and C by filtering by listener and date
-- while covering track_id for index-only scans.
CREATE INDEX IF NOT EXISTS idx_plays_user_played
ON plays (user_id, played_at)
INCLUDE (track_id);

-- Refresh planner statistics.
ANALYZE plays;
