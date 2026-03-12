var additionOfTwoNumbers : (Int, Int) -> Int = { number1, number2 in
    return number1 + number2
}

var result = additionOfTwoNumbers(2, 4)
print(result)


func performOperation(number1 : Int, number2 : Int, operation : (Int, Int) -> Int){
    var result = operation(number1, number2)
    print(result)
}

performOperation(number1: 213, number2: 43, operation: additionOfTwoNumbers)

performOperation(number1: 2, number2: 40) { a, b in
    return a * b
}


