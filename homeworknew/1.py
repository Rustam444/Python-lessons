def students(grades: list[int], passing:int)->int:
    count=0
    for i in grades:
        if i>=passing:
            count+=1
    return count
grades = [45, 60, 75, 30, 90]
passing=60
natija=students(grades,passing)
print(natija)
