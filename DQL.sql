--DQL - Data query language

SELECT * FROM products

--selected data
SELECT 
    product_id, product_name AS productName, stock_quantity
    FROM products

--get result with no duplicates
SELECT DISTINCT country from customers

--get data with conditions or filterations
SELECT * FROM products
WHERE stock_quantity > 50
    AND price > 150

    SELECT * FROM products
    WHERE price > 120 AND price < 200

SELECT * FROM products
    WHERE stock_quantity = 0
    OR price > 150

-- get query with range
SELECT * FROM products GROUP 
WHERE price BETWEEN 120 AND 200


-- using IN operator
SELECT * FROM products
    WHERE category_id IN (1,2)

-- using LIKE for keyword serching based
SELECT * FROM products
WHERE product_name LIKE '%less%'

-- get phone of customers whoes phone nnumber is null
SELECT * FROM customers
WHERE phone IS NOT NULL

--using COALESCE
SELECT first_name,
 COALESCE(phone, 'unavaialble') AS phone,
  COALESCE(city, 'unavailable') AS city
   FROM customers

--using order by for price soring in more to less
SELECT * FROM products
ORDER BY price DESC

--get product  from expensive to cheap by catogory
SELECT * FROM products
ORDER BY category_id, price DESC

--get top 5 expensive products
SELECT * FROM products
ORDER BY price DESC
LIMIT 5

--get 2nd highest salary 
SELECT * FROM  employees
ORDER BY salary desc
LIMIT 1
OFFSET 1

