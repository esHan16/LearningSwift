
struct Person {
    var name : String
    var age : Int
    var profession : String
}

var person1 = Person(name: "Eshan", age: 26, profession: "Software Engineer")
print(person1.name)
print(person1.age)
print(person1.profession)

var person2 = person1
person2.name = "Ram"
print(person1.name)
print(person2.name)
