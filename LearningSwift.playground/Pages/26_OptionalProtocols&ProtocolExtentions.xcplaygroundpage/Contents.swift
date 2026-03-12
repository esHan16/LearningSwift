import Foundation
/*
 
 optional protocols can only be used by reference types
@objc protocol PersonProtocol {
    func eat()
    func sleep()
    @objc optional func work()
}

class Person : PersonProtocol {
    var name : String = ""
    var age : Int = 0
    func eat() {
        print("Person eats")
    }
    
    func sleep() {
        print("Person sleep")
    }
}

*/

protocol PersonProtocol {
    func eat()
    func sleep()
}

extension PersonProtocol {
    func work() {
        print("Person works (extension)")
    }
}

struct Person : PersonProtocol {
    func eat() {
        print("Person eats")
    }
    
    func sleep() {
        print("Person sleep")
    }
    
//    func work(){
//        print("Person work")
//    }
    
    var name : String
    var age : Int
}

var person1 = Person(name: "Eshan", age: 26)
person1.sleep()
person1.work()
