class device:
    def __init__(self,brand):
        self.brand=brand
class phone(device):
    def __init__(self, brand,ram):
        super().__init__(brand)
        self.ram=ram
    def info(self):
        print(f"brand:{self.brand}  ram{self.ram}")
tech=phone("Samsung A57",12)
tech.info()