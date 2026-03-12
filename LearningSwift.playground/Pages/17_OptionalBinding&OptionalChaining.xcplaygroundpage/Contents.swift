class Computer {
    var quantity : Int
    init(quantity: Int) {
        self.quantity = quantity
    }
}

class ComputerShop {
    var computer : Computer?
}

var computerShopObject = ComputerShop()
computerShopObject.computer = Computer(quantity: 4)

// optinal binding
if let computer = computerShopObject.computer {
    print(computer.quantity)
}


print(computerShopObject.computer?.quantity ?? 0) // Optional Chaining
