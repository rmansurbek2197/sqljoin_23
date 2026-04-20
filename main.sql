SELECT m.mahsulot_nomi, SUM(sotilgan_miqdor) AS umumiy_sotilgan_miqdor
FROM mahsulotlar m
JOIN savdolar s ON m.mahsulot_id = s.mahsulot_id
WHERE sotilgan_miqdor > (
  SELECT AVG(sotilgan_miqdor)
  FROM savdolar
)
AND m.mahsulot_nomi IN (
  SELECT mahsulot_nomi
  FROM mahsulotlar
  WHERE mahsulot_turi IN (
    SELECT mahsulot_turi
    FROM mahsulotlar
    GROUP BY mahsulot_turi
    HAVING COUNT(mahsulot_id) > 1
  )
)
GROUP BY m.mahsulot_nomi
ORDER BY umumiy_sotilgan_miqdor DESC
LIMIT 1

SELECT m.mahsulot_nomi, SUM(sotilgan_miqdor) AS umumiy_sotilgan_miqdor
FROM mahsulotlar m
JOIN savdolar s ON m.mahsulot_id = s.mahsulot_id
WHERE sotilgan_miqdor > (
  SELECT AVG(sotilgan_miqdor)
  FROM savdolar
)
AND m.mahsulot_nomi IN (
  SELECT mahsulot_nomi
  FROM mahsulotlar
  WHERE mahsulot_turi IN (
    SELECT mahsulot_turi
    FROM mahsulotlar
    GROUP BY mahsulot_turi
    HAVING COUNT(mahsulot_id) > 1
  )
)
GROUP BY m.mahsulot_nomi
HAVING SUM(sotilgan_miqdor) > (
  SELECT AVG(umumiy_sotilgan_miqdor)
  FROM (
    SELECT mahsulot_nomi, SUM(sotilgan_miqdor) AS umumiy_sotilgan_miqdor
    FROM mahsulotlar
    JOIN savdolar ON mahsulotlar.mahsulot_id = savdolar.mahsulot_id
    GROUP BY mahsulot_nomi
  ) AS umumiy_sotilgan
)
ORDER BY umumiy_sotilgan_miqdor DESC
LIMIT 1

SELECT m.mahsulot_nomi, SUM(sotilgan_miqdor) AS umumiy_sotilgan_miqdor
FROM mahsulotlar m
JOIN savdolar s ON m.mahsulot_id = s.mahsulot_id
JOIN kategoriyalar k ON m.kategoriya_id = k.kategoriya_id
WHERE sotilgan_miqdor > (
  SELECT AVG(sotilgan_miqdor)
  FROM savdolar
)
AND m.mahsulot_nomi IN (
  SELECT mahsulot_nomi
  FROM mahsulotlar
  WHERE mahsulot_turi IN (
    SELECT mahsulot_turi
    FROM mahsulotlar
    GROUP BY mahsulot_turi
    HAVING COUNT(mahsulot_id) > 1
  )
)
AND k.kategoriya_nomi IN (
  SELECT kategoriya_nomi
  FROM kategoriyalar
  WHERE kategoriya_turi IN (
    SELECT kategoriya_turi
    FROM kategoriyalar
    GROUP BY kategoriya_turi
    HAVING COUNT(kategoriya_id) > 1
  )
)
GROUP BY m.mahsulot_nomi
ORDER BY umumiy_sotilgan_miqdor DESC
LIMIT 1

SELECT m.mahsulot_nomi, SUM(sotilgan_miqdor) AS umumiy_sotilgan_miqdor
FROM mahsulotlar m
JOIN savdolar s ON m.mahsulot_id = s.mahsulot_id
JOIN kategoriyalar k ON m.kategoriya_id = k.kategoriya_id
WHERE sotilgan_miqdor > (
  SELECT AVG(sotilgan_miqdor)
  FROM savdolar
)
AND m.mahsulot_nomi IN (
  SELECT mahsulot_nomi
  FROM mahsulotlar
  WHERE mahsulot_turi IN (
    SELECT mahsulot_turi
    FROM mahsulotlar
    GROUP BY mahsulot_turi
    HAVING COUNT(mahsulot_id) > 1
  )
)
AND k.kategoriya_nomi IN (
  SELECT kategoriya_nomi
  FROM kategoriyalar
  WHERE kategoriya_turi IN (
    SELECT kategoriya_turi
    FROM kategoriyalar
    GROUP BY kategoriya_turi
    HAVING COUNT(kategoriya_id) > 1
  )
)
GROUP BY m.mahsulot_nomi
HAVING SUM(sotilgan_miqdor) > (
  SELECT AVG(umumiy_sotilgan_miqdor)
  FROM (
    SELECT mahsulot_nomi, SUM(sotilgan_miqdor) AS umumiy_sotilgan_miqdor
    FROM mahsulotlar
    JOIN savdolar ON mahsulotlar.mahsulot_id = savdolar.mahsulot_id
    GROUP BY mahsulot_nomi
  ) AS umumiy_sotilgan
)
ORDER BY umumiy_sotilgan_miqdor DESC
LIMIT 1