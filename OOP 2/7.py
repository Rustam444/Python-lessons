class building:
    def __init__(self,address):
        self.address=address
class school(building):
    def __init__(self, address,student_count):
        super().__init__(address)
        self.count=student_count
    def info(self):
        print(f"{self.address}da {self.count} ta o'quvchi bor")
talaba=school("48-maktab",300)
talaba.info()