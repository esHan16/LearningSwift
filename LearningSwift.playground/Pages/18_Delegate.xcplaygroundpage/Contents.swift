protocol AdditionDelegate : AnyObject {
    func additionResult(result : Int)
}

class Developer {
    
    weak var managerRefernece : AdditionDelegate?
    
    func didAddTwoNumber(number1 : Int , number2 : Int) {
        var result = number1 + number2
        self.managerRefernece?.additionResult(result: result)
    }
}

class Manager : AdditionDelegate {
    
    var developerReference : Developer?
    
    init(developerReference: Developer?) {
        self.developerReference = developerReference
        developerReference?.managerRefernece = self
    }
    
    func addTwoNumber(number1 : Int, number2 : Int){
        self.developerReference?.didAddTwoNumber(number1: number1, number2: number2)
    }
    
    func additionResult(result : Int){
        print("Addition Result : \(result)")
    }
    
}

var managerObj = Manager(developerReference: Developer())

managerObj.addTwoNumber(number1: 23, number2: 34)
