class Person {
    var firstName : String = ""
    var middleName : String?
    var lastName : String = ""
    
    func printFullName(){
        if middleName != nil {
            print("\(firstName) \(middleName!) \(lastName)")
        } else {
            print("\(firstName) \(lastName)")
        }
    }
}

var person = Person()
person.firstName = "Eshan"
person.middleName = "V"
person.lastName = "Verma"

person.printFullName()
