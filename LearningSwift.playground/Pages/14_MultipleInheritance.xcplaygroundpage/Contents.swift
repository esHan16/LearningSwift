class PersonA {
    func doSomething(){
        print("Does something")
    }
}

class PersonB {
    func doSomething(){
        print("Does something")
    }
}

// Multiple inheritance from classes 'PersonA' and 'PersonB'
// class Person : PersonA , PersonB {
//
// }

protocol Person1 {
    func doSomething()
}

protocol Person2 {
    func doSomething()
}

class Person : Person1, Person2 {
    func doSomething() {
        print("Does Something")
    }
}
