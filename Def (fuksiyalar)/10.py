def items(a:dict):
    x=input("mahsulot nomini kirit:")
    while x in a:
        print("bunday mahsulot bor")
        x=input("boshqa mahsulot nomini kirit:")
        narx=input("mahsulot narxini kirit:")
    if x not in a:
        a[x]=narx
    return a
natija=items({"non":5000, "asal":100000, "olma":10000, "tuxum":3000})
print(natija)
