protocol Car {
    func carStarts()
    func carStops()
    func carHornSound()
}

class Audi : Car {
    func carStarts() {
        print("Audi Starts")
    }
    
    func carStops() {
        print("Audi Stops")
    }
    
    func carHornSound() {
        print("Audi Horn Sounds")
    }
}

class BMW : Car {
    func carStarts() {
        print("BMW Starts")
    }
    
    func carStops() {
        print("BMW Stops")
    }
    
    func carHornSound() {
        print("BMW Horn Sounds")
    }
}
