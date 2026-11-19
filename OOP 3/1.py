from random import choice

class menuitem:
    def __init__(self):
        self.ichimliklar=["kofe","choy"]
        self.shirinliklar=["tort","picheniye"]
        self.ichimlik=20
        self.shirinlik=10
    def restock(self):
            print("shirinliklar marketga qo'shildi")
            self.shirinlik=10
            print("ichimliklar marketga qo'shildi")
            self.ichimlik=20

class mijoz(menuitem):
    def __init__(self):
        super().__init__()
        lst=["kofe","choy","tort","picheniye"]
        self.name=choice(lst)
    def serve(self):
        if self.name.lower() in self.ichimliklar:
            print(f"mana oling {self.name}")
            self.ichimlik-=1
        elif self.name in self.shirinliklar:
            print(f"mana oling  {self.name}")
            self.shirinlik-=1
        else:
            print("uzr menyuda yo'q")
        if self.shirinlik==0:
             self.restock()
        if self.ichimlik==0:
             self.restock()
m1=mijoz()
m2=mijoz()
m1.serve()
m2.serve()

