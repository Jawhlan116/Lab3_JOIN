drop database if exists join_lab_db;
create database join_lab_db;

use join_lab_db;

create table customers(
customer_id int primary key auto_increment,
name varchar(50),
city varchar(50)
);

create table orders(
order_id int primary key auto_increment,
customer_id int,
order_date date,
foreign key(customer_id) references customers(customer_id)
);

create table products(
product_id int primary key auto_increment,
product_name varchar(50),
price decimal(10,2)
);

create table order_items(
item_id int primary key auto_increment,
order_id int,
product_id int,
quantity int,
foreign key(order_id) references orders(order_id),
foreign key(product_id) references products(product_id)
);

create table employees(
employee_id int primary key auto_increment,
name varchar(50),
manager_id int,
foreign key(manager_id) references employees(employee_id)
);

insert into customers(name, city) values
('Bat','Ulaanbaatar'),
('Sara','Darkhan'),
('Bold','Ulaanbaatar');

insert into orders(customer_id, order_date) values
(1,'2026-01-01'),
(1,'2026-01-05'),
(2,'2026-02-01');

insert into products(product_name, price) values
('Keyboard',120000),
('Mouse',80000),
('Monitor',600000);

insert into order_items(order_id, product_id, quantity) values
(1,1,1),
(1,2,2),
(2,3,1),
(3,1,1);

insert into employees(name, manager_id) values
('Manager A',NULL),
('Employee B',1),
('Employee C',1);

-- INNER JOIN

SELECT 
    c.name, o.order_id
FROM
    customers c
        INNER JOIN
    orders o ON c.customer_id = o.customer_id;

-- LEFT JOIN

SELECT 
    c.name, o.order_id
FROM
    customers c
        LEFT JOIN
    orders o ON c.customer_id = o.customer_id;

SELECT 
    c.name
FROM
    customers c
        LEFT JOIN
    orders o ON c.customer_id = o.customer_id
WHERE
    o.order_id IS NULL;

-- RIGHT JOIN

SELECT 
    c.name, o.order_id
FROM
    customers c
        RIGHT JOIN
    orders o ON c.customer_id = o.customer_id;

-- FULL JOIN

SELECT 
    c.name, o.order_id
FROM
    customers c
        LEFT JOIN
    orders o ON c.customer_id = o.customer_id 
UNION SELECT 
    c.name, o.order_id
FROM
    customers c
        RIGHT JOIN
    orders o ON c.customer_id = o.customer_id;

-- SELF JOIN

SELECT 
    e.name AS employee, m.name AS manager
FROM
    employees e
        LEFT JOIN
    employees m ON e.manager_id = m.employee_id;

-- JOIN + WHERE

SELECT 
    *
FROM
    orders o
        LEFT JOIN
    customers c ON o.customer_id = c.customer_id
WHERE
    c.city = 'Ulaanbaatar';

-- Олон хүснэгт JOIN

SELECT 
    c.name, p.product_name, oi.quantity
FROM
    customers c
        JOIN
    orders o ON c.customer_id = o.customer_id
        JOIN
    order_items oi ON o.order_id = oi.order_id
        JOIN
    products p ON oi.product_id = p.product_id;

-- CROSS JOIN

SELECT 
    c.name, p.product_name
FROM
    customers c
        CROSS JOIN
    products p;

-- Гэрийн даалгавар

-- 1.UNION vs UNION ALL

-- UNION

SELECT 
    c.name, o.order_id
FROM
    customers c
        LEFT JOIN
    orders o ON c.customer_id = o.customer_id 
UNION SELECT 
    c.name, o.order_id
FROM
    customers c
        RIGHT JOIN
    orders o ON c.customer_id = o.customer_id;
    
-- UNION ALL    

SELECT 
    c.name, o.order_id
FROM
    customers c
        LEFT JOIN
    orders o ON c.customer_id = o.customer_id 
UNION ALL SELECT 
    c.name, o.order_id
FROM
    customers c
        RIGHT JOIN
    orders o ON c.customer_id = o.customer_id;

-- 2. SELF JOIN

SELECT 
    e.name AS employee, m.name AS manager
FROM
    employees e
        LEFT JOIN
    employees m ON e.manager_id = m.employee_id;

-- Талбарын байрыг өөрчлөхөд:

SELECT 
    e.name AS employee, m.name AS manager
FROM
    employees e
        LEFT JOIN
    employees m ON m.manager_id = e.employee_id;















