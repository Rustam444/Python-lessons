with open("xato_malumot") as l:
    dct={}
    for qator in l.read().split():
        t=qator.split(",")[-2].split('-')[-1]
        if 1950<=int(t)<=2005:
            t=str(t)
            if t not in dct:
                dct[t]=1
            else:
                dct[t]+=1
    print(dct)