def sonlar(a: tuple): # funksiya yaratdik
    dct={} # yangi dict yaratdik
    for i in a: # a tuple dan barcha sonlarni bittalab olib chiqamiz
        cont=a.count(i) # i sonini a tuple da necha marta qatnashganini sanaymiz
        dct[i]=cont # dct ga i elementini cont ga tenglab dct tuple ga qo'shamiz
    print(max(dct, key=dct.get)) #  key bn max ni topish, key=dct.get deb valuelarni solishtirib, printga key va value bn chiqaryapmiz
sonlar((1, 2, 2, 3, 2, 4, 4,4,4,4,4,1))
