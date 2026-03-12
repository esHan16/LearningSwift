
var colorSet : Set<String> = ["Blue", "Red", "Green", "Red", "Green"]

var colorArray : [String] = ["Blue", "Red", "Green", "Red", "Green"]

print(colorSet)
print(colorArray)


struct Person : Hashable {
    var name : String
    var age : Int
}

var personSet : Set<Person> = [Person(name: "Eshan", age: 23),
                               Person(name: "Rishi", age: 23),
                               Person(name: "Eshan", age: 26)]

for person in personSet {
    print("\(person.name) : \(person.age)")
}
