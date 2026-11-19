class product:
    def __init__(self,title,price):
        self.title=title
        self.price=price

class laptop(product):
    def __init__(self, title, price,model):
        super().__init__(title, price)
        self.model=model

    def info(self):
        return f"""
            {self.title}
            {self.price}
            {self.model}
            """
    
lst=[(laptop(input("nomi:"),int(input("narxi:")),input("model:"))) for i in range(3)]
natija=max(lst, key=lambda x: x.price)#x.price desak price ni ushlab oladida bunga self yozib o'tirish shartmasda
print(natija.info())