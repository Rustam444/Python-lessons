def ranglar(pattern:list)->int:
    count=2
    for i in range(len(pattern)-1):
        if pattern[i]==pattern[i+1]:
            count+=2
        else:
            count+=3
    print(count)
pattern = ["Red", "Blue", "Red", "Blue", "Red"] 
natija=ranglar(pattern)