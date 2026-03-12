protocol Car {
    func carStarts()
    func carStops()
    func carHorns()
}

extension Car {
    func carCrashes() {
        print("Car got crashed")
    }
}

class Audi : Car {
    func carStarts() {
        print("Audi Starts")
    }
    
    func carStops() {
        print("Audi Stops")
    }
    
    func carHorns() {
        print("Audi Horns")
    }
    
    
}

class BMW : Car {
    func carStarts() {
        print("BMW Starts")
    }
    
    func carStops() {
        print("BMW Stops")
    }
    
    func carHorns() {
        print("BMW Horns")
    }
}

var bmw = BMW()
bmw.carStarts()

var audi = Audi()
audi.carStarts()

audi.carCrashes()
