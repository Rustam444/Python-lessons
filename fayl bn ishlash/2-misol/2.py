with open ("internet.txt") as l:
    dct={}
    for qator in l.read().split("\n"):
        t=qator.split(",")[0].split(".")[-1]
        if t not in dct:
            dct[t]=1
        else:
            dct[t]+=1
    print(dct)
