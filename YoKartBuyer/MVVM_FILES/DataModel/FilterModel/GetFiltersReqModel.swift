import Foundation
class GetFiltersReqModel {
    
    //MARK:- VARIABLE
    var keyword : String?
    var category : String?
    var shop_id : Int?
    var top_products : Int?
    var featured : Int?
    var brand : String?
    var brand_id: Int?
    var sortBy: String?
    var position: Int?
    var condition_id: String?
    
    init() {}
    func requestParameters() -> [String: Any] {
        var dataDict = [String:Any]()
        dataDict["keyword"] = keyword
        dataDict["category"] = category
        dataDict["shop_id"] = shop_id
        dataDict["featured"] = featured
        dataDict["top_products"] = top_products
        dataDict["brand"] = brand
        dataDict["brand_id"] = brand_id
        dataDict["position"] = position
        return dataDict
    }
}



       

