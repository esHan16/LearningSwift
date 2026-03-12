
protocol ElectricalEquipment {
    var voltage : Int {get set}
    func equipmentStarts()
}

protocol HydroElectricEquipment {
    var voltage : Int {get set}
    func equipmentStarts()
}

class Microwave : ElectricalEquipment {
    var voltage: Int
    
    init?(voltage: Int) {
        guard voltage > 220 && voltage < 440 else {
            print("Inadequate voltage supply for Microwave")
            return nil
        }
        self.voltage = voltage
    }
    
    func equipmentStarts() {
        print("Microwave started !!")
    }
    
    
}

class Dishwasher : HydroElectricEquipment {
    var voltage: Int
    
    init?(voltage: Int) {
        guard voltage > 220 && voltage < 300 else {
            print("Inadequate voltage supply for Dishwasher")
            return nil
        }
        self.voltage = voltage
    }
    
    func equipmentStarts() {
        print("Dishwasher started !!")
    }
}

class Kitchen {
    var dishwasher : Dishwasher?
    var microwave : Microwave?
}

var kitchenObject = Kitchen()
kitchenObject.dishwasher = Dishwasher(voltage: 230)
kitchenObject.dishwasher?.equipmentStarts()

kitchenObject.microwave = Microwave(voltage: 10)
kitchenObject.microwave?.equipmentStarts()
