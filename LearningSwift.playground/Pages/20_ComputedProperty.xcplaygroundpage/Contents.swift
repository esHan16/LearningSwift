import Foundation

struct InterstCalculator {
    var pricipalAmount : Double
    var rate : Double
    var time : Double
    
    var simpleInterest : Double {
        get {
            return (pricipalAmount * rate * time) / 100
        }
    }
}

struct Square {
    var side : Double
    var area : Double {
        get {
            return side * side
        }
        set {
            side = sqrt(newValue)
        }
    }
}

var square = Square(side: 24)
print(square.area)

square.area = 16
print(square.side)


var loanCalculator = InterstCalculator(pricipalAmount: 2000, rate: 10, time: 24)
print(loanCalculator.simpleInterest)
