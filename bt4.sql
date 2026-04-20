DROP DATABASE IF EXISTS store_db;
CREATE DATABASE store_db;
USE store_db;

CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

SELECT *,
    CASE 
        WHEN total_amount > 4000000 THEN 'Nguy hiểm' 
        ELSE 'Bình thường' 
    END AS Alert_Level
FROM orders
WHERE 
    total_amount BETWEEN 2000000 AND 5000000 
    AND status != 'CANCELLED'
    AND (note LIKE '%gấp%' OR user_id IS NULL)
ORDER BY total_amount DESC
LIMIT 20 OFFSET 40;

SELECT * FROM restaurants
ORDER BY created_at DESC
LIMIT 5;

SELECT * FROM orders 
WHERE reason IN ('KHACH_HUY', 'QUAN_DONG_CUA', 'KHONG_CO_TAI_XE', 'BOM_HANG');