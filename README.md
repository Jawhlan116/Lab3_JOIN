# Lab 3 JOIN Гэрийн даалгавар

## Дасгал №1 UNION vs UNION ALL vs CROSS JOIN
### Union
```bash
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
```

![Project Screenshot](images/union.png)
### Union All
```bash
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
```
![Project Screenshot](images/union_all.png)
### Cross join
```bash
SELECT 
    c.name, o.order_id
FROM
    customers c
        CROSS JOIN
    orders o;
```
![Project Screenshot](images/cross_join.png)

#### Тайлбар:
Union нь 2 Select үйлдлийг нийлүүлж гаргахдаа давхцсан мөрүүдийг нэг л удаа гаргадаг бол Union All нь давхцсан мөрүүдийг бүгдийг нь гаргадаг. Харин Cross JOIN нь эхний хүснэгтийн мөр бүрийг хоёрдох хүснэгтийн мөр бүртэй холбож гаргадаг.

## Дасгал №2 SELF JOIN

### Self join

```bash
SELECT 
    e.name AS employee, m.name AS manager
FROM
    employees e
        LEFT JOIN
    employees m ON e.manager_id = m.employee_id;
```
![Project Screenshot](images/self_join_1.png)

### Self join Alias-ийг өөрчлөх үед:

```bash
SELECT 
    e.name AS employee, m.name AS manager
FROM
    employees m
        LEFT JOIN
    employees e ON e.manager_id = m.employee_id;
```
![Project Screenshot](images/self_join_2.png)

#### Тайлбар:
Alias-ийг өөрчлөхөд өгөгдлийг хүснэгтүүдээс авч буй дараалал өөрчлөгдөж эхлээд manager биш ажилчид(employees) гарч ирж байна. Хүснэгтүүдийн дараалал буруу болсон тул manager хэсэгт нь ажилчид буруугаар гарч ирнэ.


## Дасгал №3 Олон хүснэгтийн харьцаа
### customer->orders->order_items
```bash
SELECT 
    c.name, o.order_date, o.order_id, oi.quantity
FROM
    customers c
        JOIN
    orders o ON c.customer_id = o.customer_id
        JOIN
    order_items oi ON o.order_id = oi.order_id;
```
![Project Screenshot](images/multiple.png)
#### Тайлбар:
Customer хүснэгтэд order_items хүснэгттэй холбогдох багана байхгүй тул эхлээд orders хүснэгттэй холбож байна. Үүний дараа orders болон order_items 2 хүснэгтэд дундын багана байгаа тул одоо order_items хүснэгттэй холбоно.

## Дасгал №4 orders ба products-ийн холбоо
###
![Project Screenshot](images/diagram.png)

#### Тайлбар:

orders ба products хүснэгтэд түгээмэл багана байхгүй ч order_items хүснэгт нь холбоос хүснэгт тул энэ хоёр хүснэгт order_items хүснэгтээр холбогдоно. 
