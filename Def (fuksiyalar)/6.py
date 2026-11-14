def fanlar(a:list):
    dct={} # yangi dict yaratdim
    for i in a: # a list dan hamma i elementlarni oldim
        t=a.count(i) # a list da i nechta ekanligini sanadim
        dct[i]=t # va i ni keys qildim va value ga t ni berdim
    return dct # return bu --- biz nimani ekaranga chiqarmoqchi bo'lgan narsamizni qartarib beradi, funksiyaga dct ni qiymatini qaytaradi
natija=fanlar(["Math", "Physics", "Math", "Biology", "Math", "Physics"])
print(natija)





