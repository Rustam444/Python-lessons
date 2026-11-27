-- SELECT * FROM computer ORDER BY narx DESC LIMIT 1;
-- SELECT 
--     frequency 
-- FROM 
--     computer 
-- WHERE 
--     name LIKE "%Intel%" AND price BETWEEN 400 AND 1000;

-- ---------------------------

UPDATE students SET name="Parvoza" WHERE id IS NULL;
UPDATE students SET second="Parpiyeva", salary=5000 WHERE id IS NULL;
UPDATE students SET salary=0 WHERE MONTH(birth) IN (3,4,5);


DELETE FROM students;
DELETE FROM students WHERE id IS NULL;
DELETE FROM students ORDER BY salary DESC LIMIT 1;

-- ----------------------------

ALTER TABLE students ADD olma INT;
ALTER TABLE students ADD malina VARCHAR(50) FIRST;
ALTER TABLE students ADD taxta REAL AFTER second;

ALTER TABLE students DROP taxta;
ALTER TABLE students DROP malina,
                     DROP olma;

ALTER TABLE students MODIFY second VARCHAR(40);

ALTER TABLE students CHANGE name ism TEXT;

ALTER TABLE students RENAME TO talabalar;

ALTER TABLE talabalar ADD karam INT,
                      MODIFY id INT PRIMARY KEY,
                      CHANGE salary oylik INT;

-- -------------------------------------

CREATE TABLE IF NOT EXISTS students(
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    email VARCHAR(50) UNIQUE,
    age INT DEFAULT 18
);

INSERT INTO students VALUES(3, "Aziz", "aziz@gmail.com", 14);
INSERT INTO students(name, email, age) VALUES("Karim", "karim@gmail.com", 11);
INSERT INTO students(name, email) VALUES("Polvon", "pollvon@gmail.com");
INSERT INTO students(name, email) VALUES("Dosto", "polvon@gmail.com");

------------------------------------------------

CREATE TABLE university(
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    fakultet VARCHAR(50) NOT NULL,
    kurs INT DEFAULT 1,
    birth DATE,
    kontrakt INT NOT NULL
);

INSERT INTO university (name, fakultet, kurs, birth, kontrakt)
VALUES
('Aliyev Sardor', 'Dasturiy injiniring', 1, '2005-03-15', 12000000),
('Karimov Aziz', 'Kompyuter injiniringi', 2, '2004-07-22', 15000000),
('Rahimova Madina', 'Iqtisodiyot', 3, '2003-01-10', 11000000),
('Toshmatov Jasur', 'Axborot xavfsizligi', 1, '2005-11-05', 14000000),
('Ergasheva Malika', 'Dasturiy injiniring', 4, '2002-05-18', 16000000),
('Saidov Bekzod', 'Matematika', 2, '2004-09-12', 10000000),
('Abdullayeva Sevara', 'Iqtisodiyot', 1, '2005-02-28', 11500000),
('Nazarov Diyor', 'Kompyuter injiniringi', 3, '2003-12-01', 15000000),
('Ismoilova Dilnoza', 'Axborot xavfsizligi', 2, '2004-04-17', 14500000),
('Yusupov Muhammad', 'Dasturiy injiniring', 1, '2005-08-30', 12000000),
('Qodirova Nilufar', 'Matematika', 4, '2002-06-14', 10500000),
('Olimov Akmal', 'Iqtisodiyot', 2, '2004-10-25', 11000000),
('Hasanova Mohira', 'Kompyuter injiniringi', 3, '2003-03-09', 15500000),
('Sobirov Farrux', 'Axborot xavfsizligi', 1, '2005-07-19', 14000000),
('Mirzayeva Shaxnoza', 'Dasturiy injiniring', 2, '2004-01-31', 12500000),
('Tursunov Oybek', 'Matematika', 3, '2003-11-11', 10000000),
('Rasulova Madina', 'Iqtisodiyot', 4, '2002-09-20', 11500000),
('Hamidov Shoxrux', 'Kompyuter injiniringi', 1, '2005-04-08', 15000000),
('Aliyeva Zilola', 'Axborot xavfsizligi', 2, '2004-12-16', 14500000),
('Mahmudov Javohir', 'Dasturiy injiniring', 3, '2003-08-05', 13000000);


 SELECT * FROM university GROUP BY fakultet;
