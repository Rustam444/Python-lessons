class Population:
    def __init__(self,name,age,jins):
        self.name=name
        self.age=age
        self.jins=jins
    def info(self):
        if self.age>=50 and self.jins=="ayol":
            print(f"{self.name} Xonim")
        elif self.age>=50 and self.jins=="erkak":
            print(f"{self.name} Janob")
        else:
            print(f"{self.name} ")
m1=Population("Rustam",21,"erkak")
m2=Population("Charos",56,"ayol")
m3=Population("Karim",74,"erkak")
m1.info()
m2.info()
m3.info()


        