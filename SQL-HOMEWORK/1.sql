Create database laptops;
use laptops;
Create table laptops_fetuares(brand varchar(50), model text, cpu text, frequency float, ram int , os text, price int);
INSERT INTO laptops_fetuares VALUES("Apple","MacBook pro","intel core i7",1.8,2,"ios",900);

INSERT INTO laptops_fetuares VALUES("Apple","MacBook Air","apple m2",1.24,1,"macOS",1100),
("HP", "Victus 15", "Intel Core i7", 2.29, 2, "Windows 11", 950),
("HP", "Pavilion 15", "AMD Ryzen 5", 1.75, 1, "Windows 11", 620),
("Lenovo", "ThinkPad X1 Carbon", "Intel Core i7", 1.12, 3, "Windows 11", 1450),
("Lenovo", "Legion 5", "AMD Ryzen 7", 2.4, 2, "Windows 11", 1150),
("Asus", "ROG Strix G16", "Intel Core i9", 2.5, 2, "Windows 11", 1600),
("Asus", "Zenbook 14", "Intel Core Ultra 7", 1.2, 2, "Windows 11", 1050),
("Dell", "XPS 13", "Intel Core i7", 1.17, 2, "Windows 11", 1250),
("Dell", "Inspiron 15", "Intel Core i5", 1.65, 1, "Ubuntu Linux", 580),
("Acer", "Nitro 5", "Intel Core i5", 2.5, 1, "Windows 11", 780),
("Acer", "Swift Go 14", "AMD Ryzen 7", 1.25, 1, "Windows 11", 740),
("MSI", "Katana 15", "Intel Core i7", 2.25, 2, "Windows 11", 1080),
("MSI", "Modern 14", "Intel Core i5", 1.4, 1, "FreeDOS", 540),
("Samsung", "Galaxy Book4 Pro", "Intel Core Ultra 7", 1.23, 2, "Windows 11", 1350),
("Huawei", "MateBook D16", "Intel Core i5", 1.68, 1, "Windows 11", 690),
("Microsoft", "Surface Laptop 5", "Intel Core i7", 1.29, 2, "Windows 11", 1190),
("Razer", "Blade 15", "Intel Core i9", 2.01, 2, "Windows 11", 2100),
("LG", "Gram 16", "Intel Core i7", 1.19, 3, "Windows 11", 1300),
("Xiaomi", "RedmiBook Pro 15", "AMD Ryzen 7", 1.8, 1, "Windows 11", 820);



SELECT * FROM laptops_fetuares;
+-----------+--------------------+--------------------+-----------+------+--------------+-------+
| brand     | model              | cpu                | frequency | ram  | os           | price |
+-----------+--------------------+--------------------+-----------+------+--------------+-------+
| Apple     | MacBook pro        | intel core i7      |       1.8 |    2 | ios          |   900 |
| Apple     | MacBook Air        | apple m2           |      1.24 |    1 | macOS        |  1100 |
| HP        | Victus 15          | Intel Core i7      |      2.29 |    2 | Windows 11   |   950 |
| HP        | Pavilion 15        | AMD Ryzen 5        |      1.75 |    1 | Windows 11   |   620 |
| Lenovo    | ThinkPad X1 Carbon | Intel Core i7      |      1.12 |    3 | Windows 11   |  1450 |
| Lenovo    | Legion 5           | AMD Ryzen 7        |       2.4 |    2 | Windows 11   |  1150 |
| Asus      | ROG Strix G16      | Intel Core i9      |       2.5 |    2 | Windows 11   |  1600 |
| Asus      | Zenbook 14         | Intel Core Ultra 7 |       1.2 |    2 | Windows 11   |  1050 |
| Dell      | XPS 13             | Intel Core i7      |      1.17 |    2 | Windows 11   |  1250 |
| Dell      | Inspiron 15        | Intel Core i5      |      1.65 |    1 | Ubuntu Linux |   580 |
| Acer      | Nitro 5            | Intel Core i5      |       2.5 |    1 | Windows 11   |   780 |
| Acer      | Swift Go 14        | AMD Ryzen 7        |      1.25 |    1 | Windows 11   |   740 |
| MSI       | Katana 15          | Intel Core i7      |      2.25 |    2 | Windows 11   |  1080 |
| MSI       | Modern 14          | Intel Core i5      |       1.4 |    1 | FreeDOS      |   540 |
| Samsung   | Galaxy Book4 Pro   | Intel Core Ultra 7 |      1.23 |    2 | Windows 11   |  1350 |
| Huawei    | MateBook D16       | Intel Core i5      |      1.68 |    1 | Windows 11   |   690 |
| Microsoft | Surface Laptop 5   | Intel Core i7      |      1.29 |    2 | Windows 11   |  1190 |
| Razer     | Blade 15           | Intel Core i9      |      2.01 |    2 | Windows 11   |  2100 |
| LG        | Gram 16            | Intel Core i7      |      1.19 |    3 | Windows 11   |  1300 |
| Xiaomi    | RedmiBook Pro 15   | AMD Ryzen 7        |       1.8 |    1 | Windows 11   |   820 |
+-----------+--------------------+--------------------+-----------+------+--------------+-------+


