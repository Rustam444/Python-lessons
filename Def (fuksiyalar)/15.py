def royxat(a: dict):
    x=input("o'chirmoqchi bo'lgan narsani nomini kirit:")
    if x in a: # a dict ni ichidan aylan deb x ni bersak x uning keys lariga murojat qiladi
        del a[x] # del orqali a ning x kalit so'zida turgan value ni o'chirdim
        print(a)
    else:
       print("bunday nomli kalit yo'qda bro")
royxat({"olma": 5000, "nok": 7000, "uzum": 12000})
