CREATE table talabalar(id int, ismi VARCHAR(50), tugilgan_sana DATE, bahosi real);
INSERT INTO talabalar VALUES
(1, "Rustam", "2005-11-01", 100),
(2, "Elbek", "2005-03-09", 100),
(3, "Alisher", "2004-08-03", 70),
(4, "Karim", "2012-12-12", 30),
(5, "Olim", "2009-01-13", 12),
(6, "Yahyo", "2018-01-21", 56),
(7, "Charos", "2000-11-11", 88),
(8, "Durdona", "1997-03-08", 95),
(9, "Ali", "1995-05-23", 65);
mysql> select * from talabalar;
+------+---------+---------------+--------+
| id   | ismi    | tugilgan_sana | bahosi |
+------+---------+---------------+--------+
|    1 | Rustam  | 2005-11-01    |    100 |
|    2 | Elbek   | 2005-03-09    |    100 |
|    3 | Alisher | 2004-08-03    |     70 |
|    4 | Karim   | 2012-12-12    |     30 |
|    5 | Olim    | 2009-01-13    |     12 |
|    6 | Yahyo   | 2018-01-21    |     56 |
|    7 | Charos  | 2000-11-11    |     88 |
|    8 | Durdona | 1997-03-08    |     95 |
|    9 | Ali     | 1995-05-23    |     65 |
+------+---------+---------------+--------+
SELECT * FROM talabalar where MONTH(tugilgan_sana) in (01,02,12);

+------+-------+---------------+--------+
| id   | ismi  | tugilgan_sana | bahosi |
+------+-------+---------------+--------+
|    4 | Karim | 2012-12-12    |     30 |
|    5 | Olim  | 2009-01-13    |     12 |
|    6 | Yahyo | 2018-01-21    |     56 |
+------+-------+---------------+--------+

SELECT * FROM talabalar where ismi like "%m";

+------+--------+---------------+--------+
| id   | ismi   | tugilgan_sana | bahosi |
+------+--------+---------------+--------+
|    1 | Rustam | 2005-11-01    |    100 |
|    4 | Karim  | 2012-12-12    |     30 |
|    5 | Olim   | 2009-01-13    |     12 |
+------+--------+---------------+--------+

SELECT * FROM talabalar where bahosi between 90 and 100 ORDER BY ismi;
+------+---------+---------------+--------+
| id   | ismi    | tugilgan_sana | bahosi |
+------+---------+---------------+--------+
|    8 | Durdona | 1997-03-08    |     95 |
|    2 | Elbek   | 2005-03-09    |    100 |
|    1 | Rustam  | 2005-11-01    |    100 |
+------+---------+---------------+--------+

SELECT * FROM talabalar where bahosi BETWEEN 70 and 90 ORDER by YEAR(tugilgan_sana) DESC;
+------+---------+---------------+--------+
| id   | ismi    | tugilgan_sana | bahosi |
+------+---------+---------------+--------+
|    3 | Alisher | 2004-08-03    |     70 |
|    7 | Charos  | 2000-11-11    |     88 |
+------+---------+---------------+--------+
SELECT * FROM talabalar where bahosi BETWEEN 60 and 70 ORDER by YEAR(tugilgan_sana);
+------+---------+---------------+--------+
| id   | ismi    | tugilgan_sana | bahosi |
+------+---------+---------------+--------+
|    9 | Ali     | 1995-05-23    |     65 |
|    3 | Alisher | 2004-08-03    |     70 |
+------+---------+---------------+--------+