-- Covering index for relation lists ordered by weight. This avoids extra
-- table lookups when Jellyfin detail queries request cast, genres or studios.
CREATE INDEX IF NOT EXISTS idx_media_relations_left_weight_right
    ON media_relations(left_media_id, weight, right_media_id);
