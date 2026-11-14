with open("xato_malumot") as l: # men bu yerda fayl ni ochishni ikkinchi usuli bn ochdim 
    for qator in l.read().split("\n"):# albatta biriinchi o'qitish kk va qator bo'yicha split qilasan
        t=qator.split(",")[-2].split("-")[-1] # uni endi split qilasan
        if 2026-int(t)>=50:# 50 dan kattalar
            print(qator.split(",")[0])