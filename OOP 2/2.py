class Transport:
    def __init__(self,fuel,model,max_speed):
        self.fuel=fuel
        self.model=model
        self.max=max_speed
    def info(self):
        print(f"""
Transport info:
Model:{self.model}
Max speed:{self.max}
Fuel:{self.fuel}
""")
m1=Transport("A80","Damas",140,)
m2=Transport("A95","BMW",220)
m3=Transport("A97","Neksiya",180)
m1.info()
m2.info()
m3.info()