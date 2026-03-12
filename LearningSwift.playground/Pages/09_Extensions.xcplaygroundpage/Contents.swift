extension Int {
    func absoluteValue() -> Int {
        if self < 0 {
            return self * -1
        } else {
            return self
        }
    }
}

var number : Int = -16
print(number.absoluteValue())
