SELECT
    it.item_id,
    it.name,
    it.characteristics,
    it.item_type,
    it.rarity,
    it.price,
    it.is_tradable,
    it.is_sellable
FROM items AS it
WHERE it.price BETWEEN 300.00 AND 1000.00
  AND NOT EXISTS (
      SELECT 1
      FROM inventory AS inv
      WHERE inv.item_id = it.item_id
  );