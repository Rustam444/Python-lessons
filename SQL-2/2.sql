CREATE DATABASE mahsulotlar;
USE mahsulotlar;
CREATE TABLE sales_basic(
    id int AUTO_INCREMENT PRIMARY KEY,
    product VARCHAR(50),
    quantity int,
    price int
);

insert into sales_basic(product,quantity,price) VALUES("Apple",5,3000),
                                                      ("Apple",2,3000),
                                                      ("banana",10,2000),
                                                      ("banana",3,2000),
                                                      ("orange",7,2500),
                                                      ("orange",4,2500);
+----+---------+----------+-------+
| id | product | quantity | price |
+----+---------+----------+-------+
|  1 | Apple   |        5 |  3000 |
|  2 | Apple   |        2 |  3000 |
|  3 | banana  |       10 |  2000 |
|  4 | banana  |        3 |  2000 |
|  5 | orange  |        7 |  2500 |
|  6 | orange  |        4 |  2500 |
+----+---------+----------+-------+

 select product, sum(quantity) as jami from sales_basic group by product;
 +---------+------+
| product | jami |
+---------+------+
| Apple   |    7 |
| banana  |   13 |
| orange  |   11 |
+---------+------+
 select product, avg(price) as ortacha from sales_basic group by product;

+---------+-----------+
| product | ortacha   |
+---------+-----------+
| Apple   | 3000.0000 |
| banana  | 2000.0000 |
| orange  | 2500.0000 |
+---------+-----------+

select product, sum(quantity) as natija from sales_basic GROUP BY product having sum(quantity)>5;
--- bu forla orqali ushbu natijani oldik yani having va where shrt uchhun ishlatiladi
+---------+--------+
| product | natija |
+---------+--------+
| Apple   |      7 |
| banana  |     13 |
| orange  |     11 |
+---------+--------+

select product, sum(quantity) as natija from sales_basic GROUP BY product having natija>5;

+---------+--------+
| product | natija |
+---------+--------+
| Apple   |      7 |
| banana  |     13 |
| orange  |     11 |
+---------+--------+