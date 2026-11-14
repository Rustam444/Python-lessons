def kinolar(movies:list)-> tuple:
    new=[]
    count=-1
    for i in range(len(movies)-1):
            count+=1
            if movies[i][1]<movies[i+1][0]:
                # print(movies[i],movies[i+1])
                new.append(movies[i])
                new.append(movies[i+1])
    print(count,new)
movies =[(1,4), (4,5), (0,6), (5,7), (8,9), (5,9)]
kinolar(movies)