-- select * from transport ORDER BY ticket_price;
-- select * from transport ORDER BY distance_km DESC limit 3;
-- select * from transport WHERE duration_min>30 AND bus_type="shahar";
-- select bus_type, AVG(ticket_price) FROM transport GROUP BY bus_type;


CREATE TABLE stds(
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50)
);

CREATE TABLE phones(
    id INT AUTO_INCREMENT PRIMARY KEY,
    s_id INT NOT NULL,
    phone VARCHAR(50) UNIQUE
);

INSERT INTO stds(name) VALUES("Karim"), ("Vali"), ("Sarvar"), ("Ilhom");
INSERT INTO phones(s_id, phone) VALUES(1, "+99893456"), 
                                        (3, "+99891123"), 
                                        (2, "+99891100"),
                                        (1, "+99895565"),
                                        (1, "+99897456"),
                                        (2, "+99890124");


SELECT s.id, name, JSON_ARRAYAGG(phone) AS phone FROM stds AS s
INNER JOIN phones AS p ON s.id = p.s_id
GROUP BY s.id;
+----+--------+-----------------------------------------+
| id | name   | phone                                   |
+----+--------+-----------------------------------------+
|  1 | Karim  | ["+99893456", "+99895565", "+99897456"] |
|  2 | Vali   | ["+99891100", "+99890124"]              |
|  3 | Sarvar | ["+99891123"]                           |
+----+--------+-----------------------------------------+


SELECT s.name, JSON_ARRAYAGG(phone) AS phone, COUNT(*) AS miqdor
FROM stds AS s 
INNER JOIN phones AS p ON s.id = p.s_id
GROUP BY s.id
HAVING miqdor > 1;
+-------+-----------------------------------------+--------+
| name  | phone                                   | miqdor |
+-------+-----------------------------------------+--------+
| Karim | ["+99893456", "+99895565", "+99897456"] |      3 |
| Vali  | ["+99891100", "+99890124"]              |      2 |
+-------+-----------------------------------------+--------+


SELECT * FROM stds AS s 
LEFT JOIN phones AS p ON s.id = p.s_id;
+----+--------+------+------+-----------+
| id | name   | id   | s_id | phone     |
+----+--------+------+------+-----------+
|  1 | Karim  |    5 |    1 | +99897456 |
|  1 | Karim  |    4 |    1 | +99895565 |
|  1 | Karim  |    1 |    1 | +99893456 |
|  2 | Vali   |    6 |    2 | +99890124 |
|  2 | Vali   |    3 |    2 | +99891100 |
|  3 | Sarvar |    2 |    3 | +99891123 |
|  4 | Ilhom  | NULL | NULL | NULL      |
+----+--------+------+------+-----------+



CREATE TABLE IF NOT EXISTS inson(
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS qarz(
    id INT AUTO_INCREMENT PRIMARY KEY,
    shaxs_id INT,
    qarz INT,
    FOREIGN KEY (shaxs_id) REFERENCES inson(id) ON DELETE CASCADE ON UPDATE CASCADE
);


INSERT INTO inson(name) VALUES ("Aziz"), ("Bobur"), ("Dilnoza"), ("Eldor");
INSERT INTO qarz(shaxs_id, qarz) VALUES
    (1, 50000), (1, 120000), (2, 30000), (3, 200000), (3, 75000), (3, 10000);

    