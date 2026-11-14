class Worker:
    def __init__(self,full_name,salary):
        self.name=full_name
        self.oylik=salary
class programmer(Worker):
    def __init__(self,full_name,salary,language):
        super().__init__(full_name,salary)
        self.language=language
    def info(self):
        return f"""
ism:{self.name}
oylik:{self.oylik}
tili:{self.language}
"""
m1=programmer("Rustam Ahmatov",1200,"english,uzbek")
m2=programmer("Charos Rahmatova",200,"english")
print(m1.info())
print(m2.info())
