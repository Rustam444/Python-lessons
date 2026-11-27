CREATE DATABASE  company_db;
use company_db;

CREATE TABLE employees(id int auto_increment primary key,
firs_name varchar(50),
last_namr varchar(50),
position varchar(50),
department varchar(50),
salary decimal(10,2));

insert into employees(firs_name,last_namr,position,department,salary) values("Jamshid","Raximov","dasturchi","Axborot texnalogiyalari",70000.00),
("Dildora","Tursunova", "HR Menejeri", "Kadrlar boshqarmasi", 65000.00),
("Nilufar", "Karimova", "Mahsulot Menejeri", "Savdo", 80000.00),
("Rasul", "Sobirov", "UX Dizayneri", "Dizayn studiyasi", 75000.00),
("Farida", "Ismailova", "Ma'lumotlarni Tahlilchi", "Analitika bo'limi", 72000.00);

select department as bolim, firs_name as ism, last_namr as familiya ,position as pozitsiya ,salary as maosh from employees;

select * from employees order by salary desc limit 5;

select department, count(*) as soni from employees group by department;

select * from stds as s inner join phones as p on s.id = p.s_id