enum BikeError : Error {
    case InsufficientPetrol(qunatity : Int)
}

struct Bike {
    func startBike(petrolQuantity : Int) throws -> String {
        if petrolQuantity < 4 {
            throw BikeError.InsufficientPetrol(qunatity: 4 - petrolQuantity)
        }
        return "Bike is ready to go for journey"
    }
}

var bikeObj = Bike()

do {
    var printabelLog = try bikeObj.startBike(petrolQuantity: 3)
    print(printabelLog)
} catch BikeError.InsufficientPetrol(let quantity){
    print("Error : Insufficient Petrol by \(quantity) lt")
}

