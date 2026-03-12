class Person {
    var name : String
    
    weak var job : Job?
    
    init(name: String) {
        print("init called for Person Class")
        self.name = name
    }
    
    deinit {
        print("deinit called for Person Class")
    }
}

class Job {
    var job : String
    
    weak var person : Person?
    
    init(job: String) {
        print("init called for Person Class")
        self.job = job
    }
    
    deinit {
        print("deinit called for Job Class")
    }
}

//var person1 : Person?
//var person2 : Person?
//
//if (true){
//    var personObj = Person(name: "Eshan")
//    person1 = personObj
//    person2 = personObj
//}
//
//person1 = nil
//person2 = nil


if (true) {
    var personObj = Person(name: "Eshan")
    var jobObj = Job(job: "Engineer")
    // creates strong reference cycle for which we use weak keyword
    personObj.job = jobObj
    jobObj.person = personObj
}
