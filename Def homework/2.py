def cash_machine(lst1:list, lst2:list):
       
    price1=3
    price2=3
    pricenew1=0
    pricenew2=0
    if lst1==["share"] and lst2==["share"]:
            price1+=2
            price2+=2
            pricenew1+=price1
            pricenew2+=price2
    elif lst1==["share"] and lst2==["steal"]:
            price1-=1
            price2+=3
            pricenew1+=price1
            pricenew2+=price2
            # print([price1,price2])
    elif lst1==["steal"] and lst2==["share"]:
            price1+=3
            price2-=1
            pricenew1+=price1
            pricenew2+=price2
            # print([price1,price2])
    elif lst1==["steal"] and lst2==["steal"]:
            price1=3
            price2=3
            pricenew1+=price1
            pricenew2+=price2
            # print([price1,price2])
    print([pricenew1,pricenew2])

    
n=int(input("nechi marta o'ynamoqcisiz:"))
for i in range(n):
    lst1=[input("user 1 Agar ulashmoqchi bo'lsangiz 'share' deb yozing aks holda 'steal' deb yozing:").lower()]
    lst2=[input("user 2 Agar ulashmoqchi bo'lsangiz 'share' deb yozing aks holda 'steal' deb yozing:").lower()]
    cash_machine(lst1, lst2)
    #chiqara olmadim masala shartida so'ralganday