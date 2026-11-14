def evens(t:tuple): # t ni tipini tuple dedim
    summ=0
    for i in t:
        if i%2==0: # agar t dan olingan i lar even bo'lsa 
            summ+=i # summ ga qo'shib yeg'ib ketaver
    return summ # va summ ni qayatargin
natija=evens((5, 12, 7, 20, 3))
print(natija)


