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
  'TRIO CAKE-JANUARY2027-FOOD DELIVERY' AS promo_code,
  -- Replace OLM15 with OLM16 in bundling_code
  REPLACE(bundling_code, 'OLM19', 'OLM20') AS bundling_code,
  item_code,
  -- Replace OLM15 with OLM16 in parent
  REPLACE(parent, 'OLM19', 'OLM20') AS parent,
  qty,
  price,
  status
FROM
  promopos_bundling_produk
WHERE
  promo_code = 'TRIO CAKE-DESEMBER-FOOD DELIVERY';