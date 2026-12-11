SELECT
    user_id,
    character_id,
    COUNT(*) AS active_items_count,
    ROUND(AVG((strength_bonus + armor_bonus + health_bonus) / 3.0), 2) AS avg_total_bonus
FROM inventory
WHERE is_active = TRUE
GROUP BY user_id, character_id
ORDER BY user_id, character_id;