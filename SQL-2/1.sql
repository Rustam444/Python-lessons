CREATE DATABASE cource_platform;
USE cource_platform;

CREATE TABLE cources(ID INT AUTO_INCREMENT PRIMARY KEY,
                     Title VARCHAR(200) NOT NULL,
                     Instructor VARCHAR(100) NOT NULL,
                     Duration DECIMAL(4,1) NOT NULL,
                     Price DECIMAL(8,2) DEFAULT 0,
                     Rating DECIMAL(2,1) DEFAULT 0,
                     Soni INT DEFAULT 0);

INSERT INTO cources(Title,Instructor,Duration,price,Rating,Soni) VALUES("Python","Alisher Qodirov",30.5,150.00,4.8,1250),
                          ("AI","Rustam Ahmatov",55.0,299.99,4.9,840),
                          ("SQL","Karima Qodirova",15.5,99.50,4.7,560),
                          ("C++","Olim Aliyev",40.5,110.00,4.6,320);

update cources set price=0 where id=3;

SELECT * from cources WHERE Price=0;

INSERT INTO cources(Title,Instructor,Duration,price,Rating,Soni) VALUES("Python","Alisher Qodirov",30.5,150.00,4.8,1250),
                          ("AI","Rustam Ahmatov",55.0,299.99,4.9,840);
                      
SELECT Title, COUNT(*) as soni from cources GROUP BY Title ORDER BY soni DESC limit 2; 

UPDATE cources set Instructor="Muhammad Qodirov" where id =4;

SELECT * from cources where Instructor like "%Muhammad%";

SELECT *  FROM cources GROUP BY Title;