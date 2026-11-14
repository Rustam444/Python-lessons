t=open("kkk.txt")
lst=[]
for qator in t.read().split("\n"):
    l=str(qator.split(",")[0])
    # print(l)
    if len(set(l))==10:
        # print(qator.split(",")[0])
        lst.append(qator.split(",")[0])
        lst.append(qator.split(",")[2])
        lst.append(qator.split(",")[-2])
        lst.append(qator.split(",")[-1])
print(lst)
t.close()