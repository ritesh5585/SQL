-- ! INSERT, UPDATE, DELETE is called data manupulation language

INSERT INTO customers (
        first_name,
        last_name,
        email,
        phone,
        city,
        country
    )
vALUES (
        'Ritesh',
        'Vishwakarma',
        'vishwakarmaritesh@gmail.com',
        '8850768987',
        'Mumbai',
        'India'
    )

SELECT *
FROM customers 

-- insert multiple values in a single data 
INSERT INTO categories (category_name, description)
VALUES ('Dairy', 'Dairy products'),
    ('gym', 'gym products'),
    ('clothes', 'Soft drinks'),
    ('gadget', 'tech products');

    SELECT * FROM  categories

    SELECT * FROM products

    UPDATE products
    set stock_quantity = 50
    WHERE product_id = 1

    SELECT * FROM products WHERE product_id = 1

    --addthe product price with 100 to each
    UPDATE products
    SET price = price + 100

    DELETE from departments
    WHERE department_id = 4

    SELECT * FROM orders

    SELECT * FROM order_items
    WHERE order_id = 1

    DELETE FROM orders 
    WHERE order_id = 1