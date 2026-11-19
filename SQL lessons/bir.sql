-- SQL -> structured query language
    -- MySQL
    -- PostgreSQL
    -- Oracle 
    -- SQLite


SHOW DATABASES; -- Mavjd file larni qaytaradi 

CREATE DATABASE found234; -- Yangi file yaratadi 
CREATE DATABASE IF NOT EXISTS found234; -- Mavjud bo'lmasagina yaratgin
DROP DATABASE foun234; -- Ko'rsatilgan file ni o'chirib tashlaydi 
DROP DATABASE IF EXISTS foun234; -- Mavjud bo'lsagina o'chiradi
USE found234;

CREATE TABLE students(
    id INT,
    name VARCHAR(50),
    second TEXT,
    birth DATE,
    salary REAL
);

INSERT INTO students VALUES(1, "Aziz", "Karimov", "12.12.2012", 1200);
INSERT INTO students VALUES
                            (2, "Madamin", "Olimov", "01.01.2001", 2100),
                            (3, "Ali", "Valiyev", "03.03.2003", 2030),
                            (4, "Javlon", "Anvarov", "05.05.2005", 50),
                            (5, "Teshaboy", "Soliyev", "11.11.2011", 1111);
INSERT INTO students(name, second, birth) VALUES("Parvoz", "Parpiyev", "19.09.2009");

DROP TABLE students; -- Ko'rstilgan table ni o'chirib tashlaydi

SELECT 2+2;
+-----+
| 2+2 |
+-----+
|   4 |
+-----+


SELECT NOW();
+---------------------+
| NOW()               |
+---------------------+
| 2026-11-19 10:37:24 |
+---------------------+

SELECT CONCAT("Karim","Valiyev") AS full;
+--------------+
| full         |
+--------------+
| KarimValiyev |
+--------------+

SELECT CONCAT("Karim","Valiyev") AS full;
+--------------+
| full         |
+--------------+
| KarimValiyev |
+--------------+


SELECT * FROM students;
+------+----------+----------+------------+--------+
| id   | name     | second   | birth      | salary |
+------+----------+----------+------------+--------+
|    1 | Aziz     | Karimov  | 2012-12-20 |   1200 |
|    2 | Madamin  | Olimov   | 2001-01-20 |   2100 |
|    3 | Ali      | Valiyev  | 2003-03-20 |   2030 |
|    4 | Javlon   | Anvarov  | 2005-05-20 |     50 |
|    5 | Teshaboy | Soliyev  | 2011-11-20 |   1111 |
| NULL | Parvoz   | Parpiyev | 2019-09-20 |   NULL |
+------+----------+----------+------------+--------+


SELECT name, birth, salary FROM students;
+----------+------------+--------+
| name     | birth      | salary |
+----------+------------+--------+
| Aziz     | 2012-12-20 |   1200 |
| Madamin  | 2001-01-20 |   2100 |
| Ali      | 2003-03-20 |   2030 |
| Javlon   | 2005-05-20 |     50 |
| Teshaboy | 2011-11-20 |   1111 |
| Parvoz   | 2019-09-20 |   NULL |
+----------+------------+--------+


SELECT CONCAT(name, " ", second) AS full_name, YEAR(birth) FROM students;
+------------------+-------------+
| full_name        | YEAR(birth) |
+------------------+-------------+
| Aziz Karimov     |        2012 |
| Madamin Olimov   |        2001 |
| Ali Valiyev      |        2003 |
| Javlon Anvarov   |        2005 |
| Teshaboy Soliyev |        2011 |
| Parvoz Parpiyev  |        2019 |
+------------------+-------------+

SELECT * FROM students WHERE YEAR(birth)=2001 OR YEAR(birth)=2005 OR YEAR(birth)=2003;
SELECT * FROM students WHERE YEAR(birth) IN (2001, 2005, 2003);
+------+---------+---------+------------+--------+
| id   | name    | second  | birth      | salary |
+------+---------+---------+------------+--------+
|    2 | Madamin | Olimov  | 2001-01-20 |   2100 |
|    3 | Ali     | Valiyev | 2003-03-20 |   2030 |
|    4 | Javlon  | Anvarov | 2005-05-20 |     50 |
+------+---------+---------+------------+--------+

SELECT * FROM students WHERE salary BETWEEN 1000 AND 2000;
+------+----------+---------+------------+--------+
| id   | name     | second  | birth      | salary |
+------+----------+---------+------------+--------+
|    1 | Aziz     | Karimov | 2012-12-20 |   1200 |
|    5 | Teshaboy | Soliyev | 2011-11-20 |   1111 |
+------+----------+---------+------------+--------+

SELECT * FROM students WHERE salary IS NULL;
+------+--------+----------+------------+--------+
| id   | name   | second   | birth      | salary |
+------+--------+----------+------------+--------+
| NULL | Parvoz | Parpiyev | 2019-09-20 |   NULL |
+------+--------+----------+------------+--------+

SELECT * FROM students WHERE salary IS NOT NULL;
+------+----------+---------+------------+--------+
| id   | name     | second  | birth      | salary |
+------+----------+---------+------------+--------+
|    1 | Aziz     | Karimov | 2012-12-20 |   1200 |
|    2 | Madamin  | Olimov  | 2001-01-20 |   2100 |
|    3 | Ali      | Valiyev | 2003-03-20 |   2030 |
|    4 | Javlon   | Anvarov | 2005-05-20 |     50 |
|    5 | Teshaboy | Soliyev | 2011-11-20 |   1111 |
+------+----------+---------+------------+--------+

