class Transport:
    def __init__(self,model,year):
        self.model=model
        self.year=year
class car(Transport):
    def __init__(self, model, year,color):
        super().__init__(model, year)
        self.color=color
    def info(self):
        print(f"mashina--> {self.model}  {self.year}  {self.color}")
mashina=car("BMW",2026,"Oq")
mashina.info()