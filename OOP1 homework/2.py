class kompyuter:
    def __init__(self,name,RAM,price,protsessor):
        self.name=name
        self.ram=RAM
        self.price=price
        self.protsessor=protsessor
    def info(self):
        return f"""
name:{self.name}
RAM:{self.ram}
Price:{self.price}
protsessor:{self.protsessor}
"""
lst=[kompyuter(input("name:"),int(input("Ram:")),int(input("price:")),input("protsessor:")) for i in range(4)]
natija=list(filter(lambda x: 4<=x.ram<=16,lst))
for laptop in natija:
    print("natija---->",laptop.info())