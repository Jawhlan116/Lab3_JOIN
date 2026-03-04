-- dasgal1
create database lesson2;
use lesson2;

-- dasgal2

create table boyfriend(
b_id int primary key auto_increment,
b_name varchar(30)
);

create table girlfriend(
g_id int primary key auto_increment,
g_name varchar(30),
b_id int null, foreign key(b_id) references boyfriend(b_id)
);

-- dasgal3

insert into boyfriend(b_name) values
('Шинэбаяр'),
('Мэндбаатар'),
('Буянхишиг'),
('Хатан-Илд'),
('Анар');

insert into girlfriend(g_name,b_id) values
('Марал',1),
('Номин',2);
insert into girlfriend(g_name) values
('Хонгорзул'),
('Чинцэцэг'),
('Санчирмаа'),
('Ариунмаа'),
('Анаржаргал');

-- dasgal4

select 
b.b_name as 'Найз хөвгүүний нэр', g.g_name as 'Найз охины нэр' 
from boyfriend b join girlfriend g on b.b_id=g.b_id;

-- dasgal5

select 
b.b_name as 'Найз хөвгүүний нэр', g.g_name as 'Найз охины нэр' 
from boyfriend b left join girlfriend g on b.b_id=g.b_id;

-- dasgal6 
select 
b.b_name as 'Найз хөвгүүний нэр', g.g_name as 'Найз охины нэр' 
from boyfriend b right join girlfriend g on b.b_id=g.b_id;

-- dasgal7
select
b.b_name as 'Найз хөвгүүний нэр', g.g_name as 'Найз охины нэр' 
from boyfriend b left join girlfriend g on b.b_id=g.b_id
union
select 
b.b_name as 'Найз хөвгүүний нэр', g.g_name as 'Найз охины нэр' 
from boyfriend b right join girlfriend g on b.b_id=g.b_id;

-- dasgal8
SELECT 
    b.b_id, b.b_name
FROM
    boyfriend b
        LEFT JOIN
    girlfriend g ON b.b_id = g.b_id
WHERE
    g.b_id IS NULL;

-- dasgal9
SELECT 
    g.g_id, g.g_name
FROM
    boyfriend b
        right JOIN
    girlfriend g ON b.b_id = g.b_id
WHERE
    g.b_id IS NULL;


