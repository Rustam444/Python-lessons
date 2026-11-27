import pymysql

class MySQL:
    def connnectSQL(self):
        self.db=pymysql.connect(
            host="localhost",
            user="root",
            password="1234"
        )
        self.c=self.db.cursor()
    def createDB(self):
        self.c.execute("create database if not exists Biznes")
        self.c.execute("use Biznes")
    def createTB(self):
        self.c.execute("""create table if not exists restoranlar(id int auto_increment primary key,
                                                   name varchar(50) not null,
                                                   address varchar(50) not null,
                                                   maxFoodPrice int not null,
                                                   minFoodPrice int not null,
                                                   employeesCount int not null,
                                                   experience int )""")
    def insertTB(self):
        for _ in range(int(input("nechta malumot kiritamiz:"))):
            self.c.execute(f"""insert into restoranlar(name, address, maxFoodPrice, minFoodPrice, employeesCount, experience) 
                                                     values("{input("ism:")}", "{input("address:")}", {input( "maxFoodPrice:")}, {input("minFoodPrice:")}, {input("employeesCount:")}, {input("experience:")} )""")
        self.db.commit()
    def chiq_restoran(self):
        self.c.execute("select * from restoranlar where name like 's%' and name like '%S' order by maxFoodPrice")
        for company in self.c.fetchall():
            print(company)
    def arzon(self):
        self.c.execute("select * from restoranlar order by minFoodPrice limit 3")
        for arzonn in self.c.fetchall():
            print(arzonn)
    def chiqarish(self):
        self.c.execute("select * from restoranlar order by maxFoodPrice desc limit 4")
        for i in self.c.fetchall():
            print(i)
m=MySQL()
m.connnectSQL()
m.createDB()
m.createTB()
# m.insertTB()
# m.chiq_restoran()
# m.arzon()
m.chiqarish()

