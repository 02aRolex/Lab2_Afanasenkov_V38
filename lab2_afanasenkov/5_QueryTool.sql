UPDATE var38_summer_legendary_inventory
SET
    strength_bonus = health_bonus,
    health_bonus = strength_bonus
WHERE is_active = TRUE;