import pymysql

class MySql:
    def connectSQL(self):
        self.db=pymysql.connect(
            host="localhost",
            user="root",
            password="1234"
        )
        self.c = self.db.cursor()
    def createDB(self):
        self.c.execute("create database if not exists AA2")
        self.c.execute("use AA2")

    def createTB(self):
        self.c.execute("""create table if not exists company(
                            id int auto_increment primary key,
                            name varchar(50),
                            location varchar(50),
                            capital int,
                            employees_count int,
                            establishedAT date,
                            monthly_expenses int)""")
    
    def insertTB(self):
        self.c.execute("""insert into company(name, location, capital, employees_count, establishedAT, monthly_expenses)
                            values ("uzum", "toshkent", 5000000, 450, "2019-03-15",650000),
                                   ("payme", "toshkent", 32000000, 280, "2012-06-01",410000),
                                   ("click", "toshkent", 28000000, 240, "2011-04-20",360000),
                                   ("epam systems", "samarqand", 85000000, 600, "2020-09-10",920000),
                                   ("Artel", "toshkent", 120000000, 1500, "2011-01-13",1800000),
                                   ("korzinka", "toshkent", 950000000, 3200, "1996-11-05",2100000)""")
        self.db.commit() 

    def chiqarish(self):
        self.c.execute("select * from company")
        for companylar in self.c.fetchall():
            print(companylar)
    def delete(self):
        for i in range(7, 19):
            self.c.execute(f"delete from company where id={i}") 
        self.db.commit() 
    def company_name(self):
        self.c.execute("select * from company order by name")
        for names in self.c.fetchall():
            print(names[1])  
    def company_capital(self):
        self.c.execute("select * from company order by capital desc")
        for capital in self.c.fetchall():
            print(capital)
    def min_xodim(self):
        self.c.execute("select * from company order by  employees_count ")
        for soni in self.c.fetchmany(1):
            print(soni)
    def locatsiya(self):
        self.c.execute("select * from company where location like '%toshkent%'")
        for joylari in self.c.fetchall():
            print(joylari)
    def soni(self):
        self.c.execute("select location, count(*) as soni from company group by location")
        for son in self.c.fetchall():
            print(son)
    def expenses(self):
        self.c.execute("select name,  year(establishedAT), monthly_expenses from company")
        for xarajat in self.c.fetchall():
            print(xarajat[0], "  ",  (2026-xarajat[1])*12*xarajat[2])
m1=MySql()
m1.connectSQL()
m1.createDB()
m1.createTB()
# m1.insertTB()
# m1.chiqarish()
# m1.delete() # bu orqali men ortiqcha row larni for loop ga solib delete qildim
# m1.company_name()
# m1.company_capital()
# m1.min_xodim()
# m1.locatsiya()
# m1.soni()
m1.expenses()



