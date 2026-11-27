import pymysql

class MySQL:
    def connectSQL(self):
        self.db=pymysql.connect(
            host="localhost",
            user="root",
            password="1234"
        )
        self.c=self.db.cursor()
    def createDB(self):
        self.c.execute("create database if not exists salonlar")
        self.c.execute("use salonlar")
    def createTB(self):
        self.c.execute("""create table if not exists Avtosalonlar(id int auto_increment primary key,
                                                                  ism varchar(50) not null,
                                                                  brend varchar(50) not null,
                                                                  manzil varchar(50) not null,
                                                                  soni  int not null,
                                                                  minprice int not null,
                                                                  maxprice int not null,
                                                                  founded date not null)""")
    def insert(self):
        self.c.execute("""insert into Avtosalonlar(ism, brend,manzil,soni,minprice,maxprice,founded) 
                            values("rohat avto","chevrolet", "toshkent", 120,10000,45000,"2010-05-15"),
                            ("driver village", "kia", "toshkent",50,15000,60000,"2015-08-20"),
                            ('Sergeli Motors', 'Hyundai', 'Toshkent', 80, 18000, 55000, '2012-11-10'),
                            ('Samarqand Avto', 'Chevrolet', 'Samarqand', 60, 9000, 40000, '2018-03-01'),
                            ('Buxoro Lada', 'Lada', 'Buxoro', 40, 8000, 20000, '2019-07-25'),
                            ('Andijon Motors', 'Chevrolet', 'Andijon', 100, 9500, 42000, '2011-09-12'),
                            ('Fargona Avto', 'Toyota', 'Fargona', 30, 25000, 80000, '2020-01-15'),
                            ('Xorazm BYD', 'BYD', 'Urganch', 45, 14000, 40000, '2022-04-10'),
                            ('Qarshi Motors', 'Jetour', 'Qarshi', 25, 20000, 45000, '2023-06-05'),
                            ('Navoiy Changan', 'Changan', 'Navoiy', 20, 16000, 35000, '2021-12-22');""")
        self.db.commit()
    def chiqAVTO(self):
        self.c.execute("select * from avtosalonlar where ism like 'A%' order by ism")
        for i in self.c.fetchall():
            print(i)
    def eng_kop(self):
        self.c.execute("select * from avtosalonlar  order by soni desc limit 3")
        for i in self.c.fetchall():
            print(i)
    def eng_arzon(self):
        self.c.execute("select * from avtosalonlar  order by minprice limit 1")
        for i in self.c.fetchall():
            print(i)
    def nechta(self):
        self.c.execute("select brend, json_arrayagg(ism), count(*) as soni from avtosalonlar  group by brend")
        for i in self.c.fetchall():
            print(i)
    def kamayish(self):
        self.c.execute("select * from avtosalonlar  order by soni desc")
        for i in self.c.fetchall():
            print(i)
    def avto_soni(self):
        self.c.execute("select manzil, count(*) from avtosalonlar  group by manzil")
        for i in self.c.fetchall():
            print(i)
    def eng_qimmat(self):
        self.c.execute("select ism, maxprice from avtosalonlar  order by maxprice desc limit 5")
        for i in self.c.fetchall():
            print(i)
m=MySQL()
m.connectSQL()
m.createDB()
m.createTB()
# m.insert()

#barcha natijalar aralashib ketmasligi uchun commit ga olindi
# m.chiqAVTO()
# m.eng_kop()
# m.eng_arzon()
# m.nechta()
# m.kamayish()
# m.avto_soni()
m.eng_qimmat()