+----+-----------------+-----------------------+------+------------+----------+
| id | name            | fakultet              | kurs | birth      | kontrakt |
+----+-----------------+-----------------------+------+------------+----------+
|  1 | Aliyev Sardor   | Dasturiy injiniring   |    1 | 2005-03-15 | 12000000 |
|  2 | Karimov Aziz    | Kompyuter injiniringi |    2 | 2004-07-22 | 15000000 |
|  3 | Rahimova Madina | Iqtisodiyot           |    3 | 2003-01-10 | 11000000 |
|  4 | Toshmatov Jasur | Axborot xavfsizligi   |    1 | 2005-11-05 | 14000000 |
|  6 | Saidov Bekzod   | Matematika            |    2 | 2004-09-12 | 10000000 |
+----+-----------------+-----------------------+------+------------+----------+


SELECT fakultet, COUNT(*) FROM university GROUP BY fakultet;
+-----------------------+----------+
| fakultet              | COUNT(*) |
+-----------------------+----------+
| Dasturiy injiniring   |        5 |
| Kompyuter injiniringi |        4 |
| Iqtisodiyot           |        4 |
| Axborot xavfsizligi   |        4 |
| Matematika            |        3 |
+-----------------------+----------+


SELECT YEAR(birth), JSON_ARRAYAGG(name), JSON_ARRAYAGG(fakultet), JSON_ARRAYAGG(kurs) FROM university GROUP BY year(birth);
+-------------+---------------------------------------------------------------------------------------------------------------------+--------------------------------------------------------------------------------------------------------------------------------------+---------------------+
| YEAR(birth) | JSON_ARRAYAGG(name)                                                                                                 | JSON_ARRAYAGG(fakultet)                                                                                                              | JSON_ARRAYAGG(kurs) |
+-------------+---------------------------------------------------------------------------------------------------------------------+--------------------------------------------------------------------------------------------------------------------------------------+---------------------+
|        2002 | ["Ergasheva Malika", "Qodirova Nilufar", "Rasulova Madina"]                                                         | ["Dasturiy injiniring", "Matematika", "Iqtisodiyot"]                                                                                 | [4, 4, 4]           |
|        2003 | ["Rahimova Madina", "Nazarov Diyor", "Hasanova Mohira", "Tursunov Oybek", "Mahmudov Javohir"]                       | ["Iqtisodiyot", "Kompyuter injiniringi", "Kompyuter injiniringi", "Matematika", "Dasturiy injiniring"]                               | [3, 3, 3, 3, 3]     |
|        2004 | ["Karimov Aziz", "Saidov Bekzod", "Ismoilova Dilnoza", "Olimov Akmal", "Mirzayeva Shaxnoza", "Aliyeva Zilola"]      | ["Kompyuter injiniringi", "Matematika", "Axborot xavfsizligi", "Iqtisodiyot", "Dasturiy injiniring", "Axborot xavfsizligi"]          | [2, 2, 2, 2, 2, 2]  |
|        2005 | ["Aliyev Sardor", "Toshmatov Jasur", "Abdullayeva Sevara", "Yusupov Muhammad", "Sobirov Farrux", "Hamidov Shoxrux"] | ["Dasturiy injiniring", "Axborot xavfsizligi", "Iqtisodiyot", "Dasturiy injiniring", "Axborot xavfsizligi", "Kompyuter injiniringi"] | [1, 1, 1, 1, 1, 1]  |
+-------------+---------------------------------------------------------------------------------------------------------------------+--------------------------------------------------------------------------------------------------------------------------------------+---------------------+

SELECT kurs, SUM(kontrakt) AS foyda FROM university GROUP BY kurs;
+------+----------+
| kurs | foyda    |
+------+----------+
|    1 | 78500000 |
|    2 | 77500000 |
|    3 | 64500000 |
|    4 | 38000000 |
+------+----------+


SELECT MONTH(birth) AS oy, JSON_ARRAYAGG(name) AS name 
FROM university
GROUP BY MONTH(birth)
HAVING oy IN (3,4,5);
+------+------------------------------------------+
| oy   | name                                     |
+------+------------------------------------------+
|    3 | ["Aliyev Sardor", "Hasanova Mohira"]     |
|    4 | ["Ismoilova Dilnoza", "Hamidov Shoxrux"] |
|    5 | ["Ergasheva Malika"]                     |
+------+------------------------------------------+

SELECT kurs, COUNT(*) AS soni, AVG(kontrakt) AS ortacha 
FROM university
GROUP BY kurs
HAVING kurs % 2 = 0;