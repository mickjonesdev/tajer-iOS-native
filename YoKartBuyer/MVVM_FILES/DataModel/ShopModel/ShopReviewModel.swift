import Foundation

extension PostVM {
    //MARK:- Shop review List Parsing
    func shopreviewData(responseDict : ResponseJSON){
        var requestData : ShopReviewDataModel?
        if let responseData = try? responseDict["data"].rawData() {
            do {
                requestData = try JSONDecoder().decode(ShopReviewDataModel.self, from: responseData)
            } catch let error {
                print(error)
            }
        }
        shopReviewList = requestData
    }
}
struct BaseReviewDataModel : Codable {
    let status : String?
    let responseCode : String?
    let msg : String?
    var data : ReviewWithDetailDataModel?
    enum CodingKeys: String, CodingKey {
        case status = "status"
        case responseCode = "responseCode"
        case msg = "msg"
        case data = "data"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        status = try values.decodeIfPresent(String.self, forKey: .status)
        responseCode = try values.decodeIfPresent(String.self, forKey: .responseCode)
        msg = try values.decodeIfPresent(String.self, forKey: .msg)
        data = try values.decodeIfPresent(ReviewWithDetailDataModel.self, forKey: .data)
    }
}
struct HelpFulBaseReviewDataModel : Codable {
    let status : String?
    let responseCode : String?
    let msg : String?
    var data : HelpFulReviewDataModel?
    enum CodingKeys: String, CodingKey {
        case status = "status"
        case responseCode = "responseCode"
        case msg = "msg"
        case data = "data"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        status = try values.decodeIfPresent(String.self, forKey: .status)
        responseCode = try values.decodeIfPresent(String.self, forKey: .responseCode)
        msg = try values.decodeIfPresent(String.self, forKey: .msg)
        data = try values.decodeIfPresent(HelpFulReviewDataModel.self, forKey: .data)
    }
}
struct HelpFulReviewDataModel : Codable {
    let currencySymbol : String?
    let totalFavouriteItems : String?
    let totalUnreadMessageCount : String?
    let totalUnreadNotificationCount : String?
    let cartItemsCount : String?
    let helpful : String?
    let notHelpful : String?
    
    
    enum CodingKeys: String, CodingKey {
        
        case currencySymbol = "currencySymbol"
        case totalFavouriteItems = "totalFavouriteItems"
        case totalUnreadMessageCount = "totalUnreadMessageCount"
        case totalUnreadNotificationCount = "totalUnreadNotificationCount"
        case cartItemsCount = "cartItemsCount"
        case helpful = "helpful"
        case notHelpful = "notHelpful"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        currencySymbol = try values.decodeIfPresent(String.self, forKey: .currencySymbol)
        totalFavouriteItems = try values.decodeIfPresent(String.self, forKey: .totalFavouriteItems)
        totalUnreadMessageCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadMessageCount)
        totalUnreadNotificationCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadNotificationCount)
        cartItemsCount = try values.decodeIfPresent(String.self, forKey: .cartItemsCount)
        helpful = try values.decodeIfPresent(String.self, forKey: .helpful)
        notHelpful = try values.decodeIfPresent(String.self, forKey: .notHelpful)
    }
}
struct ReviewWithDetailDataModel : Codable {
    let currencySymbol : String?
    let totalFavouriteItems : String?
    let totalUnreadMessageCount : String?
    let totalUnreadNotificationCount : String?
    let cartItemsCount : String?
    var reviewsList : [ReviewsList]?
    let page : String?
    let pageCount : String?
    let recordCount : String?
    
    
    enum CodingKeys: String, CodingKey {
        
        case currencySymbol = "currencySymbol"
        case totalFavouriteItems = "totalFavouriteItems"
        case totalUnreadMessageCount = "totalUnreadMessageCount"
        case totalUnreadNotificationCount = "totalUnreadNotificationCount"
        case cartItemsCount = "cartItemsCount"
        case reviewsList = "reviewsList"
        case page = "page"
        case pageCount = "pageCount"
        case recordCount = "recordCount"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        currencySymbol = try values.decodeIfPresent(String.self, forKey: .currencySymbol)
        totalFavouriteItems = try values.decodeIfPresent(String.self, forKey: .totalFavouriteItems)
        totalUnreadMessageCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadMessageCount)
        totalUnreadNotificationCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadNotificationCount)
        cartItemsCount = try values.decodeIfPresent(String.self, forKey: .cartItemsCount)
        reviewsList = try values.decodeIfPresent([ReviewsList].self, forKey: .reviewsList)
        page = try values.decodeIfPresent(String.self, forKey: .page)
        pageCount = try values.decodeIfPresent(String.self, forKey: .pageCount)
        recordCount = try values.decodeIfPresent(String.self, forKey: .recordCount)
    }
}

