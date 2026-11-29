-- ! CREATE, ALTER, DROP, TRUNCATE are called Data Definition Language

CREATE TABLE departments(
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(50) NOT NULL
) CREATE TABLE employees(
    employee_id SERIAL PRIMARY KEY,
    job_title VARCHAR(50) NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(50) NOT NULL UNIQUE,
    phone VARCHAR(10),
    bio TEXT,
    salary INT CHECK(salary > 0),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    hire_date DATE NOT NULL,
    last_login TIMESTAMP,
    employee_status VARCHAR(20) NOT NULL DEFAULT 'active' CHECK(
        employee_status IN ('active', 'no_leave', 'terminated')
    ),
    -- providing fixed enum for an employee status
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    department_id INT REFERENCES departments(department_id),
    -- taken reference from an deepartment table  
    manager_id INT REFERENCES employees(employee_id) -- self references
)
INSERT INTO departments (department_name)
VALUES ('Engineering'),
    ('Sales'),
    ('Human Resources'),
    ('Marketing'),
    ('Finance');
INSERT INTO employees (
        job_title,
        first_name,
        last_name,
        email,
        phone,
        bio,
        salary,
        is_active,
        hire_date,
        last_login,
        employee_status,
        department_id,
        manager_id
    )
VALUES (
        'Tech Lead',
        'Rahul',
        'Sharma',
        'rahul@example.com',
        '9876543210',
        'Senior Developer',
        90000,
        TRUE,
        '2020-01-15',
        NOW(),
        'active',
        1,
        NULL
    ),
    (
        'Frontend Dev',
        'Amit',
        'Verma',
        'amit@example.com',
        '9876543211',
        'React Specialist',
        60000,
        TRUE,
        '2021-05-10',
        NOW(),
        'active',
        1,
        1
    ),
    (
        'Sales Manager',
        'Priya',
        'Singh',
        'priya@example.com',
        '9876543212',
        'Sales Head',
        80000,
        TRUE,
        '2019-11-20',
        NOW(),
        'active',
        2,
        NULL
    ),
    (
        'Sales Exec',
        'Neha',
        'Gupta',
        'neha@example.com',
        '9876543213',
        'Field Sales',
        45000,
        TRUE,
        '2022-03-01',
        NOW(),
        'active',
        2,
        3
    ),
    (
        'HR Specialist',
        'Rohan',
        'Patel',
        'rohan@example.com',
        '9876543214',
        'Recruiter',
        50000,
        FALSE,
        '2023-07-15',
        NOW(),
        'no_leave',
        3,
        NULL
    );
SELECT *
FROM employees,
    departments DROP TABLE department --to delete a table
ALTER TABLE employees
ADD COLUMN internal_note VARCHAR(500) DEFAULT 'N/A NOT NULL'
SELECT *
FROM employees
ALTER TABLE employees
    RENAME COLUMN internal_note TO hr_note
ALTER TABLE employees DROP COLUMN hr_note DROP TABLE employees DROP TABLE departments