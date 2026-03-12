class Bank {
    var accountBalance : Int {
        didSet {
            print("Current account balance is \(self.accountBalance)")
        }
        
        willSet (newAccontBalance) {
            if newAccontBalance > 5000 {
                auditRefer()
            }
        }
    }
    
    init(accountBalance: Int) {
        self.accountBalance = accountBalance
    }
    
    func addAmount(amount : Int){
        self.accountBalance += amount
    }
    
    func withdrawAmount(amount : Int){
        self.accountBalance -= amount
    }
    
    func auditRefer(){
        print("Audit Refer")
    }
}

var bank = Bank(accountBalance: 10000)
bank.addAmount(amount: 1500)
bank.withdrawAmount(amount: 500)
