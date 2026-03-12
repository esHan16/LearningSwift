typealias closure = (Int, Int) -> Int

var additionClosure : closure = {a , b in
    return a + b
}

var result = additionClosure(2, 3)
print(result)

// auto - closures

func printGoodMorning(isMorning : Bool, name : @autoclosure () -> String){
    if isMorning {
        print("Good Morning is Printed \(name())")
    }
}

func assignName(name : String) -> String {
    print("assignName method called")
    return name
}

//printGoodMorning(isMorning: true, name: assignName(name: "Eshan"))

// Without using auto-closures
//printGoodMorning(isMorning: false) {
//    assignName(name: "Eshan")
//}

// With using auto-closures
printGoodMorning(isMorning: true, name: "Eshan")
