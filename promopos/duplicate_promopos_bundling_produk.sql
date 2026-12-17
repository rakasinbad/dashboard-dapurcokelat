INSERT INTO
  promopos_bundling_produk (
    promo_code,
    bundling_code,
    item_code,
    parent,
    qty,
    price,
    status
  )
SELECT
  'TRIO CAKE-DESEMBER-FOOD DELIVERY' AS promo_code,
  -- Replace OLM15 with OLM16 in bundling_code
  REPLACE(bundling_code, 'OLM18', 'OLM19') AS bundling_code,
  item_code,
  -- Replace OLM15 with OLM16 in parent
  REPLACE(parent, 'OLM18', 'OLM19') AS parent,
  qty,
  price,
  status
FROM
  promopos_bundling_produk
WHERE
  promo_code = 'TRIO CAKE-NOVEMBER-FOOD DELIVERY';