create database if not exists talabalar;
use talabalar;

create table if not exists students(id int auto_increment primary key,
ism varchar(50),
tel varchar(50));

insert into students(ism, tel) values("Rustam", 908984311),
("Alisher", 789998790),
("Rustam", 567776756),
("shohista", 758908780),
("Karim",7856579089),
("Rustam", 6785679870),
("Alisher", 890009876);

+----+----------+------------+
| id | ism      | tel        |
+----+----------+------------+
|  1 | Rustam   |  908984311 |
|  2 | Alisher  |  789998790 |
|  3 | Rustam   |  567776756 |
|  4 | shohista |  758908780 |
|  5 | Karim    | 7856579089 |
|  6 | Rustam   | 6785679870 |
|  7 | Alisher  |  890009876 |
+----+----------+------------+

select ism, json_arrayagg(tel) as tel from students group by ism;

+----------+------------------------------------------+
| ism      | tel                                      |
+----------+------------------------------------------+
| Alisher  | ["789998790", "890009876"]               |
| Karim    | ["7856579089"]                           |
| Rustam   | ["908984311", "567776756", "6785679870"] |
| shohista | ["758908780"]                            |
+----------+------------------------------------------+

create table books(id int auto_increment primary key,
s_id int,
names varchar(50),
soni int);

insert into books(s_id, names, soni) values(1,"sariq devni minib",2),
(2, "olmani tagiga olma tushadi", 1),
(7, "boy bo'lish kaliti", 4),
(5, "omadlini actionlari", 3),
(1, "atomic habits", 10);

+----+------+----------------------------+------+
| id | s_id | names                      | soni |
+----+------+----------------------------+------+
|  1 |    1 | sariq devni minib          |    2 |
|  2 |    2 | olmani tagiga olma tushadi |    1 |
|  3 |    7 | boy bo lish kaliti         |    4 |
|  4 |    5 | omadlini actionlari        |    3 |
|  5 |    1 | atomic habits              |   10 |
+----+------+----------------------------+------+

select s.id, ism, json_arrayagg(tel) as tel, json_arrayagg(names) as kitoblar from students as s inner join books as b on s.id=b.s_id group by s.id;

+----+---------+----------------------------+----------------------------------------+
| id | ism     | tel                        | kitoblar                               |
+----+---------+----------------------------+----------------------------------------+
|  1 | Rustam  | ["908984311", "908984311"] | ["sariq devni minib", "atomic habits"] |
|  2 | Alisher | ["789998790"]              | ["olmani tagiga olma tushadi"]         |
|  5 | Karim   | ["7856579089"]             | ["omadlini actionlari"]                |
|  7 | Alisher | ["890009876"]              | ["boy bo'lish kaliti"]                 |
+----+---------+----------------------------+----------------------------------------+

