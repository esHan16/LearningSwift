import UIKit

// function with parameter and return type

func functionWithParameters(name : String) -> String {
    return "Hello World, says \(name)"
}

print(functionWithParameters(name: "Eshan"))

// function without parameter and return type

func functionWithoutParameterAndReturnType() -> String {
    return "What's up !"
}

print(functionWithoutParameterAndReturnType())

// function with default parameter values

func functionWithDefaultParameterValues(name : String = "Rajesh"){
    print("\(name) says, Good Morning !")
}

functionWithDefaultParameterValues(name: "Eshan")
functionWithDefaultParameterValues()


// Function with multiple return values

func findMaxAndMin(number1 : Int, number2 : Int) -> (MaxValue : Int, MinValue : Int) {
    var max = number1 > number2 ? number1 : number2
    var min = number1 < number2 ? number1 : number2
    return(max, min)
}

var values = findMaxAndMin(number1: 23, number2: 45)
print(values.MaxValue)
print(values.MinValue)
