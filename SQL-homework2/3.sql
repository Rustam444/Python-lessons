create database transport;

use transport;

create table routes(id int auto_increment primary key,
                            route_number varchar(10) not null,
                            start_point varchar(50) not null,
                            end_point varchar(50) not null,
                            duration_min int not null,
                            distance_km decimal(5,1) not null,
                            ticket_price decimal(5,2) not null,
                            bus_type varchar(20) not null);

insert into routes(route_number,start_point,end_point,duration_min,distance_km,ticket_price,bus_type) values("2","chilonzor 25-daha","ekobozor",55,18.5,2.10,"yutong"),
("14","toshkent vokzali","TTZ",45,15.2,2.00,"mersedez-benz"),
("24", "Yunusobod 6-daha", "TTZ", 40, 14.0, 1.70, "MAN"),
("38", "Sergeli 7-daha", "Chorsu", 60, 21.3, 2.00, "Yutong"),
("46", "Sergeli 12-daha", "Erkin qo'rg'oni", 35, 11.4, 1.70, "Isuzu"),
("51", "Yunusobod 6-daha", "Beshyog'och", 42, 13.8, 2.00, "Mercedes-Benz"),
("58", "Do'stlik metrosi", "Ekobozor", 50, 16.7, 2.00, "Yutong"),
("67", "Yunusobod 19-daha", "Xalqaro aeroport", 52, 17.5, 2.50, "MAN"),
("72", "Jomi maydoni", "Aviasozlar", 48, 16.0, 2.00, "Mercedes-Benz"),
("85", "Qoraqamish 2/4", "Chorsu", 30, 9.5, 1.70, "Isuzu"),
("93", "Yunusobod 9-daha", "Qo'yliq dehqon bozori", 65, 23.4, 2.00, "Yutong"),
("131", "Do'stlik-2 massivi", "Olimpiya dahasi", 70, 24.8, 2.00, "Yutong");

+----+--------------+--------------------+-----------------------+--------------+-------------+--------------+---------------+
| id | route_number | start_point        | end_point             | duration_min | distance_km | ticket_price | bus_type      |
+----+--------------+--------------------+-----------------------+--------------+-------------+--------------+---------------+
|  1 | 2            | chilonzor 25-daha  | ekobozor              |           55 |        18.5 |         2.00 | yutong        |
|  2 | 14           | toshkent vokzali   | TTZ                   |           45 |        15.2 |         2.10 | mersedez-benz |
|  3 | 24           | Yunusobod 6-daha   | TTZ                   |           40 |        14.0 |         1.70 | MAN           |
|  4 | 38           | Sergeli 7-daha     | Chorsu                |           60 |        21.3 |         2.00 | Yutong        |
|  5 | 46           | Sergeli 12-daha    | Erkin qo'rg'oni       |           35 |        11.4 |         1.70 | Isuzu         |
|  6 | 51           | Yunusobod 6-daha   | Beshyog'och           |           42 |        13.8 |         2.00 | Mercedes-Benz |
|  7 | 58           | Do'stlik metrosi   | Ekobozor              |           50 |        16.7 |         2.00 | Yutong        |
|  8 | 67           | Yunusobod 19-daha  | Xalqaro aeroport      |           52 |        17.5 |         2.50 | MAN           |
|  9 | 72           | Jomi maydoni       | Aviasozlar            |           48 |        16.0 |         2.00 | Mercedes-Benz |
| 10 | 85           | Qoraqamish 2/4     | Chorsu                |           30 |         9.5 |         1.70 | Isuzu         |
| 11 | 93           | Yunusobod 9-daha   | Qo'yliq dehqon bozori |           65 |        23.4 |         2.00 | Yutong        |
| 12 | 131          | Do'stlik-2 massivi | Olimpiya dahasi       |           70 |        24.8 |         2.00 | Yutong        |
+----+--------------+--------------------+-----------------------+--------------+-------------+--------------+---------------+