SELECT * FROM laptops_fetuares WHERE price=(SELECT MAX(price) FROM laptops_fetuares);
+-------+----------+---------------+-----------+------+------------+-------+
| brand | model    | cpu           | frequency | ram  | os         | price |
+-------+----------+---------------+-----------+------+------------+-------+
| Razer | Blade 15 | Intel Core i9 |      2.01 |    2 | Windows 11 |  2100 |
+-------+----------+---------------+-----------+------+------------+-------+


SELECT * from laptops_fetuares where price=(SELECT min(price) from laptops_fetuares);
+-------+-----------+---------------+-----------+------+---------+-------+
| brand | model     | cpu           | frequency | ram  | os      | price |
+-------+-----------+---------------+-----------+------+---------+-------+
| MSI   | Modern 14 | Intel Core i5 |       1.4 |    1 | FreeDOS |   540 |
+-------+-----------+---------------+-----------+------+---------+-------+


SELECT frequency from laptops_fetuares where price BETWEEN 400 and 1000 AND cpu like "%intel%";
+-----------+
| frequency |
+-----------+
|       1.8 |
|      2.29 |
|      1.65 |
|       2.5 |
|       1.4 |
|      1.68 |
+-----------+


SELECT * FROM laptops_fetuares where brand like "Apple"; --Apple modelidagi laptoplarni chiqardik
+-------+-------------+---------------+-----------+------+-------+-------+
| brand | model       | cpu           | frequency | ram  | os    | price |
+-------+-------------+---------------+-----------+------+-------+-------+
| Apple | MacBook pro | intel core i7 |       1.8 |    2 | ios   |   900 |
| Apple | MacBook Air | apple m2      |      1.24 |    1 | macOS |  1100 |
+-------+-------------+---------------+-----------+------+-------+-------+

SELECT count(*) as soni FROM laptops_fetuares where brand like "Apple"; -- count(*)  bilan sonini chiqarib bera olamiz
+------+
| soni |
+------+
|    2 |
+------+

 update laptops_fetuares set ram=8 where brand="acer" -- here men ram=8 bo'lmagani uchun tableda ram 8 ga o'zgartirdim acer ni
 +-----------+--------------------+--------------------+-----------+------+--------------+-------+
| brand     | model              | cpu                | frequency | ram  | os           | price |
+-----------+--------------------+--------------------+-----------+------+--------------+-------+
| Apple     | MacBook pro        | intel core i7      |       1.8 |    2 | ios          |   900 |
| Apple     | MacBook Air        | apple m2           |      1.24 |    1 | macOS        |  1100 |
| HP        | Victus 15          | Intel Core i7      |      2.29 |    2 | Windows 11   |   950 |
| HP        | Pavilion 15        | AMD Ryzen 5        |      1.75 |    1 | Windows 11   |   620 |
| Lenovo    | ThinkPad X1 Carbon | Intel Core i7      |      1.12 |    3 | Windows 11   |  1450 |
| Lenovo    | Legion 5           | AMD Ryzen 7        |       2.4 |    2 | Windows 11   |  1150 |
| Asus      | ROG Strix G16      | Intel Core i9      |       2.5 |    2 | Windows 11   |  1600 |
| Asus      | Zenbook 14         | Intel Core Ultra 7 |       1.2 |    2 | Windows 11   |  1050 |
| Dell      | XPS 13             | Intel Core i7      |      1.17 |    2 | Windows 11   |  1250 |
| Dell      | Inspiron 15        | Intel Core i5      |      1.65 |    1 | Ubuntu Linux |   580 |
| Acer      | Nitro 5            | Intel Core i5      |       2.5 |    8 | Windows 11   |   780 |
| Acer      | Swift Go 14        | AMD Ryzen 7        |      1.25 |    8 | Windows 11   |   740 |
| MSI       | Katana 15          | Intel Core i7      |      2.25 |    2 | Windows 11   |  1080 |
| MSI       | Modern 14          | Intel Core i5      |       1.4 |    1 | FreeDOS      |   540 |
| Samsung   | Galaxy Book4 Pro   | Intel Core Ultra 7 |      1.23 |    2 | Windows 11   |  1350 |
| Huawei    | MateBook D16       | Intel Core i5      |      1.68 |    1 | Windows 11   |   690 |
| Microsoft | Surface Laptop 5   | Intel Core i7      |      1.29 |    2 | Windows 11   |  1190 |
| Razer     | Blade 15           | Intel Core i9      |      2.01 |    2 | Windows 11   |  2100 |
| LG        | Gram 16            | Intel Core i7      |      1.19 |    3 | Windows 11   |  1300 |
| Xiaomi    | RedmiBook Pro 15   | AMD Ryzen 7        |       1.8 |    1 | Windows 11   |   820 |
+-----------+--------------------+--------------------+-----------+------+--------------+-------+

select * from laptops_fetuares where ram = 8 and  os like "%windows%" and brand like "%Asus%" ORDER BY price;
+-------+---------------+--------------------+-----------+------+------------+-------+
| brand | model         | cpu                | frequency | ram  | os         | price |
+-------+---------------+--------------------+-----------+------+------------+-------+
| Asus  | Zenbook 14    | Intel Core Ultra 7 |       1.2 |    8 | Windows 11 |  1050 |
| Asus  | ROG Strix G16 | Intel Core i9      |       2.5 |    8 | Windows 11 |  1600 |
+-------+---------------+--------------------+-----------+------+------------+-------+