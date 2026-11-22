class User:
    def __init__(self, name, email, address):
        self.name = name
        self.email = email
        self.address = address

    def get_name(self): return self.name
    def get_email(self): return self.email
    def get_address(self): return self.address

    def set_address(self, new_address):
        self.address = new_address

    def __str__(self):
        return f"User: {self.name} <{self.email}>"


#  Mijoz klassi (User'dan voris oladi)
class Customer(User):
    def __init__(self, name, email, address, balance=0):
        super().__init__(name, email, address)  # Ota klassga ma'lumotlarni uzatamiz
        self.balance = balance
        self.cart = []  # Savatcha

    def add_to_cart(self, product, qty, price):
        self.cart.append((product, qty, price))

    def clear_cart(self):
        self.cart.clear()

    def get_cart_total(self):
        # Savatchadagi narsalarning umumiy narxini hisoblaydi (miqdor * narx)
        return sum(qty * price for _, qty, price in self.cart)

    def checkout(self):
        total = self.get_cart_total()
        # Agar pul yetarli bo'lsa, balansdan yechib savatchani tozalaydi
        if total > 0 and self.balance >= total:
            self.balance -= total
            self.clear_cart()
            return True
        return False

    def __str__(self):
        return f"Customer: {self.name} (balance: {self.balance} so‘m)"


#  Sotuvchi klassi (User'dan voris oladi)
class Seller(User):
    def __init__(self, name, email, address, rating=0.0):
        super().__init__(name, email, address)
        self.rating = rating
        self.products = {} 

    def add_product(self, name, qty):
        # Agar bor bo'lsa sonini oshiradi, yo'q bo'lsa yangi qo'shadi
        if name in self.products:
            self.products[name] += qty
        else:
            self.products[name] = qty

    def remove_product(self, name):
        if name in self.products:
            del self.products[name]
            return True
        return False

    def update_stock(self, name, delta_qty):
        # Mahsulot sonini o'zgartiradi, faqat noldan kamayib ketmasligi shart
        if name in self.products:
            if self.products[name] + delta_qty >= 0:
                self.products[name] += delta_qty
                return True
        return False

    def get_stock(self):
        return dict(self.products)

    def __str__(self):
        total_items = sum(self.products.values())
        return f"Seller: {self.name} (rating: {self.rating}, items: {total_items})"

c = Customer("Ali", "ali@mail.com", "Toshkent", balance=2_000_000)
c.add_to_cart("Keyboard", 1, 300_000)
c.add_to_cart("Mouse", 2, 150_000)

print(c.get_cart_total())    
print(c.checkout())          
print(c)                      

s = Seller("Gulbahor", "g@mail.com", "Samarqand", rating=4.8)
s.add_product("Keyboard", 10)
s.update_stock("Keyboard", -3)

print(s.get_stock())       
print(s)                    