struct ShopReviewDataModel : Codable {
    let currencySymbol : String?
    let totalFavouriteItems : String?
    let totalUnreadMessageCount : String?
    let totalUnreadNotificationCount : String?
    let cartItemsCount : String?
    let reviewsList : [ReviewsList]?
    let page : String?
    let pageCount : String?
    let postedData : PostedData?
    let startRecord : String?
    let totalRecords : String?
    
    enum CodingKeys: String, CodingKey {
        
        case currencySymbol = "currencySymbol"
        case totalFavouriteItems = "totalFavouriteItems"
        case totalUnreadMessageCount = "totalUnreadMessageCount"
        case totalUnreadNotificationCount = "totalUnreadNotificationCount"
        case cartItemsCount = "cartItemsCount"
        case reviewsList = "reviewsList"
        case page = "page"
        case pageCount = "pageCount"
        case postedData = "postedData"
        case startRecord = "startRecord"
        case totalRecords = "totalRecords"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        currencySymbol = try values.decodeIfPresent(String.self, forKey: .currencySymbol)
        totalFavouriteItems = try values.decodeIfPresent(String.self, forKey: .totalFavouriteItems)
        totalUnreadMessageCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadMessageCount)
        totalUnreadNotificationCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadNotificationCount)
        cartItemsCount = try values.decodeIfPresent(String.self, forKey: .cartItemsCount)
        reviewsList = try values.decodeIfPresent([ReviewsList].self, forKey: .reviewsList)
        page = try values.decodeIfPresent(String.self, forKey: .page)
        pageCount = try values.decodeIfPresent(String.self, forKey: .pageCount)
        postedData = try values.decodeIfPresent(PostedData.self, forKey: .postedData)
        startRecord = try values.decodeIfPresent(String.self, forKey: .startRecord)
        totalRecords = try values.decodeIfPresent(String.self, forKey: .totalRecords)
    }
}


struct PostedData : Codable {
    let shop_user_id : String?
    let shop_id : String?
    let page : String?
    let orderBy : String?
    let pageSize : String?
    
    enum CodingKeys: String, CodingKey {
        
        case shop_user_id = "shop_user_id"
        case shop_id = "shop_id"
        case page = "page"
        case orderBy = "orderBy"
        case pageSize = "pageSize"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        shop_user_id = try values.decodeIfPresent(String.self, forKey: .shop_user_id)
        shop_id = try values.decodeIfPresent(String.self, forKey: .shop_id)
        page = try values.decodeIfPresent(String.self, forKey: .page)
        orderBy = try values.decodeIfPresent(String.self, forKey: .orderBy)
        pageSize = try values.decodeIfPresent(String.self, forKey: .pageSize)
    }
    
}

