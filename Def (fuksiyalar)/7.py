def ismlar(a:dict): # ismlar nomli funksiya yaratdim
    x=input("lug'atdagi kalit so'zni kirit>>>")
    t=a.get(x) # a dict dan get(x) bilan x key ga mos value ni oladi, agar aytilgan kalit so'z bo'lmasa None beradi
    if t==None: # agar get() None bersa yani unday key bo'lmasa 
        print("bunday kalit so'z yo'q") # yo'q deb chiqar
    else:
        print(t) # aksincha value ni chiqar
natija=ismlar({"ism": "Ali", "yosh": 19, "fan": "Python"})


