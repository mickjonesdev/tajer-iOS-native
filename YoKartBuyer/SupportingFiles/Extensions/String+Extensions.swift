import Foundation
import UIKit

extension NSAttributedString {
    func uppercased() -> NSAttributedString {

        let result = NSMutableAttributedString(attributedString: self)

        result.enumerateAttributes(in: NSRange(location: 0, length: length), options: []) {_, range, _ in
            result.replaceCharacters(in: range, with: (string as NSString).substring(with: range).uppercased())
        }

        return result
    }
    var isNilAttributedString: NSAttributedString?{
        return self.string.isEmpty ? nil : self
    }
    
    
}

extension String {
    
    var removeSpecialCharacters: String {
            let validCharacters = Set("abcdefghijklmnopqrstuvwxyz ABCDEFGHIJKLKMNOPQRSTUVWXYZ1234567890.:?=/-%")
            return self.filter {validCharacters.contains($0) }
        }
    
    func stringByAddingPercentEncodingForRFC3986() -> String? {
        let unreserved = "-._~/?|&!||%#@^)(,"
        let allowed = NSMutableCharacterSet.alphanumeric()
        allowed.addCharacters(in: unreserved)
        return addingPercentEncoding(withAllowedCharacters: allowed as CharacterSet)
      }
    func whiteSpaceCount() -> Int {
        return self.trimmingCharacters(in: NSCharacterSet.whitespacesAndNewlines).count
        
    }
    
    var toBoolValue: Bool {
        return (self as NSString).boolValue
    }
    
    var asciiString: String {
           return String(self.unicodeScalars.filter{ $0.isASCII })
       }
    
    func localizeWithFormat(arguments: CVarArg...) -> String{
           return String(format: self.localized, arguments: arguments)
        }
    
    var trim: String {
        return self.trimmingCharacters(in: CharacterSet.whitespacesAndNewlines)
    }
    
    func removeRepitationToOnce(ofString string: String) -> String {
        return self.replacingOccurrences(of: "(\(string))+", with: string, options: .regularExpression, range: nil)
    }
    
    var isValidMobileNumber: Bool {
        let PHONE_REGEX = "^[7-9][0-9]{9}$";
        let phoneTest = NSPredicate(format: "SELF MATCHES %@", PHONE_REGEX)
        let result =  phoneTest.evaluate(with: self)
        return result
    }
     
    public func isValidPassword() -> Bool {
        let passwordRegex = "^(?=.*[A-Za-z])(?=.*\\d)[A-Za-z\\d]{8,}$"
        return NSPredicate(format: "SELF MATCHES %@", passwordRegex).evaluate(with: self)
    }
        
    var isValidMobileNO: Bool {
        do {
            let regex = try NSRegularExpression(pattern: "^(\\+\\d{1,2}\\s)?\\(?\\d{3}\\)?[\\s.-]?\\d{3}[\\s.-]?\\d{4}$", options: .caseInsensitive)
            return regex.firstMatch(in: self, options: NSRegularExpression.MatchingOptions(rawValue: 0), range: NSMakeRange(0, self.count)) != nil
        } catch {
            return false
        }
        //        return self.rangeOfCharacter(from: CharacterSet(charactersIn: "+-0123456789").inverted) == nil
    }
    
    var isValidNumber: Bool {
        return self.rangeOfCharacter(from: CharacterSet(charactersIn: "0123456789").inverted) == nil
    }
    
    var isValidEmail: Bool {
        do {
            let regex = try NSRegularExpression(pattern: "^[a-zA-Z0-9.!#$%&'*+/=?^_`{|}~-]+@[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?(?:\\.[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?)*$", options: .caseInsensitive)
            return regex.firstMatch(in: self, options: NSRegularExpression.MatchingOptions(rawValue: 0), range: NSMakeRange(0, self.count)) != nil
        } catch {
            return false
        }
    }
    func toDate(withFormattar format: String)-> String? {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd hh:mm:ss"
        if let dateFromString = dateFormatter.date(from: self) {
            dateFormatter.dateFormat = "dd-MM-yyyy"
            return dateFormatter.string(from: dateFromString)
        }
        return nil
//        let dateFormatter = DateFormatter()
//        dateFormatter.dateFormat = format.trim
//        return dateFormatter.date(from: self.trim)
    }
    
