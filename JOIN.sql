-- ! Give me all orders including employee details of the employee who processed
-- that order

-- only include orders punched by employees

SELECT o.status,
o.order_id,
e.email,
e.first_name
 FROM 
orders AS o
INNER JOIN employees AS e --strcit rahega dono side se true hua toh hi show karega
ON o.employee_id = e.employee_id

-- ! give me all orders and include employee details of employee who processed
-- ! that order and if it is directly coming from customer keep employee
-- ! details empty

SELECT o.status,
o.order_id,
e.email,
e.first_name
 FROM 
orders AS o
LEFT JOIN employees AS e -- left column dikhayega even if  employee id not there
ON o.employee_id = e.employee_id

SELECT o.status,
o.order_id,
e.email,
e.first_name
 FROM 
orders AS o
RIGHT JOIN employees AS e -- right column dikhayega even if employee id not there
ON o.employee_id = e.employee_id

SELECT o.status,
o.order_id,
e.email,
e.first_name
 FROM 
orders AS o
FULL OUTER JOIN employees AS e -- sab column dikhayega even if employee id not there
ON o.employee_id = e.employee_id

