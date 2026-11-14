class Animal:
    def __init__(self,name):
        self.name=name
class Dog(Animal):
    def sound(self):
        print(f"{self.name} wooooov")
it=Dog("Boobek")
it.sound()

