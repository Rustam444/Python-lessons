CREATE DATABASE if not exists electronics_db;
 use electronics_db;

 create table if not exists electronics(id int auto_increment primary key,
 category varchar(50),
 brand varchar(50),
 model varchar(100),
 price decimal(10,2),
 discount int);

insert into electronics(category,brand,model,price,discount) values("smartfon","apple","iphone 15 pro", 1199.99,5),
('Noutbuk', 'Asus', 'ROG Strix G16', 1450.00, 10),
('Televizor', 'Samsung', 'Neo QLED 4K 55"', 1300.50, 15),
('Quloqchin', 'Sony', 'WH-1000XM5', 349.99, 0),
('Planshet', 'Xiaomi', 'Pad 6', 320.00, 8),
('Smart-soat', 'Garmin', 'Fenix 7X Pro', 899.00, 12);

+----+------------+---------+-----------------+---------+----------+
| id | category   | brand   | model           | price   | discount |
+----+------------+---------+-----------------+---------+----------+
|  1 | smartfon   | apple   | iphone 15 pro   | 1199.99 |        5 |
|  2 | Noutbuk    | Asus    | ROG Strix G16   | 1450.00 |       10 |
|  3 | Televizor  | Samsung | Neo QLED 4K 55  | 1300.50 |       15 |
|  4 | Quloqchin  | Sony    | WH-1000XM5      |  349.99 |        0 |
|  5 | Planshet   | Xiaomi  | Pad 6           |  320.00 |        8 |
|  6 | Smart-soat | Garmin  | Fenix 7X Pro    |  899.00 |       12 |
+----+------------+---------+-----------------+---------+----------+


select * from electronics where price>1500 order by price desc;

+----+------------+---------+-----------------+---------+----------+
| id | category   | brand   | model           | price   | discount |
+----+------------+---------+-----------------+---------+----------+
|  2 | Noutbuk    | Asus    | ROG Strix G16   | 1450.00 |       10 |
|  3 | Televizor  | Samsung | Neo QLED 4K 55  | 1300.50 |       15 |
|  1 | smartfon   | apple   | iphone 15 pro   | 1199.99 |        5 |
|  6 | Smart-soat | Garmin  | Fenix 7X Pro    |  899.00 |       12 |
|  4 | Quloqchin  | Sony    | WH-1000XM5      |  349.99 |        0 |
|  5 | Planshet   | Xiaomi  | Pad 6           |  320.00 |        8 |
+----+------------+---------+-----------------+---------+----------+

select * from electronics where brand like "%apple%" or brand like "%samsung%" or brand like "%dell%";

+----+-----------+---------+-----------------+---------+----------+
| id | category  | brand   | model           | price   | discount |
+----+-----------+---------+-----------------+---------+----------+
|  1 | smartfon  | apple   | iphone 15 pro   | 1199.99 |        5 |
|  3 | Televizor | Samsung | Neo QLED 4K 55  | 1300.50 |       15 |
+----+-----------+---------+-----------------+---------+----------+

select * from electronics order by discount desc limit 5;

+----+------------+---------+-----------------+---------+----------+
| id | category   | brand   | model           | price   | discount |
+----+------------+---------+-----------------+---------+----------+
|  3 | Televizor  | Samsung | Neo QLED 4K 55  | 1300.50 |       15 |
|  6 | Smart-soat | Garmin  | Fenix 7X Pro    |  899.00 |       12 |
|  2 | Noutbuk    | Asus    | ROG Strix G16   | 1450.00 |       10 |
|  5 | Planshet   | Xiaomi  | Pad 6           |  320.00 |        8 |
|  1 | smartfon   | apple   | iphone 15 pro   | 1199.99 |        5 |
+----+------------+---------+-----------------+---------+----------+

select brand, count(*) as soni from electronics group by brand;

 +---------+------+
| brand   | soni |
+---------+------+
| apple   |    1 |
| Asus    |    1 |
| Samsung |    1 |
| Sony    |    1 |
| Xiaomi  |    1 |
| Garmin  |    1 |
+---------+------+


