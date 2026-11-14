def half(a: int, b: int): # funksiya yaratdim
    count=-1 # sanagich qildim, bitta ortiqcha sanab yuboryotgani uchun -1 qildim
    print(a, end="->") # a ni chiqar end= bn
    while a>b: # while bn aylantir a b dan katta bo'lsa
        print(a, end="->") # a ni chiqar va end= bn yoz
        count+=1
        a=a/2
    print(f"\n{count}")
half(int(input("a sonni kirit:")),int(input("b sonni kirit:")))