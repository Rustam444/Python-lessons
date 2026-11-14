lst=[[2, 15, 4], [19, 24, 11], [7, 9, 5], [10, 3, 1]]
for i in lst:
    for index, lst1 in enumerate(i):
        if index%2==0:
            lst1=lst1*lst1
            print(lst)