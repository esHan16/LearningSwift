class Developer {
    
    var additionClosure : ((Int) -> ())?
    
    func developerWillAddTwoNumber(number1 : Int, number2 : Int) {
        additionClosure!(number1 + number2)
    }
}

class Manager {
    var developer : Developer?
    
    init(developer: Developer?) {
        self.developer = developer
    }
    
    func addTwoNumber(number1 : Int, number2 : Int){
        
        self.developer?.additionClosure = { result in
            print("the result of addition of two number is \(result)")
        }
        
        self.developer?.developerWillAddTwoNumber(number1: number1, number2: number2)
        
    }
}

var managerObj = Manager(developer: Developer())
managerObj.addTwoNumber(number1: 3, number2: 5)
