func displayName(name : String?) {
    guard name != nil, isValid(name: name!) else {
        print("Value of name is empty")
        return
    }
    print("\(name!) says, Hi!")
}

func isValid(name : String) -> Bool {
    return name.count > 4 ? true : false
}

displayName(name: nil)
displayName(name: "Ram")
