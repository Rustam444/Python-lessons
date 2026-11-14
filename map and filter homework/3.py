import math
def sinflar(scores: dict)->dict:
    klas={}
    for keys, values in scores.items():
        if sum(values)>0:
            t=math.ceil(sum(values)/len(values)-0.5)
            klas[keys]=t
        else:
            klas[keys]=0
    print(klas)
scores={"class B": [96,76,98], "class C":[60,16], "class d":[]}
sinflar(scores)