SELECT * FROM students WHERE MONTH(birth) IN (1,2,12);
+------+---------+---------+------------+--------+
| id   | name    | second  | birth      | salary |
+------+---------+---------+------------+--------+
|    1 | Aziz    | Karimov | 2012-12-20 |   1200 |
|    2 | Madamin | Olimov  | 2001-01-20 |   2100 |
+------+---------+---------+------------+--------+

SELECT * FROM students WHERE id%2!=0 AND salary<2000;
+------+----------+---------+------------+--------+
| id   | name     | second  | birth      | salary |
+------+----------+---------+------------+--------+
|    1 | Aziz     | Karimov | 2012-12-20 |   1200 |
|    5 | Teshaboy | Soliyev | 2011-11-20 |   1111 |
+------+----------+---------+------------+--------+


SELECT * FROM students WHERE name LIKE "a%";
+------+------+---------+------------+--------+
| id   | name | second  | birth      | salary |
+------+------+---------+------------+--------+
|    1 | Aziz | Karimov | 2012-12-20 |   1200 |
|    3 | Ali  | Valiyev | 2003-03-20 |   2030 |
+------+------+---------+------------+--------+

SELECT * FROM students WHERE name LIKE "%z";
+------+--------+----------+------------+--------+
| id   | name   | second   | birth      | salary |
+------+--------+----------+------------+--------+
|    1 | Aziz   | Karimov  | 2012-12-20 |   1200 |
| NULL | Parvoz | Parpiyev | 2019-09-20 |   NULL |
+------+--------+----------+------------+--------+

SELECT * FROM students WHERE name LIKE "%l%";
+------+--------+---------+------------+--------+
| id   | name   | second  | birth      | salary |
+------+--------+---------+------------+--------+
|    3 | Ali    | Valiyev | 2003-03-20 |   2030 |
|    4 | Javlon | Anvarov | 2005-05-20 |     50 |
+------+--------+---------+------------+--------+

SELECT * FROM students WHERE name LIKE "_l%";
+------+------+---------+------------+--------+
| id   | name | second  | birth      | salary |
+------+------+---------+------------+--------+
|    3 | Ali  | Valiyev | 2003-03-20 |   2030 |
+------+------+---------+------------+--------+

SELECT * FROM students WHERE name LIKE "____";
+------+------+---------+------------+--------+
| id   | name | second  | birth      | salary |
+------+------+---------+------------+--------+
|    1 | Aziz | Karimov | 2012-12-20 |   1200 |
+------+------+---------+------------+--------+

SELECT * FROM students WHERE name LIKE "_____%";
+------+----------+----------+------------+--------+
| id   | name     | second   | birth      | salary |
+------+----------+----------+------------+--------+
|    2 | Madamin  | Olimov   | 2001-01-20 |   2100 |
|    4 | Javlon   | Anvarov  | 2005-05-20 |     50 |
|    5 | Teshaboy | Soliyev  | 2011-11-20 |   1111 |
| NULL | Parvoz   | Parpiyev | 2019-09-20 |   NULL |
+------+----------+----------+------------+--------+

-----------------------------

SELECT * FROM students ORDER BY salary;
+------+----------+----------+------------+--------+
| id   | name     | second   | birth      | salary |
+------+----------+----------+------------+--------+
| NULL | Parvoz   | Parpiyev | 2019-09-20 |   NULL |
|    4 | Javlon   | Anvarov  | 2005-05-20 |     50 |
|    5 | Teshaboy | Soliyev  | 2011-11-20 |   1111 |
|    1 | Aziz     | Karimov  | 2012-12-20 |   1200 |
|    3 | Ali      | Valiyev  | 2003-03-20 |   2030 |
|    2 | Madamin  | Olimov   | 2001-01-20 |   2100 |
+------+----------+----------+------------+--------+

SELECT name, birth, salary FROM students ORDER BY salary DESC;
+----------+------------+--------+
| name     | birth      | salary |
+----------+------------+--------+
| Madamin  | 2001-01-20 |   2100 |
| Ali      | 2003-03-20 |   2030 |
| Aziz     | 2012-12-20 |   1200 |
| Teshaboy | 2011-11-20 |   1111 |
| Javlon   | 2005-05-20 |     50 |
| Parvoz   | 2019-09-20 |   NULL |
+----------+------------+--------+

SELECT * FROM students WHERE MONTH(birth) IN (1,2,12) ORDER BY salary DESC;
+------+---------+---------+------------+--------+
| id   | name    | second  | birth      | salary |
+------+---------+---------+------------+--------+
|    2 | Madamin | Olimov  | 2001-01-20 |   2100 |
|    1 | Aziz    | Karimov | 2012-12-20 |   1200 |
+------+---------+---------+------------+--------+

SELECT * FROM students ORDER BY name;
+------+----------+----------+------------+--------+
| id   | name     | second   | birth      | salary |
+------+----------+----------+------------+--------+
|    3 | Ali      | Valiyev  | 2003-03-20 |   2030 |
|    1 | Aziz     | Karimov  | 2012-12-20 |   1200 |
|    4 | Javlon   | Anvarov  | 2005-05-20 |     50 |
|    2 | Madamin  | Olimov   | 2001-01-20 |   2100 |
| NULL | Parvoz   | Parpiyev | 2019-09-20 |   NULL |
|    5 | Teshaboy | Soliyev  | 2011-11-20 |   1111 |
+------+----------+----------+------------+--------+