class Calculator {
    func calculateSum(number1 : Int, number2 : Int) -> Int {
        return number1 + number2
    }
}

var calculatorObject = Calculator()
print(calculatorObject.calculateSum(number1: 23, number2: 24))
