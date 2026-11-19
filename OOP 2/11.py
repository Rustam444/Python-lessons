class Account:
    def __init__(self,account_number,balance):
        self.number=account_number
        self.balance=balance

class saving_account(Account):
    def __init__(self, account_number, balance):
        super().__init__(account_number, balance)

class checking_account(Account):
    def __init__(self, account_number, balance,chegara):
        super().__init__(account_number, balance)
        self.chegara=chegara
    def info(self):
        if self.balance>=self.chegara:
            print( f"""
                    account:{self.number}
                    balance:{self.balance}
                    """)
        else:
            print("")
Accounts1=checking_account("id12345",50000,30000)
Accounts2=checking_account("id54321",25000,30000)
Accounts3=checking_account("id58974",36000,30000)
Accounts1.info()
Accounts2.info()
Accounts3.info()
