def sozlar(a:str): # sozlar nomli funksiya ochdik
    k=a.split() # sozlarni split() qildik
    for index, soz in enumerate(k): # keyin k lst dan har bir so'zni va uni indeksini topdik
        k[index]=soz[-1]+soz[1:-1]+soz[0] # so'zni boshi bn oxirini almashtirib k lst ning indeksiga saqladik
        a=" ".join(k) # va k lst ni barcha so'zlarni qo'shib oldik va a ga tengladik
    return a  # a ni yana ishlatish uchun return berdik
natija=sozlar(input(">>>"))
print(natija)
        
