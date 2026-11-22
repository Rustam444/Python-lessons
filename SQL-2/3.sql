CREATE TABLE orders(
    id int auto_increment PRIMARY KEY,
    product varchar(50),
    order_year int,
    price int
);
insert into orders(product,order_year,price) values("laptop",2023,1200),
                                                    ("Laptop", 2023, 950),
                                                    ("Laptop", 2024, 1500),
                                                    ("Phone", 2023, 800),
                                                    ("Phone", 2024, 900),
                                                    ("Tablet", 2024, 600);
                                                
+----+---------+------------+-------+
| id | product | order_year | price |
+----+---------+------------+-------+
|  1 | laptop  |       2023 |  1200 |
|  2 | Laptop  |       2023 |   950 |
|  3 | Laptop  |       2024 |  1500 |
|  4 | Phone   |       2023 |   800 |
|  5 | Phone   |       2024 |   900 |
|  6 | Tablet  |       2024 |   600 |
+----+---------+------------+-------+

select order_year, count(*) as soni from orders group by order_year;

+------------+------+
| order_year | soni |
+------------+------+
|       2023 |    3 |
|       2024 |    3 |
+------------+------+

select product, avg(price) as ortacha_narx from orders group by product;

+---------+--------------+
| product | ortacha_narx |
+---------+--------------+
| laptop  |    1216.6667 |
| Phone   |     850.0000 |
| Tablet  |     600.0000 |
+---------+--------------+

select product, order_year from orders where order_year in (2023);

+---------+------------+
| product | order_year |
+---------+------------+
| laptop  |       2023 |
| Laptop  |       2023 |
| Phone   |       2023 |
+---------+------------+

select product, sum(price) as Jami_daromad from orders group by product having Jami_daromad>=2000;

+---------+--------------+
| product | Jami_daromad |
+---------+--------------+
| laptop  |         3650 |
+---------+--------------+

select product, order_year, sum(price) as daromad from orders group by product, order_year;

+---------+------------+---------+
| product | order_year | daromad |
+---------+------------+---------+
| laptop  |       2023 |    2150 |
| Laptop  |       2024 |    1500 |
| Phone   |       2023 |     800 |
| Phone   |       2024 |     900 |
| Tablet  |       2024 |     600 |
+---------+------------+---------+