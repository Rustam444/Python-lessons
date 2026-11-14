class kitob: # class yaratdik
    def __init__(self,name,muallif,narx,nashriyot): # 
        self.name=name
        self.muallif=muallif
        self.narx=narx
        self.nashriyot=nashriyot
    def __str__(self):
        return f"""
ismi:{self.name}
muallif:{self.muallif}
narx:{self.narx}
nashriyot:{self.nashriyot}
"""
lst=[kitob(input(">>"),input(">>"),int(input(">>")),input(">>")) for i in range(5)]
kitoblar=list(filter(lambda x: x.nashriyot[0].lower() in 'abcdefgh', lst))# nashriyot harfi a va h oraliqda bo'lsa ajratib ol
for i in kitoblar: # agar bundan oldin birdan print(kitoblar) bersa manzil chiqardi, so for ishlatdik
    print(i) # kitoblarni ichidan har bir obyektni i bn olib uni __str__ metodi ishlab chiroyli qilib chiqaradi