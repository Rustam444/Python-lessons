def harflar(a:str):
    count=0
    for i in a:
        if a.count(i)==1:
            print(f"{i}-noyob harf")
            count+=1
    print(f"noyob harflar soni>>>{count}")
harflar(input("so'z kirit:"))