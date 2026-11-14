
def malumot(x:str): # funksiya ochdim
    dct={}
    for i in x:
        if i not in dct: # x dagi so'zni harflarini tekshiryapman yo'qmi deb
            dct[i]=x.count(i) # agar  yo'q bo'lsa uni dct dct ga qo'shgin va value ga uni count ini bergin
    return dct # va return orqali dct ni funksiyaga qaytaryapman
data = malumot ("w3resource") # malumot nomli funksiyaga so'z kirityapman
print(data)


