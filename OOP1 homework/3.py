class user: # user nomli class yaratildi
    def __init__(self,ism,user_name,email): # ichkarida self qo'yilganini sababi ichkarida nechta o'zgaruvchi bo'lsa shuncha qiymat bo'lishi kerak,so obyekt nomi self ga keladi
        self.ism=ism # (self=obyekt_nomi) nomli qutining ichiga ism nomli o'zgaruvchi or element och va unga berilayotgan ismni tenglab qo'y
        self.user_name=user_name
        self.email=email
    def info(self): # user ni malumotlari chiqishi tartibi qanday bo'lishi ni o'zimiz metodga solib qo'ydik
        return f"""
Foydalanuvchi:{self.user_name}
ismi:{self.ism}
email:{self.email}
"""
n=int(input("nechta foydalanuvchi kiritmoqchisiz:"))
lst=[] # list user larni malumotini yeg'ish uchun
for i in range(n):
    t=user(input("isming ni kirit:"),input("user name ni kirit:"),input("email ni kirit:"))
    lst.append(t)
for user in lst:
    print(user.info())