CREATE TABLE IF NOT EXISTS author(
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS genre(
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS book(
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50),
    price INT,
    miqdor INT,
    a_id INT,
    g_id INT,
    FOREIGN KEY (a_id) REFERENCES author(id) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (g_id) REFERENCES genre(id) ON DELETE CASCADE ON UPDATE CASCADE
);

INSERT INTO author(name) VALUES("G'ofur G'ulom"), ("Toxir Malik"), ("Alisher Navoiy"), ("SaidAhmad");

INSERT INTO genre(name) VALUES("Sarguzasht"), ("Badiiy"), ("Tarixiy");

INSERT INTO book(name,price,miqdor,a_id,g_id) VALUES
                                    ("Shum bola", 50000, 3, 1, 1),
                                    ("Dunyoning Ishlari", 5000, 1, 2, 2),
                                    ("Ufq", 60000, 2, 3, 1),
                                    ("O'tgan kunlar", 70000, 8, 4, 3),
                                    ("Ikki eshik orasi", 66000, 2, 2, 2),
                                    ("Shaytanat", 90000, 1, 1, 2),
                                    ("Sen yetim emassan", 89000, 4, 1, 3),
                                    ("Bahor qaytmaydi", 12000, 5, 3, 3),
                                    ("Hamsa", 15000, 30, 2, 2),
                                    ("Ming bir kecha", 76000, 2, 4, 1);



SELECT * FROM book AS b INNER JOIN author AS a ON b.a_id = a.id;
+----+-------------------+-------+--------+------+------+----+----------------+
| id | name              | price | miqdor | a_id | g_id | id | name           |
+----+-------------------+-------+--------+------+------+----+----------------+
|  1 | Shum bola         | 50000 |      3 |    1 |    1 |  1 | G'ofur G'ulom  |
|  6 | Shaytanat         | 90000 |      1 |    1 |    2 |  1 | G'ofur G'ulom  |
|  7 | Sen yetim emassan | 89000 |      4 |    1 |    3 |  1 | G'ofur G'ulom  |
|  2 | Dunyoning Ishlari |  5000 |      1 |    2 |    2 |  2 | Toxir Malik    |
|  5 | Ikki eshik orasi  | 66000 |      2 |    2 |    2 |  2 | Toxir Malik    |
|  9 | Hamsa             | 15000 |     30 |    2 |    2 |  2 | Toxir Malik    |
|  3 | Ufq               | 60000 |      2 |    3 |    1 |  3 | Alisher Navoiy |
|  8 | Bahor qaytmaydi   | 12000 |      5 |    3 |    3 |  3 | Alisher Navoiy |
|  4 | Otgan kunlar      | 70000 |      8 |    4 |    3 |  4 | SaidAhmad      |
| 10 | Ming bir kecha    | 76000 |      2 |    4 |    1 |  4 | SaidAhmad      |
+----+-------------------+-------+--------+------+------+----+----------------+


select a.name , g.name as janr from  book as b 
inner join genre as g on b.g_id=g.id
inner join author as a on b.a_id=a.id where a.name like "%Navoiy%";
--- agar 2 ta 3 ta table larni ham bir biriga qo'shishni istasak ketma ket join deb ketaveramiz 
+----------------+------------+
| name           | janr       |
+----------------+------------+
| Alisher Navoiy | Sarguzasht |
| Alisher Navoiy | Tarixiy    |
+----------------+------------+

select a.name , g.name as janr from  book as b 
inner join genre as g on b.g_id=g.id
inner join author as a on b.a_id=a.id;

+----------------+------------+
| name           | janr       |
+----------------+------------+
| G'ofur G'ulom  | Sarguzasht |
| Alisher Navoiy | Sarguzasht |
| SaidAhmad      | Sarguzasht |
| Toxir Malik    | Badiiy     |
| Toxir Malik    | Badiiy     |
| G'ofur G'ulom  | Badiiy     |
| Toxir Malik    | Badiiy     |
| SaidAhmad      | Tarixiy    |
| G'ofur G'ulom  | Tarixiy    |
| Alisher Navoiy | Tarixiy    |
+----------------+------------+

select a.name, g.name as janr, count(*) as soni from book as b 
inner join genre as g on b.g_id=g.id
inner join author as a on b.a_id=a.id group by a.name, g.name;

+----------------+------------+------+
| name           | janr       | soni |
+----------------+------------+------+
| G'ofur G'ulom  | Sarguzasht |    1 |
| Alisher Navoiy | Sarguzasht |    1 |
| SaidAhmad      | Sarguzasht |    1 |
| Toxir Malik    | Badiiy     |    3 |
| G'ofur G'ulom  | Badiiy     |    1 |
| SaidAhmad      | Tarixiy    |    1 |
| G'ofur G'ulom  | Tarixiy    |    1 |
| Alisher Navoiy | Tarixiy    |    1 |
+----------------+------------+------+

select g. name , count(*) as soni from book as b 
join genre as g on b.g_id=g.id
join author as a on b.a_id=a.id group by g.name order by soni desc limit 1;  


+--------+------+
| name   | soni |
+--------+------+
| Badiiy |    4 |
+--------+------+

select a.name, g.name as janr, count(*) as soni from book as b 
join genre as g on b.g_id=g.id
join author as a on b.a_id=a.id group by a.id, a.name , g.name 
having COUNT(*) >= all (
    SELECT COUNT(*) 
    FROM book AS b2
    WHERE b2.a_id = a.id
    GROUP BY b2.g_id
);

+----------------+------------+------+
| name           | janr       | soni |
+----------------+------------+------+
| Toxir Malik    | Badiiy     |    3 |
| G'ofur G'ulom  | Sarguzasht |    1 |
| Alisher Navoiy | Sarguzasht |    1 |
| SaidAhmad      | Sarguzasht |    1 |
+----------------+------------+------+

--- bu yerda miqdor i eng kam qolgani eng ko'p sotillgan deb hisobladim 
select a.name, min(b.miqdor) as qoldi from book as b 
join author as a on b.a_id=a.id
join genre as g on b.g_id=g.id group by a.name having qoldi=(select min(miqdor) from book);

+---------------+-------+
| name          | qoldi |
+---------------+-------+
| G'ofur G'ulom |     1 |
| Toxir Malik   |     1 |
+---------------+-------+

