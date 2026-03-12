class PersonClass {
    var name : String
    var age : Int
    
    init(name: String, age: Int) {
        self.name = name
        self.age = age
    }
    
    func eat(){
        print("\(self.name) eats")
    }
    
    func sleep(){
        print("\(self.name) sleep")
    }
    
    private func addTwoNumber(x : Int, y : Int){
        print(x + y)
    }
}

class EngineerClass : PersonClass {
    func doesWork(){
        print("\(self.name), who is an Engineer does some work")
    }
}

var objEngineer = EngineerClass(name: "Eshan", age: 26)
objEngineer.eat()
objEngineer.doesWork()

var objPerson = PersonClass(name: "Ram", age: 10)

//objPerson.addTwoNumber(x: 2, y: 5) (Not Possible)
//-------------

protocol PersonProtocol {
    var name : String {get set}
    var age : Int {get set}
    func doesWork()
}

struct Doctor : PersonProtocol {
    var name: String
    
    var age: Int
    
    func doesWork() {
        print("\(self.name) is Doctor ! looks to patient")
    }
}


var docObj = Doctor(name: "Raj", age: 27)
print(docObj.name)
docObj.doesWork()
