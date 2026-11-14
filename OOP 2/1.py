class book_store:
    def __init__(self,name,age,kitob_nomi,price):
        self.name=name
        self.age=age
        self.kitob=kitob_nomi
        self.price=price
    def discount(self):
        if self.age>=50:
            self.price=self.price*0.7
            print(f"{self.name}: {self.price}")
        elif self.age>=30:
            self.price=self.price*0.85
            print(f"{self.name}: {self.price}")
        else:
            print(f"{self.name}  chegirma yo'q")
        
b1=book_store("Rustam", 21, "ikki eshik orasi",50000)
b2=book_store("Ali",43,"Olmaxon",30000)
b3=book_store("Vali",56,"Do'stlar",80000)
b1.discount()
b2.discount()
b3.discount()



