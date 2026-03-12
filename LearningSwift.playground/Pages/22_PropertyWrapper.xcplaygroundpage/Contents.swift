
import Foundation

@propertyWrapper
struct EmailPropertyWrapper {
    var value : String
    var wrappedValue: String {
        get
        {
            return isValidEmail(email: value) ? value : ""
        }
        set
        {
            value = newValue
        }
    }
    
    init(wrappedValue: String) {
        self.value = wrappedValue
    }
    
    private func isValidEmail(email: String) -> Bool {
        let regex = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-za-z]{2,64}"
        let pred = NSPredicate(format: "SELF MATCHES %@", regex)
        return pred.evaluate(with: email)
    }
}

class ValidateEmail {
    var name: String

    @EmailPropertyWrapper var email: String

    init(name: String, email: String) {
        self.name = name
        self.email = email
    }

    func isValidationSucceed() {
        if name.count > 0 && email.count > 0 {
            print("VALIDATION SUCCESSFUL")
        } else {
            print("VALIDATION FAILED")
        }
    }
}


let validateID = ValidateEmail(
    name: "Eshan",
    email: "eshan@gmail.com"
)

validateID.isValidationSucceed()