struct ReviewsList : Codable {
    let selprod_id : String?
    let product_name : String?
    let selprod_title : String?
    let spreview_id : String?
    let spreview_seller_user_id : String?
    let shop_rating : String?
    let prod_rating : String?
    let spreview_title : String?
    let spreview_description : String?
    let spreview_posted_on : String?
    let spreview_postedby_user_id : String?
    let user_name : String?
    let usersMarked : String?
    var helpful : String?
    var notHelpful : String?
    let countUsersMarked : String?
    let user_image : String?
    let images : [ReviewImages]?
    let ratingAspects : [RatingAspects]?
    let spreview_selprod_id : String?
    let user_updated_on : String?
    let sprh_helpful :String?

    
    enum CodingKeys: String, CodingKey {
        case sprh_helpful = "sprh_helpful"
        case selprod_id = "selprod_id"
        case product_name = "product_name"
        case selprod_title = "selprod_title"
        case spreview_id = "spreview_id"
        case spreview_description = "spreview_description"
        case countUsersMarked = "countUsersMarked"
        case helpful = "helpful"
        case user_image = "user_image"
        case user_name = "user_name"
        case images = "images"
        case spreview_title = "spreview_title"
        case spreview_posted_on = "spreview_posted_on"
        case ratingAspects = "ratingAspects"
        case spreview_postedby_user_id = "spreview_postedby_user_id"
        case spreview_selprod_id = "spreview_selprod_id"
        case user_updated_on = "user_updated_on"
        case notHelpful = "notHelpful"
        case usersMarked = "usersMarked"
        case spreview_seller_user_id = "spreview_seller_user_id"
        case shop_rating = "shop_rating"
        case prod_rating = "prod_rating"
    }
    
    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        sprh_helpful = try values.decodeIfPresent(String.self, forKey: .sprh_helpful)
        selprod_id = try values.decodeIfPresent(String.self, forKey: .selprod_id)
        product_name = try values.decodeIfPresent(String.self, forKey: .product_name)
        selprod_title = try values.decodeIfPresent(String.self, forKey: .selprod_title)
        spreview_id = try values.decodeIfPresent(String.self, forKey: .spreview_id)
        spreview_seller_user_id = try values.decodeIfPresent(String.self, forKey: .spreview_seller_user_id)
        spreview_title = try values.decodeIfPresent(String.self, forKey: .spreview_title)
        spreview_description = try values.decodeIfPresent(String.self, forKey: .spreview_description)
        spreview_posted_on = try values.decodeIfPresent(String.self, forKey: .spreview_posted_on)
        spreview_postedby_user_id = try values.decodeIfPresent(String.self, forKey: .spreview_postedby_user_id)
        user_name = try values.decodeIfPresent(String.self, forKey: .user_name)
        usersMarked = try values.decodeIfPresent(String.self, forKey: .usersMarked)
        helpful = try values.decodeIfPresent(String.self, forKey: .helpful)
        notHelpful = try values.decodeIfPresent(String.self, forKey: .notHelpful)
        countUsersMarked = try values.decodeIfPresent(String.self, forKey: .countUsersMarked)
        
        user_image = try values.decodeIfPresent(String.self, forKey: .user_image)
        images = try values.decodeIfPresent([ReviewImages].self, forKey: .images)
        ratingAspects = try values.decodeIfPresent([RatingAspects].self, forKey: .ratingAspects)
        spreview_selprod_id = try values.decodeIfPresent(String.self, forKey: .spreview_selprod_id)
        user_updated_on = try values.decodeIfPresent(String.self, forKey: .user_updated_on)
        shop_rating = try values.decodeIfPresent(String.self, forKey: .shop_rating)
        prod_rating = try values.decodeIfPresent(String.self, forKey: .prod_rating)
    }
}

struct ReviewImages : Codable {
    let imageUrl : String?
    let largeImageUrl : String?

    enum CodingKeys: String, CodingKey {

        case imageUrl = "imageUrl"
        case largeImageUrl = "largeImageUrl"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        imageUrl = try values.decodeIfPresent(String.self, forKey: .imageUrl)
        largeImageUrl = try values.decodeIfPresent(String.self, forKey: .largeImageUrl)
    }
    
    init(imageURL: String, largeImageURL: String? = nil) {
        self.imageUrl = imageURL
        self.largeImageUrl = largeImageURL
    }
}


struct RatingAspects : Codable {
    let ratingtype_id : String?
    let sprating_spreview_id : String?
    let sprating_rating : String?
    let ratingtype_name : String?

    enum CodingKeys: String, CodingKey {

        case ratingtype_id = "ratingtype_id"
        case sprating_spreview_id = "sprating_spreview_id"
        case sprating_rating = "sprating_rating"
        case ratingtype_name = "ratingtype_name"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        ratingtype_id = try values.decodeIfPresent(String.self, forKey: .ratingtype_id)
        sprating_spreview_id = try values.decodeIfPresent(String.self, forKey: .sprating_spreview_id)
        sprating_rating = try values.decodeIfPresent(String.self, forKey: .sprating_rating)
        ratingtype_name = try values.decodeIfPresent(String.self, forKey: .ratingtype_name)
    }
}




