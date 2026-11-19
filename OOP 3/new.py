class my_date:
    def __init__(self, day, month, year):
        self.dct = {
            "01": "yanvar",
            "02": "fevral",
            "03": "mart",
            "04": "aprel",
            "05": "may",
            "06": "iyun",
            "07": "iyul",
            "08": "avgust",
            "09": "sentabr",
            "10": "oktabr",
            "11": "noyabr",
            "12": "dekabr",
        }
        self.kunlar = [31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31]
        
        # Sanani tekshirib o'rnatamiz
        self.setDate(day, month, year)

    def isleapYear(self, year):
        if (year % 4 == 0 and year % 100 != 0) or (year % 400 == 0):
            return True
        else:
            return False

    def valid_date(self, day, month, year):
        # Yilni tekshiramiz
        if year < 1 or year > 9999:
            return False
        # Oyni tekshiramiz
        if month < 1 or month > 12:
            return False
            
        # Shu oyning nechta kuni borligini topamiz
        max_kun = self.kunlar[month - 1]
        if month == 2 and self.isleapYear(year) == True:
            max_kun = 29
            
        # Kunni tekshiramiz
        if day < 1 or day > max_kun:
            return False
            
        return True

    def setDate(self, day, month, year):
        if self.valid_date(day, month, year) == False:
            raise ValueError("Noto'g'ri sana kiritildi!")
            
        self.day = day
        self.month = month
        self.year = year

    def nextDay(self):
        # Shu oyning maksimal kunini topamiz
        max_kun = self.kunlar[self.month - 1]
        if self.month == 2 and self.isleapYear(self.year) == True:
            max_kun = 29

        # Agar oy tugamagan bo'lsa, kunni 1 ga oshiramiz
        if self.day < max_kun:
            self.day = self.day + 1
        else:
            # Oy tugagan bo'lsa, kun 1 bo'ladi va keyingi oyga o'tamiz
            self.day = 1
            self.nextmonth()

    def previousDay(self):
        # Agar oyning 1-kuni bo'lmasa, kunni 1 ga kamaytiramiz
        if self.day > 1:
            self.day = self.day - 1
        else:
            # Agar 1-kun bo'lsa, oldingi oyning oxirgi kuniga qaytamiz
            self.previousmonth()
            max_kun = self.kunlar[self.month - 1]
            if self.month == 2 and self.isleapYear(self.year) == True:
                max_kun = 29
            self.day = max_kun

    def nextmonth(self):
        if self.month < 12:
            self.month = self.month + 1
        else:
            self.month = 1
            self.year = self.year + 1

        # Masalan: 31-yanvardan fevralga o'tsa, kun 28 ga tushishi kerak
        max_kun = self.kunlar[self.month - 1]
        if self.month == 2 and self.isleapYear(self.year) == True:
            max_kun = 29
        if self.day > max_kun:
            self.day = max_kun

    def previousmonth(self):
        if self.month > 1:
            self.month = self.month - 1
        else:
            self.month = 12
            self.year = self.year - 1

        max_kun = self.kunlar[self.month - 1]
        if self.month == 2 and self.isleapYear(self.year) == True:
            max_kun = 29
        if self.day > max_kun:
            self.day = max_kun

    def next_year(self):
        self.year = self.year + 1
        # Agar 29-fevral bo'lsa va keyingi yil kabisa bo'lmasa 28-fevral bo'ladi
        if self.month == 2 and self.day == 29 and self.isleapYear(self.year) == False:
            self.day = 28

    def previousyear(self):
        self.year = self.year - 1
        if self.month == 2 and self.day == 29 and self.isleapYear(self.year) == False:
            self.day = 28

    def __str__(self):
        # Kunni 2 xonali matn qilamiz (masalan 5 -> "05")
        if self.day < 10:
            kun_str = "0" + str(self.day)
        else:
            kun_str = str(self.day)

        # Oyni 2 xonali matn qilamiz (masalan 2 -> "02")
        if self.month < 10:
            oy_kalit = "0" + str(self.month)
        else:
            oy_kalit = str(self.month)

        # Lug'atdan oy nomini olamiz va bosh harfini katta qilamiz
        oy_nomi = self.dct[oy_kalit].capitalize()

        return f"{kun_str}-{oy_nomi} {self.year} yil"
sana = my_date(28, 2, 2024)
sana.nextDay()
print(sana)

sana.nextDay()
print(sana)