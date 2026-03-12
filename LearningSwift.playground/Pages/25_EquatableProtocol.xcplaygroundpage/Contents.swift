struct Student : Equatable {
    var name : String
    var age : Int
    var gender : String
    
    static func == (lhs : Student, rhs : Student) -> Bool {
        return lhs.name == rhs.name
    }
}

var student1 = Student(name: "Eshan", age: 26, gender: "Male")
var student2 = Student(name: "Rishi", age: 22, gender: "Male")
var student3 = Student(name: "Eshan", age: 26, gender: "Male")

if student1 == student2 {
    print("Same")
} else {
    print("Different")
}
