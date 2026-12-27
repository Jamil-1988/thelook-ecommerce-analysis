-- 1. Analisis Produk
SELECT
  name,
  category,
  department,
  brand,
  retail_price
FROM `bigquery-public-data.thelook_ecommerce.products`
LIMIT 20;


-- 2. Identifikasi Produk Premium dengan Harga > 100
SELECT
  name,
  category,
  brand,
  retail_price
FROM `bigquery-public-data.thelook_ecommerce.products`
WHERE retail_price > 100
ORDER BY retail_price DESC;


-- 3. Evaluasi Kategori Produk
SELECT
  category,
  COUNT(id) AS jumlah_produk
FROM `bigquery-public-data.thelook_ecommerce.products`
GROUP BY category
ORDER BY jumlah_produk DESC;


-- 4. Mengenal Pelanggan dan Pesanan
SELECT
  ord.order_id,
  ord.status,
  ord.created_at,
  usr.first_name,
  usr.last_name
FROM `bigquery-public-data.thelook_ecommerce.orders` AS ord
INNER JOIN `bigquery-public-data.thelook_ecommerce.users` AS usr
  ON ord.user_id = usr.id;


-- 5. Analisis Penjualan per Kategori
SELECT
  prd.category,
  sum(ord.sale_price) AS total_penjualan
FROM `bigquery-public-data.thelook_ecommerce.products` AS prd
INNER JOIN `bigquery-public-data.thelook_ecommerce.order_items` AS ord
  ON prd.id = ord.product_id
GROUP BY prd.category
ORDER BY total_penjualan DESC;
