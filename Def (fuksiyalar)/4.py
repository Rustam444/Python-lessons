def diction(a:dict, b:dict): # fuksiya ochdik va a va b ni dict ligini ko'rsatib qo'ydik
    for key, value in a.items(): # a ni key va value larga ajratib tashladik
        if key not in b: # key not in b da
            b[key]=value # b ga key va value ni dict ga qo'shgin
        else:
            b[key]+=value # agar bo'sa b ning key sidagi value ga yangi qo'shmoqchi bo'lgan value ni qo'shgin
    return b # b ni qaytarib qo'ygin
natija=diction({'a':100,'b':200,'c':300}, # diction funksiysiga a va b ga mos ravishda dictlarni berdik
{'a':300,'b':200,'d':400})
print(natija)