lst=[3,5, 6, 34, 78, 33, 3333,23]
x=3 # x soni kiritldi lst da x sonidan iboratligini tekshrish uchun
r=0 # boshlanishiga t=1 bo'lishi uchun qildik
for i in range(len(lst)):
    t=r+10**i # biz for dan foydalanib t bn 1, 11, 111, 1111... sonlarni chiqarib olyapmiz
    r=t # biz r=0 yana 0 bo'p ketmasligi uchun r ni chiqqan t ga tenglab kettik
    for k in lst:
        if k/x==t:# bu yerda tpl ni 3 ga bo'lganda 1, 11, 111, 1111.. sonlar chiqadimi yo'qmi tekshirdik
            print(k) # agar bo'lsa chqiarib qo'ydik

    
