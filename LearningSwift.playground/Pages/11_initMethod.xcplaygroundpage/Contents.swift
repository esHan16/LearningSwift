struct Car {
    var quantity : Int
    var cost : Int
    var color : String = "Green"
    var name : String = "Audi Q3"
    
    init(quantity: Int, cost: Int) {
        self.quantity = quantity
        self.cost = cost
    }
}

//var carObj = Car(quantity: 12, cost: 2000, color: "Black", name: "BMW-X5")
//print(carObj.quantity)

var carObj1 = Car(quantity: 23, cost: 1400)
print(carObj1)


class Person {
    var name : String
    var age : Int
    init(name: String, age: Int) {
        self.name = name
        self.age = age
    }
}

var personObj = Person(name: "Eshan", age: 26)
print(personObj.name)

// failable init

class Laptop {
    var laptopId : String
    init?(laptopId: String) {
        if (laptopId.count < 12){
            return nil
        }
        self.laptopId = laptopId
    }
}

var laptop = Laptop(laptopId: "qwerty123")
print(laptop?.laptopId ?? "Invalid Id")


class Cake {
    var quantity : Int
    var flavour : String
    
    init(quantity: Int, flavour: String) {
        self.quantity = quantity
        self.flavour = flavour
    }
    
    convenience init(quanlity : Int){
        self.init(quantity: quanlity, flavour: "Chocolate")
    }
}

var objCake = Cake(quanlity: 12)
print(objCake.quantity)
