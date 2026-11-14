def find(data:list)->list:
    lst=[]
    for i in data:
        if len(i)<3:
            lst.append(i)
        elif len(i)==3:
            lst.append(sorted(i, reverse=True))
        elif len(i)>3:
            m=sorted(i,reverse=True)[:3]
            lst.append(tuple(m))
    return lst
data = [(10, 20, 30, 11), (5, 15), (40,), (7, 8, 50, 3)]
natija=find(data)
print(natija)