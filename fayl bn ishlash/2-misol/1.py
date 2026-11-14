t=open("internet.txt") # biz fayl ochib oldik
for qator in t.read().split("\n"):# uni birinchi o'qib olib uni splt qildik note that unda \n bilan hamasi split bo';yapti
    l=qator.split(",")[-2].split("-") # qatorni split , bn va [-2] hadini - orqali split qildik
    for i in l: # 
        if i.isdigit(): # agar i faqat son dan tashkil topgan bo'lsa (isdigit)
            break # chopvor
    else: # aks holda
        print(qator.split(",")) # shu qatorni chiqargin
t.close()