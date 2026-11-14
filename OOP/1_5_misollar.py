#----1--------
# class world:
#     def show(self):
#         print("salom OOP ni o'rgan")
# m1=world()
# m1.show()
    

#----------2-----------

# class Animal:
#     def __init__(self,animal_name, boyi):
#         self.name=animal_name
#         self.boyi=boyi
#     def info(self):
#         print(f"""
# hayvon nomi:{self.name}
# hayvon bo'yi:{self.boyi}
# """)
# m1=Animal("tiger",50)
# m2=Animal("sher", 60)

# m1.info()
# m2.info()

#------------3------------

# class cars:
#     def __init__(self,id,brand,name,number,price,country,mator):
#         self.id=id
#         self.brand=brand
#         self.name=name
#         self.number=number
#         self.price=price
#         self.country=country
#         self.mator=mator
#     def bir(self):
#         print("id si chiqadi cars larni")
#     def ikki(self):
#         print("brand chiqadi")
#     def uch(self):
#         print("name lar chiqadi")
#     def tort(self):
#         print("number lar chiqadi")
#     def info(self):
#         print(f"""
# id={self.id}
# brand={self.brand}
# name={self.name}
# number={self.number}
# price={self.price}
# country={self.country}
# mator={self.mator}
# """)
# m1=cars(1,"BMW","qwerty",40,20000,"Germaniya",1.9)
# m1.info()

#--------------4---------------

# class car:
#     def __init__(self,name,year,speed):
#         self.name=name
#         self.year=year
#         self.speed=speed
#     def start(self):
#         print("moshina yuryapti")
#     def stop(self):
#         print("moshina to'xtadi")
#     def turn_right(self):
#         print("o'ngga burildi")
#     def turn_left(self):
#         print("chapga burildi")
#     def info(self):
#         print(f"""
# {self.name}
# {self.year}
# {self.speed}
# """)
# m1=car("lasetti",2000, 180)
# m2=car("BMW",2022,220)
# m3=car("kobalt",2026,190)
# m4=car("chazor", 2024,200)
# m1.info()
# m1.start()
# m2.info()
# m2.turn_left()

#------------------5--------------

class talaba:
    def __init__(self,ism,familiya,baho):
        self.name=ism
        self.familya=familiya
        self.baho=baho
    def info(self):
        print(f"{self.name} {self.familya} {self.baho}")
m1=talaba("Rustam","Ahmatov",100)
m2=talaba("Alisher","Karimov",66)
m3=talaba("Ruslan","Olimov",34)
m4=talaba("Charos","Rahmatova",59)
lst=[m1,m2,m3,m4]
t=min(lst, key=lambda x: x.baho)
t.info()



