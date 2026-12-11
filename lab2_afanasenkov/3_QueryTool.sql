CREATE TABLE var38_summer_legendary_inventory AS
SELECT
    it.item_id,
    it.name,
    it.characteristics,
    it.item_type,
    it.rarity,
    it.price,
    it.is_tradable,
    it.is_sellable,
    inv.inventory_id,
    inv.character_id,
    inv.user_id,
    inv.acquired_at,
    inv.is_active,
    inv.strength_bonus,
    inv.armor_bonus,
    inv.health_bonus
FROM items AS it
JOIN inventory AS inv ON it.item_id = inv.item_id
WHERE it.rarity = 'Легендарный'
  AND it.is_sellable = TRUE
  AND EXTRACT(YEAR FROM inv.acquired_at) = EXTRACT(YEAR FROM CURRENT_DATE)
  AND EXTRACT(MONTH FROM inv.acquired_at) IN (6, 7, 8);