select * from routes order by ticket_price;

+----+--------------+--------------------+-----------------------+--------------+-------------+--------------+---------------+
| id | route_number | start_point        | end_point             | duration_min | distance_km | ticket_price | bus_type      |
+----+--------------+--------------------+-----------------------+--------------+-------------+--------------+---------------+
|  3 | 24           | Yunusobod 6-daha   | TTZ                   |           40 |        14.0 |         1.70 | MAN           |
|  5 | 46           | Sergeli 12-daha    | Erkin qo'rg'oni       |           35 |        11.4 |         1.70 | Isuzu         |
| 10 | 85           | Qoraqamish 2/4     | Chorsu                |           30 |         9.5 |         1.70 | Isuzu         |
|  1 | 2            | chilonzor 25-daha  | ekobozor              |           55 |        18.5 |         2.00 | yutong        |
|  4 | 38           | Sergeli 7-daha     | Chorsu                |           60 |        21.3 |         2.00 | Yutong        |
|  6 | 51           | Yunusobod 6-daha   | Beshyog'och           |           42 |        13.8 |         2.00 | Mercedes-Benz |
|  7 | 58           | Do'stlik metrosi   | Ekobozor              |           50 |        16.7 |         2.00 | Yutong        |
|  9 | 72           | Jomi maydoni       | Aviasozlar            |           48 |        16.0 |         2.00 | Mercedes-Benz |
| 11 | 93           | Yunusobod 9-daha   | Qo'yliq dehqon bozori |           65 |        23.4 |         2.00 | Yutong        |
| 12 | 131          | Do'stlik-2 massivi | Olimpiya dahasi       |           70 |        24.8 |         2.00 | Yutong        |
|  2 | 14           | toshkent vokzali   | TTZ                   |           45 |        15.2 |         2.10 | mersedez-benz |
|  8 | 67           | Yunusobod 19-daha  | Xalqaro aeroport      |           52 |        17.5 |         2.50 | MAN           |
+----+--------------+--------------------+-----------------------+--------------+-------------+--------------+---------------+

select * from routes order by distance_km desc limit 3;

+----+--------------+--------------------+-----------------------+--------------+-------------+--------------+----------+
| id | route_number | start_point        | end_point             | duration_min | distance_km | ticket_price | bus_type |
+----+--------------+--------------------+-----------------------+--------------+-------------+--------------+----------+
| 12 | 131          | Do'stlik-2 massivi | Olimpiya dahasi       |           70 |        24.8 |         2.00 | Yutong   |
| 11 | 93           | Yunusobod 9-daha   | Qo'yliq dehqon bozori |           65 |        23.4 |         2.00 | Yutong   |
|  4 | 38           | Sergeli 7-daha     | Chorsu                |           60 |        21.3 |         2.00 | Yutong   |
+----+--------------+--------------------+-----------------------+--------------+-------------+--------------+----------+

select bus_type,duration_min from routes where duration_min>=30;

+---------------+--------------+
| bus_type      | duration_min |
+---------------+--------------+
| yutong        |           55 |
| mersedez-benz |           45 |
| MAN           |           40 |
| Yutong        |           60 |
| Isuzu         |           35 |
| Mercedes-Benz |           42 |
| Yutong        |           50 |
| MAN           |           52 |
| Mercedes-Benz |           48 |
| Isuzu         |           30 |
| Yutong        |           65 |
| Yutong        |           70 |
+---------------+--------------+

select bus_type, avg(ticket_price) as ortacha_narx from routes group by bus_type;

+---------------+--------------+
| bus_type      | ortacha_narx |
+---------------+--------------+
| yutong        |     2.000000 |
| mersedez-benz |     2.100000 |
| MAN           |     2.100000 |
| Isuzu         |     1.700000 |
| Mercedes-Benz |     2.000000 |
+---------------+--------------+