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
  'TRIO CAKE-JANUARY2027-UFOOD' AS promo_code,
  -- Replace OLM15 with OLM16 in bundling_code
  REPLACE(bundling_code, 'UF03', 'UF04') AS bundling_code,
  item_code,
  -- Replace OLM15 with OLM16 in parent
  REPLACE(parent, 'UF03', 'UF04') AS parent,
  qty,
  price,
  status
FROM
  promopos_bundling_produk
WHERE
  promo_code = 'TRIO CAKE-DESEMBER-UFOOD';