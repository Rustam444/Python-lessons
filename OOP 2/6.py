class person:
    def __init__(self,name,age):
        self.name=name
        self.age=age
class student(person):
    def __init__(self, name, age,grade):
        super().__init__(name, age)
        self.grade=grade
    def info(self):
        print(f"ismi:{self.name} yoshi:{self.age} bali:{self.grade}")
natija=student("Rustam",21,100)
natija.info()