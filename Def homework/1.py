def bigger_price(count:int, lst: list):# biz bigger price nomli funksiy ochdik, parametrlariga int son bn list kirtdik, va bunday keyingi amal fuksiya tashqarisidan bajarillib keladi
    # lst.sort(key=lambda x: -x['price']) # 
    lst = sorted(lst, key=lambda x: x['price'], reverse=True) # list ning dct larini  kamayish tartibida tartibladik, bu yerda sort ni ikki xil usulini ko'rsatdik
    for i in range(count): # user nechta son chiqarmoqchiligiga qarab 
        print(lst[i])# lst[i] ni shuncha chiqardik

n=int(input("nechta mahsulot kiritmoqchisiz:")) # user nechta son kiritshini ayatadi

lst=[] 
for i in range(n): # nechta son kirtmoqchi bo'lsa shuncha aylan dedik
    dct={}
    l=input("mahsulot nomini kirit:")
    price=int(input("narxini kirti:"))
    dct["name"]=l # dct dictionaryga name nomli kalitiga l qiymatni tengladik dct ga qo'shib qo'ydikk
    dct["price"]=price # va prica nomli key ga user kiritgan price ni berib dct ga qo'shdik
    lst.append(dct) # hosil bo'lgan dict ni lst ga qo'shdik
                    # har safar for qayta aylanganda dct ni bo'sh qilib beraveradi, chunki dct={} dedik for ni boshida
count = int(input("nechta katta qiymat chiqsin?: "))# for dan chiqib nechta eng katta son chiqarmoqchisan deymiz

bigger_price(count, lst) # va funksiya nomiga count va lst ni beramiz, u endi qiymatlarni yuqoriga def ga beradi

