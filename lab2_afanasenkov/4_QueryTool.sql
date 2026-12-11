INSERT INTO var38_summer_legendary_inventory (
    item_id,
    name,
    characteristics,
    item_type,
    rarity,
    price,
    is_tradable,
    is_sellable,
    inventory_id,
    character_id,
    user_id,
    acquired_at,
    is_active,
    strength_bonus,
    armor_bonus,
    health_bonus
)
SELECT
    it.item_id,
    it.name,
    it.characteristics,
    it.item_type,
    it.rarity,
    it.price,
    it.is_tradable,
    it.is_sellable,
    COALESCE(inv.inventory_id, 0),
    COALESCE(inv.character_id, 0),
    COALESCE(inv.user_id, 0),
    COALESCE(inv.acquired_at, CURRENT_TIMESTAMP),
    COALESCE(inv.is_active, FALSE),
    COALESCE(inv.strength_bonus, 0),
    COALESCE(inv.armor_bonus, 0),
    COALESCE(inv.health_bonus, 0)
FROM items AS it
LEFT JOIN inventory AS inv ON it.item_id = inv.item_id
WHERE array_length(regexp_split_to_array(TRIM(it.name), '\s+'), 1) >= 2
  AND LOWER(LEFT((regexp_split_to_array(TRIM(it.name), '\s+'))[1], 1)) =
      LOWER(LEFT((regexp_split_to_array(TRIM(it.name), '\s+'))[2], 1));