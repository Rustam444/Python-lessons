def sonlar(a: tuple):
    a=list(a) # a tuple ni list ga aylantirib oldik
    t=sorted(set(a)) # a ni  set() qilib uni sorted() qildik, sorted() har doim o'zidan list qaytaradi
    return t
natija=sonlar((4, 2, 4, 7, 2, 9, 7))
print(natija)