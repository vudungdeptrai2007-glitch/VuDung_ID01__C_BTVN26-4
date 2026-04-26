-- 1. Sản phẩm thuộc danh mục 'Nước giải khát'
-- giá từ 10.000 đến 50.000 và còn hàng

SELECT *
FROM products
WHERE category = 'Nước giải khát'
  AND price BETWEEN 10000 AND 50000
  AND stock > 0;


-- 2. Khách hàng họ "Nguyễn" hoặc ở "Hà Nội"

SELECT *
FROM customers
WHERE full_name LIKE 'Nguyễn%'
   OR address = 'Hà Nội';


-- 3. Danh sách tổng quan đơn hàng

SELECT 
    o.id AS order_id,
    o.order_date,
    o.status,
    c.full_name
FROM orders o
JOIN customers c ON o.customer_id = c.id
ORDER BY o.order_date DESC;


-- 4. In biên lai chi tiết hóa đơn

SELECT
    c.full_name,
    o.order_date,
    p.product_name,
    od.quantity,
    p.price AS unit_price
FROM orders o
JOIN customers c ON o.customer_id = c.id
JOIN order_details od ON o.id = od.order_id
JOIN products p ON od.product_id = p.id
WHERE o.id = 1;


-- 5. Khách hàng chưa từng mua hàng

SELECT 
    c.*
FROM customers c
LEFT JOIN orders o ON c.id = o.customer_id
WHERE o.id IS NULL;