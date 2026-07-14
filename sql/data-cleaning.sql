ALTER TABLE `ecommerce_orders`.`ecommerce_orders_1000` 
RENAME TO  `ecommerce_orders`.`ecommerce_orders` ;

------------------------- REMOVING DUPLICATE ROWS --------------

SELECT * FROM  ecommerce_orders;

CREATE TABLE ecommerce_orders_1
LIKE ecommerce_orders;

INSERT ecommerce_orders_1
SELECT * FROM  ecommerce_orders;


SELECT * FROM ecommerce_orders_1;

SELECT *,
 ROW_NUMBER() OVER(PARTITION BY order_id,customer_name,email,product_category,product_name,quantity,unit_price,order_date,ship_date,country,payment_method,customer_phone)  AS row_num
 FROM  ecommerce_orders_1;
 
 WITH cte_ecommerce as
 (
    SELECT *,
 ROW_NUMBER() OVER(PARTITION BY order_id,customer_name,email,product_category,product_name,quantity,unit_price,order_date,ship_date,country,payment_method,customer_phone)  AS row_num
 FROM  ecommerce_orders_1
 )
 SELECT * FROM  cte_ecommerce 
 WHERE row_num >1;
 
 CREATE TABLE `ecommerce_orders_2` (
  `order_id` int DEFAULT NULL,
  `customer_name` text,
  `email` text,
  `product_category` text,
  `product_name` text,
  `quantity` int DEFAULT NULL,
  `unit_price` double DEFAULT NULL,
  `order_date` text,
  `ship_date` text,
  `country` text,
  `payment_method` text,
  `customer_phone` text,
  `row_num` int
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

INSERT INTO ecommerce_orders_2
  SELECT *,
 ROW_NUMBER() OVER(PARTITION BY order_id,customer_name,email,product_category,product_name,quantity,unit_price,order_date,ship_date,country,payment_method,customer_phone)  AS row_num
 FROM  ecommerce_orders;
 
 SELECT * FROM ecommerce_orders_2;
 
  SELECT * FROM ecommerce_orders_2
  WHERE row_num>1;
  
  SET SQL_SAFE_UPDATES = 0;
  
  DELETE 
  FROM  ecommerce_orders_2
  WHERE row_num>1;
  
  SELECT * FROM ecommerce_orders_2 WHERE row_num =1;
  
  --------------
  
  SELECT customer_name , TRIM(customer_name) FROM ecommerce_orders_2;
  
  UPDATE ecommerce_orders_2
  SET customer_name = TRIM(customer_name);
  
  SELECT * FROM  ecommerce_orders_2;
  
  SELECT product_category,TRIM(product_category) FROM ecommerce_orders_2;
  
  UPDATE ecommerce_orders_2
  SET   product_category = TRIM(product_category);
  
  SELECT product_name, TRIM(product_name) FROM  ecommerce_orders_2;
  
  UPDATE ecommerce_orders_2
  SET product_name = TRIM(product_name);
  
  SELECT * FROM  ecommerce_orders_2
  WHERE quantity<0;
  
ALTER TABLE ecommerce_orders_2
DROP COLUMN quantity_flag;

UPDATE ecommerce_orders_2
SET quantity = ABS(quantity)
WHERE quantity < 0;

UPDATE ecommerce_orders_2
SET unit_price = NULL
WHERE unit_price = '';

ALTER TABLE ecommerce_orders_2
MODIFY COLUMN unit_price DECIMAL(10,2);

SELECT * FROM  ecommerce_orders_2;

 SELECT DISTINCT order_date
FROM ecommerce_orders_2;

ALTER TABLE ecommerce_orders_2
ADD COLUMN order_date_clean DATE;

SET sql_mode = 'ALLOW_INVALID_DATES';

UPDATE ecommerce_orders_2
SET order_date_clean = 
    CASE
        WHEN order_date LIKE '____-__-__' THEN STR_TO_DATE(order_date, '%Y-%m-%d')
        WHEN order_date LIKE '__/__/____' THEN STR_TO_DATE(order_date, '%d/%m/%Y')
        ELSE NULL
    END;
      
      SELECT order_date, order_date_clean
FROM ecommerce_orders_2
WHERE order_date_clean IS NULL 
  AND order_date IS NOT NULL 
  AND order_date != '';
 
 ALTER TABLE ecommerce_orders_2
ADD COLUMN date_flag VARCHAR(20);

UPDATE ecommerce_orders_2
SET date_flag = 'Invalid Date'
WHERE order_date_clean IS NULL 
  AND order_date IS NOT NULL 
  AND order_date != '';
  
  ALTER TABLE ecommerce_orders_2
DROP COLUMN order_date;

ALTER TABLE ecommerce_orders_2
RENAME COLUMN order_date_clean TO order_date;

SELECT DISTINCT ship_date
FROM ecommerce_orders_2;

ALTER TABLE ecommerce_orders_2
ADD COLUMN order_ship_date_clean DATE;

SET sql_mode = 'ALLOW_INVALID_DATES';

UPDATE ecommerce_orders_2
SET order_ship_date_clean = 
    CASE
        WHEN ship_date LIKE '____-__-__' THEN STR_TO_DATE(ship_date, '%Y-%m-%d')
        WHEN ship_date LIKE '__/__/____' THEN STR_TO_DATE(ship_date, '%d/%m/%Y')
        ELSE NULL
    END;
    
    
    
      SELECT order_date, order_ship_date_clean
FROM ecommerce_orders_2
WHERE order_ship_date_clean IS NULL 
  AND ship_date IS NOT NULL 
  AND ship_date != '';
  
  
   ALTER TABLE ecommerce_orders_2
DROP COLUMN ship_date;

ALTER TABLE ecommerce_orders_2
RENAME COLUMN order_ship_date_clean TO ship_date;

SELECT distinct country FROM ecommerce_orders_2;

UPDATE ecommerce_orders_2
SET country = 'USA'
WHERE UPPER(TRIM(country)) IN ('USA', 'U.S.A.', 'UNITED STATES', 'US');

UPDATE ecommerce_orders_2
SET country = 'UK'
WHERE UPPER(TRIM(country)) IN ('UK', 'UNITED KINGDOM');

UPDATE ecommerce_orders_2
SET country = 'Australia'
WHERE UPPER(TRIM(country)) IN ('AUSTRALIA', 'AUS');

UPDATE ecommerce_orders_2
SET country = 'Canada'
WHERE UPPER(TRIM(country)) IN ('CANADA', 'CA');

UPDATE ecommerce_orders_2
SET country = 'Germany'
WHERE country ='germany';
 
SELECT  country  FROM  ecommerce_orders_2;

SELECT * FROM ecommerce_orders_2;

SELECT email,LOWER(email) FROM ecommerce_orders_2;

UPDATE ecommerce_orders_2
SET email = LOWER(email);

SELECT * FROM  ecommerce_orders_2;

UPDATE ecommerce_orders_2
SET country = 'Germany'
WHERE country = 'DE';

set SQL_SAFE_UPDATES = 0;

ALTER TABLE ecommerce_orders_2 DROP COLUMN row_num;

SELECT * FROM ecommerce_orders_2;

UPDATE ecommerce_orders_2
SET product_name = 'Unknown'
WHERE product_name IS NULL OR product_name ='';

UPDATE ecommerce_orders_2
SET payment_method = 'Not Provided'
WHERE payment_method IS NULL OR payment_method ='';

UPDATE ecommerce_orders_2
SET customer_name = 'Unknown'
WHERE customer_name = '' OR customer_name IS NULL;
 
 