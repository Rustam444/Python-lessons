CREATE DATABASE  if not exists car_dealerships;

use car_dealership;

CREATE TABLE if not exists cars(id int auto_increment primary key,
                                brand varchar(50),
                                model varchar(50),
                                years int,
                                price decimal(8,2),
                                fuel_type varchar(50));

insert into cars(brand,model,years,price,fuel_type) values("chevrolet","malibu",2022,30000.00,"benzin"),
("Toyota", "Camry", 2021, 28500.00, "Benzin"),
("Tesla", "Model 3", 2023, 40000.00, "Elektr"),
("Hyundai", "Sonata", 2020, 25000.00, "Benzin"),
("BMW", "X5", 2022, 60000.00, "Dizel"),
("Audi", "A4", 2021, 35000.00, "Benzin"),
("Mercedes-Benz", "C-Class", 2023, 55000.00, "Dizel"),
("Kia", "Sportage", 2020, 27000.00, "Benzin"),
("Honda", "Civic", 2022, 24000.00, "Benzin"),
("Ford", "Mustang", 2021, 45000.00, "Benzin");

+----+---------------+----------+-------+----------+-----------+
| id | brand         | model    | years | price    | fuel_type |
+----+---------------+----------+-------+----------+-----------+
|  1 | chevrolet     | malibu   |  2022 | 30000.00 | benzin    |
|  2 | Toyota        | Camry    |  2021 | 28500.00 | Benzin    |
|  3 | Tesla         | Model 3  |  2023 | 40000.00 | Elektr    |
|  4 | Hyundai       | Sonata   |  2020 | 25000.00 | Benzin    |
|  5 | BMW           | X5       |  2022 | 60000.00 | Dizel     |
|  6 | Audi          | A4       |  2021 | 35000.00 | Benzin    |
|  7 | Mercedes-Benz | C-Class  |  2023 | 55000.00 | Dizel     |
|  8 | Kia           | Sportage |  2020 | 27000.00 | Benzin    |
|  9 | Honda         | Civic    |  2022 | 24000.00 | Benzin    |
| 10 | Ford          | Mustang  |  2021 | 45000.00 | Benzin    |
+----+---------------+----------+-------+----------+-----------+

select brand, model,years,price,fuel_type from cars order by years desc;

+---------------+----------+-------+----------+-----------+
| brand         | model    | years | price    | fuel_type |
+---------------+----------+-------+----------+-----------+
| Tesla         | Model 3  |  2023 | 40000.00 | Elektr    |
| Mercedes-Benz | C-Class  |  2023 | 55000.00 | Dizel     |
| chevrolet     | malibu   |  2022 | 30000.00 | benzin    |
| BMW           | X5       |  2022 | 60000.00 | Dizel     |
| Honda         | Civic    |  2022 | 24000.00 | Benzin    |
| Toyota        | Camry    |  2021 | 28500.00 | Benzin    |
| Audi          | A4       |  2021 | 35000.00 | Benzin    |
| Ford          | Mustang  |  2021 | 45000.00 | Benzin    |
| Hyundai       | Sonata   |  2020 | 25000.00 | Benzin    |
| Kia           | Sportage |  2020 | 27000.00 | Benzin    |
+---------------+----------+-------+----------+-----------+

select brand,model,years,price,fuel_type from cars where price<30000 order by price;

+---------+----------+-------+----------+-----------+
| brand   | model    | years | price    | fuel_type |
+---------+----------+-------+----------+-----------+
| Honda   | Civic    |  2022 | 24000.00 | Benzin    |
| Hyundai | Sonata   |  2020 | 25000.00 | Benzin    |
| Kia     | Sportage |  2020 | 27000.00 | Benzin    |
| Toyota  | Camry    |  2021 | 28500.00 | Benzin    |
+---------+----------+-------+----------+-----------+

select fuel_type, min(price) from cars group by fuel_type limit 3;

+-----------+------------+
| fuel_type | min(price) |
+-----------+------------+
| benzin    |   24000.00 |
| Elektr    |   40000.00 |
| Dizel     |   55000.00 |
+-----------+------------+