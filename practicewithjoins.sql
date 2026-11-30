-- ! Give me all customers who did not place any order

SELECT 
    c.email,
    c.first_name,
    o.status
    FROM customers AS c
    LEFT JOIN orders AS o ON o.customer_id = c.customer_id
    WHERE o.status IS NULL

-- ! Give me orders which have not been paid

SELECT
o.order_id,
o.status
FROM orders AS o
LEFT JOIN payments AS p ON p.order_id = o.order_id
WHERE p.payment_id IS NULL
    

-- ! Give information about alliorders thata are there in the DB
-- ! Include info about order_items, product, customer and
-- ! category the product belongs to

SELECT
o.order_id,
cu.first_name,
p.product_name,
c.category_name,
o.status,
oi.product_id,
oi.unit_price,
p.price
FROM orders as o
LEFT JOIN order_items as oi ON oi.order_id = o.order_id
LEFT JOIN products as p ON p.product_id = oi.product_id
LEFT JOIN categories as c ON c.category_id = p.category_id
LEFT JOIN customers as cu ON cu.customer_id = o.customer_id;

-- ! Give me info about employees including their manager's info

SELECT
emp.first_name as "Employee First Name",
emp. last_name as "Employee Last Name",
manager_tbl. first_name as "Manager First Name",
manager_tbl. last_name as "Manager Last Name"
FROm employees as emp
LEFT JOIN employees as manager_tbl ON emp.manager_id = manager_tbl.employee_id;

I