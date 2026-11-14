t=open("kkk.txt")

dct={}
for qator in t.read().split("\n"):
    davlat=qator.split(",")[-1]
    if davlat not in dct:
        dct[davlat]=1
    else:
        dct[davlat]+=1
print(dct)
   
t.close()