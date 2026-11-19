class library:
    def __init__(self,title,year):
        self.title=title
        self.year=year
count=0
soni=0
class Book(library):
    def __init__(self, title, year,sahifa_soni):
        super().__init__(title, year)
        self.soni=sahifa_soni
        count+=1
        soni+=self.soni

class Magazine(Book):
    def __init__(self, title, year, sahifa_soni):
        super().__init__(title, year, sahifa_soni)
        