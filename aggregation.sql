-- ! College: 5 students ! 5LPA,
-- 10,5,10,15
-- what is an average CTC of the college:
-- Total CTC across students / number of students
-- 10 + 5 + 10 + 15 / 5 
-- ! 9 LPA->Average CTA of myi college ! ! ! 5
-- total CTC awarded: 5 + 10 + 5 + 10 + 15 = 45LPA

-- ! I had 5 entries on student level
-- ? I reduced those 5 entries in a single college level entry

SELECT * FROM customers

SELECT 
COUNT(*),
COUNT(phone) as p_number,
COUNT(distinct country) as country
FROM customers

-- ! Give me total revenue across all orders till now

SELECT 
order_item_id,
quantity,
quantity * unit_price as total
from order_items

SELECT 
SUM(quantity * unit_price) as revenue 
FROM order_items

-- ! give average price of product ocross oll products

SELECT 
ROUND(AVG(price), 2) as average 
from products

-- ! Give me min price and max price across all products

SELECT 
* 
FROM products 
ORDER BY price ASC

SELECT 
MIN( price) as minimum,
MAX(price) maximum
FROM products

-- ! Give me total number of products in each category

SELECT 
category_id,
COUNT(*)
from
products
group by category_id

select * from products

-- ! Give me total number of active and inactive
-- ! products in each category

SELECT 
category_id,
is_active,
COUNT(*)
from products
group by 
category_id, is_active

-- ! Give me total number of products in each category
-- ! include category name in the results

SELECT 
c.category_name,
p.category_id,
COUNT(*)
FROM products as p
LEFT JOIN categories as c ON
c.category_id = p.category_id
GROUP BY p.category_id, c.category_name

--! Give me total number of products in eachcategory

-- ! and give me categories having > 5 products

SELECT category_id, COUNT (*)
FROM products
GROUP BY category_id
HAVING COUNT(*) > 3

-- ! Find departments having more than one managed employee,
-- ! where their combined salary of whole department exceeds 50000 rupees.

SELECT 
    department_id,
    count(*),
    sum(salary) as total
FROM employees
WHERE manager_id IS NOT NULL
GROUP BY department_id
HAVING COUNT(*) > 0 AND SUM(salary) > 50000
