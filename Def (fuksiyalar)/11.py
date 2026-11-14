def ismlar(a:list, b:list):
    for i in a: # a bu yerda listga aylangan va listni ichidan har bitta so'zni i bn olyapman
        for k in b: # bu yerda ham shu gap
            if i==k: # agar teng bo'lsa
                print(i, end=" ") # oxiriga end=" " bn joy tashlab chiqar
t=("Ali, Vali,Sardor").split(",") # ismlarni split qildim 
t = [item.strip() for item in t] # split qilingan ismlarni oldiga probellar qolib ketgan bo'lishi mn natijda xato bo'ladi so, har bir so'zni strip() bn tozaladim
k=("Vali, Jasur, Ali").split(",") 
k= [item.strip() for item in k] # strip() ni faqat string bn qo'llaymiz list da gi ismlarni for bn ushlab strip() qilib yubordim
ismlar(t,k)