    func htmlStringToAttributedString() -> NSMutableAttributedString {
        guard let data = self.data(using: .utf8) else { return NSMutableAttributedString() }
        do {
            let options: [NSAttributedString.DocumentReadingOptionKey : Any] = [
                .documentType:      NSAttributedString.DocumentType.html,
                .characterEncoding: String.Encoding.utf8.rawValue
            ]
            let attributedString = try NSAttributedString(data: data, options: options, documentAttributes: nil)
            return NSMutableAttributedString(attributedString: attributedString)
        } catch {
            return NSMutableAttributedString()
        }
    }
    
    func dateFromString(format:String) -> Date? {
        let dateFormatter:DateFormatter = DateFormatter()
        dateFormatter.dateFormat = format
        if let dtDate = dateFormatter.date(from: self){
            return dtDate as Date?
        }
        return nil
    }
    
    var emptyIsNIL: String? {
        return self.trim == "" ? nil : self
    }
    
    var isBackSpace: Bool {
        let  char = self.cString(using: String.Encoding.utf8)!
        let isBackSpace = strcmp(char, "\\b")
        return (isBackSpace == -92)
    }
    
    var toCharacterArray: [Character] {
        return Array(self)
    }
    
    var toMPRNFormat: String {
        let string = self.replacingOccurrences(of: " ", with: "")
        var MPRNNumber = ""
        for (i,c) in string.enumerated() {
            if i % 3 == 0 {
                MPRNNumber.append(" ")
            }
            MPRNNumber.append(c)
        }
        return MPRNNumber.trim
    }
    
    func toAttributedString()-> NSMutableAttributedString {
        return NSMutableAttributedString(string: self)
    }
    
    var toInt : Int? {
        return Int(self)
    }
    
    var toFloat : Float? {
        return Float(self)
    }
    
    var toDouble : Double? {
        return Double(self)
    }
    
    var toString : String {
        return String(self)
    }
    
    
    func convertToDictionary() -> [String: Any]? {
        if let data = self.data(using: .utf8) {
            do {
                return try JSONSerialization.jsonObject(with: data, options: []) as? [String: Any]
            } catch {
                print(error.localizedDescription)
            }
        }
        return nil
    }
    
    static let numberFormatter = NumberFormatter()
    var doubleValue: Double {
        String.numberFormatter.decimalSeparator = "."
        if let result =  String.numberFormatter.number(from: self) {
            return result.doubleValue
        } else {
            String.numberFormatter.decimalSeparator = ","
            if let result = String.numberFormatter.number(from: self) {
                return result.doubleValue
            }
        }
        return 0
    }
}

extension Bool {
    var toString: String {
        return self ? "1" : "0"
    }
}

extension Int {
    var toString: String {
        return String(self)
    }
    var toBoolean: Bool {
        return self >= 1
    }
}

extension Double {
    var toString: String {
        return String(format: "%g", self)
    }
}

extension Array {

    mutating func remove(at indexs: [Int]) {
        guard !isEmpty else { return }
        let newIndexs = Set(indexs).sorted(by: >)
        newIndexs.forEach {
            guard $0 < count, $0 >= 0 else { return }
            remove(at: $0)
        }
    }

}

extension Date
{
    func toString( dateFormat format  : String ) -> String
    {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = format
        return dateFormatter.string(from: self)
    }

}

enum DateFormatterType: String {
    case yearMonthDay = "yyyy-MM-dd" // year-month-day
    case fullDateWithTimeSeconds = "yyyy-MM-dd'T'HH:mm:ss"
    case dayNameWithMonthYear  = "EEEE, MMM d, yyyy"
    case newDateFormat = "dd-MMM-yyyy, HH:mm:ss"
    case orderListDateFormat = "dd-MMM-yyyy"
}
