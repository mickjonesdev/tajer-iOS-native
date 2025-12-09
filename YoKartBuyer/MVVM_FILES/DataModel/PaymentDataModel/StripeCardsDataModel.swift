//
//  StripeCardsDataModel.swift
//  YoKartBuyer
//
//  Created by Mac on 7/15/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation

struct StripeCardListModel : Codable {
    let currencySymbol : String?
    let totalFavouriteItems : String?
    let totalUnreadMessageCount : String?
    let totalUnreadNotificationCount : String?
    let cartItemsCount : String?
    let orderInfo : OrderInfo?
    let paymentAmount : String?
    let customerId : String? //cus_IH0amTqBqoFJP3
    let savedCards : [StripeCardModel]?
    var customerInfo : CustomerInfo?
    let clientSecret : String?
    var defaultSource : String?
    let paymentIntendId : String?
    let confirmationRequired : String?

    enum CodingKeys: String, CodingKey {

        case currencySymbol = "currencySymbol"
        case totalFavouriteItems = "totalFavouriteItems"
        case totalUnreadMessageCount = "totalUnreadMessageCount"
        case totalUnreadNotificationCount = "totalUnreadNotificationCount"
        case cartItemsCount = "cartItemsCount"
        case customerInfo = "customerInfo"
        case customerId = "customerId"
        case orderInfo = "orderInfo"
        case savedCards = "savedCards"
        case paymentAmount = "paymentAmount"
        case clientSecret = "clientSecret"
        case defaultSource = "defaultSource"
        case paymentIntendId = "paymentIntendId"
        case confirmationRequired = "confirmationRequired"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        currencySymbol = try values.decodeIfPresent(String.self, forKey: .currencySymbol)
        totalFavouriteItems = try values.decodeIfPresent(String.self, forKey: .totalFavouriteItems)
        totalUnreadMessageCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadMessageCount)
        totalUnreadNotificationCount = try values.decodeIfPresent(String.self, forKey: .totalUnreadNotificationCount)
        cartItemsCount = try values.decodeIfPresent(String.self, forKey: .cartItemsCount)
        customerInfo = try values.decodeIfPresent(CustomerInfo.self, forKey: .customerInfo)
        paymentAmount = try values.decodeIfPresent(String.self, forKey: .paymentAmount)
        customerId = try values.decodeIfPresent(String.self, forKey: .customerId)
        savedCards = try values.decodeIfPresent([StripeCardModel].self, forKey: .savedCards)
        orderInfo = try values.decodeIfPresent(OrderInfo.self, forKey: .customerInfo)
        clientSecret = try values.decodeIfPresent(String.self, forKey: .clientSecret)
        defaultSource = try values.decodeIfPresent(String.self, forKey: .defaultSource)
        paymentIntendId = try values.decodeIfPresent(String.self, forKey: .paymentIntendId)
        confirmationRequired = try values.decodeIfPresent(String.self, forKey: .confirmationRequired)
    }

}

struct OrderInfo : Codable {
    let customer_shipping_postcode : String?
    let customer_shipping_address_2 : String?
    let customer_billing_postcode : String?
    let order_site_commission : String?
    let order_language_id : String?
    let customer_shipping_phone : String?
    let customer_billing_address_1 : String?
    let customer_name : String?
    let customer_billing_country : String?
    let id : String?
    let paypal_bn : String?
    let customer_billing_phone : String?
    let customer_billing_state : String?
    let order_type : String?
    let customer_shipping_city : String?
    let invoice : String?
    let customer_billing_name : String?
    let customer_billing_city : String?
    let customer_billing_address_2 : String?
    let customer_shipping_address_1 : String?
    let order_tax_charged : String?
    let order_wallet_amount_charge : String?
    let customer_phone : String?
    let customer_shipping_country_code : String?
    let customer_shipping_state : String?
    let customer_id : String?
    let order_language : String?
    let site_system_admin_email : String?
    let customer_billing_country_code : String?
    let order_is_paid : String?
    let order_currency_code : String?
    let customer_email : String?
    let customer_shipping_name : String?
    let site_system_name : String?
    let customer_shipping_country : String?

    enum CodingKeys: String, CodingKey {

        case customer_shipping_postcode = "customer_shipping_postcode"
        case customer_shipping_address_2 = "customer_shipping_address_2"
        case customer_billing_postcode = "customer_billing_postcode"
        case order_site_commission = "order_site_commission"
        case order_language_id = "order_language_id"
        case customer_shipping_phone = "customer_shipping_phone"
        case customer_billing_address_1 = "customer_billing_address_1"
        case customer_name = "customer_name"
        case customer_billing_country = "customer_billing_country"
        case id = "id"
        case paypal_bn = "paypal_bn"
        case customer_billing_phone = "customer_billing_phone"
        case customer_billing_state = "customer_billing_state"
        case order_type = "order_type"
        case customer_shipping_city = "customer_shipping_city"
        case invoice = "invoice"
        case customer_billing_name = "customer_billing_name"
        case customer_billing_city = "customer_billing_city"
        case customer_billing_address_2 = "customer_billing_address_2"
        case customer_shipping_address_1 = "customer_shipping_address_1"
        case order_tax_charged = "order_tax_charged"
        case order_wallet_amount_charge = "order_wallet_amount_charge"
        case customer_phone = "customer_phone"
        case customer_shipping_country_code = "customer_shipping_country_code"
        case customer_shipping_state = "customer_shipping_state"
        case customer_id = "customer_id"
        case order_language = "order_language"
        case site_system_admin_email = "site_system_admin_email"
        case customer_billing_country_code = "customer_billing_country_code"
        case order_is_paid = "order_is_paid"
        case order_currency_code = "order_currency_code"
        case customer_email = "customer_email"
        case customer_shipping_name = "customer_shipping_name"
        case site_system_name = "site_system_name"
        case customer_shipping_country = "customer_shipping_country"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        customer_shipping_postcode = try values.decodeIfPresent(String.self, forKey: .customer_shipping_postcode)
        customer_shipping_address_2 = try values.decodeIfPresent(String.self, forKey: .customer_shipping_address_2)
        customer_billing_postcode = try values.decodeIfPresent(String.self, forKey: .customer_billing_postcode)
        order_site_commission = try values.decodeIfPresent(String.self, forKey: .order_site_commission)
        order_language_id = try values.decodeIfPresent(String.self, forKey: .order_language_id)
        customer_shipping_phone = try values.decodeIfPresent(String.self, forKey: .customer_shipping_phone)
        customer_billing_address_1 = try values.decodeIfPresent(String.self, forKey: .customer_billing_address_1)
        customer_name = try values.decodeIfPresent(String.self, forKey: .customer_name)
        customer_billing_country = try values.decodeIfPresent(String.self, forKey: .customer_billing_country)
        id = try values.decodeIfPresent(String.self, forKey: .id)
        paypal_bn = try values.decodeIfPresent(String.self, forKey: .paypal_bn)
        customer_billing_phone = try values.decodeIfPresent(String.self, forKey: .customer_billing_phone)
        customer_billing_state = try values.decodeIfPresent(String.self, forKey: .customer_billing_state)
        order_type = try values.decodeIfPresent(String.self, forKey: .order_type)
        customer_shipping_city = try values.decodeIfPresent(String.self, forKey: .customer_shipping_city)
        invoice = try values.decodeIfPresent(String.self, forKey: .invoice)
        customer_billing_name = try values.decodeIfPresent(String.self, forKey: .customer_billing_name)
        customer_billing_city = try values.decodeIfPresent(String.self, forKey: .customer_billing_city)
        customer_billing_address_2 = try values.decodeIfPresent(String.self, forKey: .customer_billing_address_2)
        customer_shipping_address_1 = try values.decodeIfPresent(String.self, forKey: .customer_shipping_address_1)
        order_tax_charged = try values.decodeIfPresent(String.self, forKey: .order_tax_charged)
        order_wallet_amount_charge = try values.decodeIfPresent(String.self, forKey: .order_wallet_amount_charge)
        customer_phone = try values.decodeIfPresent(String.self, forKey: .customer_phone)
        customer_shipping_country_code = try values.decodeIfPresent(String.self, forKey: .customer_shipping_country_code)
        customer_shipping_state = try values.decodeIfPresent(String.self, forKey: .customer_shipping_state)
        customer_id = try values.decodeIfPresent(String.self, forKey: .customer_id)
        order_language = try values.decodeIfPresent(String.self, forKey: .order_language)
        site_system_admin_email = try values.decodeIfPresent(String.self, forKey: .site_system_admin_email)
        customer_billing_country_code = try values.decodeIfPresent(String.self, forKey: .customer_billing_country_code)
        order_is_paid = try values.decodeIfPresent(String.self, forKey: .order_is_paid)
        order_currency_code = try values.decodeIfPresent(String.self, forKey: .order_currency_code)
        customer_email = try values.decodeIfPresent(String.self, forKey: .customer_email)
        customer_shipping_name = try values.decodeIfPresent(String.self, forKey: .customer_shipping_name)
        site_system_name = try values.decodeIfPresent(String.self, forKey: .site_system_name)
        customer_shipping_country = try values.decodeIfPresent(String.self, forKey: .customer_shipping_country)
    }

}



struct SavedCards : Codable {
    let url : String?
    let has_more : String?
    let data : [StripeCardModel]?
    let object : String?

    enum CodingKeys: String, CodingKey {

        case url = "url"
        case has_more = "has_more"
        case data = "data"
        case object = "object"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        url = try values.decodeIfPresent(String.self, forKey: .url)
        has_more = try values.decodeIfPresent(String.self, forKey: .has_more)
        data = try values.decodeIfPresent([StripeCardModel].self, forKey: .data)
        object = try values.decodeIfPresent(String.self, forKey: .object)
    }

}


struct Sources : Codable {
    let object : String?
    var data : [StripeCardModel]?
    let has_more : String?
    let total_count : String?
    let url : String?

    enum CodingKeys: String, CodingKey {

        case object = "object"
        case data = "data"
        case has_more = "has_more"
        case total_count = "total_count"
        case url = "url"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        object = try values.decodeIfPresent(String.self, forKey: .object)
        data = try values.decodeIfPresent([StripeCardModel].self, forKey: .data)
        has_more = try values.decodeIfPresent(String.self, forKey: .has_more)
        total_count = try values.decodeIfPresent(String.self, forKey: .total_count)
        url = try values.decodeIfPresent(String.self, forKey: .url)
    }

}

struct Subscriptions : Codable {
    let object : String?
    let data : [String]?
    let has_more : String?
    let total_count : String?
    let url : String?

    enum CodingKeys: String, CodingKey {

        case object = "object"
        case data = "data"
        case has_more = "has_more"
        case total_count = "total_count"
        case url = "url"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        object = try values.decodeIfPresent(String.self, forKey: .object)
        data = try values.decodeIfPresent([String].self, forKey: .data)
        has_more = try values.decodeIfPresent(String.self, forKey: .has_more)
        total_count = try values.decodeIfPresent(String.self, forKey: .total_count)
        url = try values.decodeIfPresent(String.self, forKey: .url)
    }

}

struct Tax_ids : Codable {
    let object : String?
    let data : [String]?
    let has_more : String?
    let total_count : String?
    let url : String?

    enum CodingKeys: String, CodingKey {

        case object = "object"
        case data = "data"
        case has_more = "has_more"
        case total_count = "total_count"
        case url = "url"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        object = try values.decodeIfPresent(String.self, forKey: .object)
        data = try values.decodeIfPresent([String].self, forKey: .data)
        has_more = try values.decodeIfPresent(String.self, forKey: .has_more)
        total_count = try values.decodeIfPresent(String.self, forKey: .total_count)
        url = try values.decodeIfPresent(String.self, forKey: .url)
    }

}

struct Invoice_settings : Codable {
    let custom_fields : String?
    let default_payment_method : String?
    let footer : String?

    enum CodingKeys: String, CodingKey {

        case custom_fields = "custom_fields"
        case default_payment_method = "default_payment_method"
        case footer = "footer"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        custom_fields = try values.decodeIfPresent(String.self, forKey: .custom_fields)
        default_payment_method = try values.decodeIfPresent(String.self, forKey: .default_payment_method)
        footer = try values.decodeIfPresent(String.self, forKey: .footer)
    }

}

struct CustomerInfo : Codable {
    let id : String?
    let object : String?
    //let address : Address?
    let balance : String?
    let created : String?
    let currency : String?
    var default_source : String?
    let delinquent : String?
    let description : String?
    let discount : String?
    let email : String?
    let invoice_prefix : String?
    let invoice_settings : Invoice_settings?
    let livemode : String?
    let metadata : [String]?
    let name : String?
    let next_invoice_sequence : String?
    let phone : String?
    let preferred_locales : [String]?
    let shipping : Shipping?
    var sources : Sources?
    let subscriptions : Subscriptions?
    let tax_exempt : String?
    let tax_ids : Tax_ids?

    enum CodingKeys: String, CodingKey {

        case id = "id"
        case object = "object"
       // case address = "address"
        case balance = "balance"
        case created = "created"
        case currency = "currency"
        case default_source = "default_source"
        case delinquent = "delinquent"
        case description = "description"
        case discount = "discount"
        case email = "email"
        case invoice_prefix = "invoice_prefix"
        case invoice_settings = "invoice_settings"
        case livemode = "livemode"
        case metadata = "metadata"
        case name = "name"
        case next_invoice_sequence = "next_invoice_sequence"
        case phone = "phone"
        case preferred_locales = "preferred_locales"
        case shipping = "shipping"
        case sources = "sources"
        case subscriptions = "subscriptions"
        case tax_exempt = "tax_exempt"
        case tax_ids = "tax_ids"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        id = try values.decodeIfPresent(String.self, forKey: .id)
        object = try values.decodeIfPresent(String.self, forKey: .object)
       // address = try values.decodeIfPresent(Address.self, forKey: .address)
        balance = try values.decodeIfPresent(String.self, forKey: .balance)
        created = try values.decodeIfPresent(String.self, forKey: .created)
        currency = try values.decodeIfPresent(String.self, forKey: .currency)
        default_source = try values.decodeIfPresent(String.self, forKey: .default_source)
        delinquent = try values.decodeIfPresent(String.self, forKey: .delinquent)
        description = try values.decodeIfPresent(String.self, forKey: .description)
        discount = try values.decodeIfPresent(String.self, forKey: .discount)
        email = try values.decodeIfPresent(String.self, forKey: .email)
        invoice_prefix = try values.decodeIfPresent(String.self, forKey: .invoice_prefix)
        invoice_settings = try values.decodeIfPresent(Invoice_settings.self, forKey: .invoice_settings)
        livemode = try values.decodeIfPresent(String.self, forKey: .livemode)
        metadata = try values.decodeIfPresent([String].self, forKey: .metadata)
        name = try values.decodeIfPresent(String.self, forKey: .name)
        next_invoice_sequence = try values.decodeIfPresent(String.self, forKey: .next_invoice_sequence)
        phone = try values.decodeIfPresent(String.self, forKey: .phone)
        preferred_locales = try values.decodeIfPresent([String].self, forKey: .preferred_locales)
        shipping = try values.decodeIfPresent(Shipping.self, forKey: .shipping)
        sources = try values.decodeIfPresent(Sources.self, forKey: .sources)
        subscriptions = try values.decodeIfPresent(Subscriptions.self, forKey: .subscriptions)
        tax_exempt = try values.decodeIfPresent(String.self, forKey: .tax_exempt)
        tax_ids = try values.decodeIfPresent(Tax_ids.self, forKey: .tax_ids)
    }

}


struct Address : Codable {
    let city : String?
    let country : String?
    let line1 : String?
    let line2 : String?
    let postal_code : String?
    let state : String?

    enum CodingKeys: String, CodingKey {

        case city = "city"
        case country = "country"
        case line1 = "line1"
        case line2 = "line2"
        case postal_code = "postal_code"
        case state = "state"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        city = try values.decodeIfPresent(String.self, forKey: .city)
        country = try values.decodeIfPresent(String.self, forKey: .country)
        line1 = try values.decodeIfPresent(String.self, forKey: .line1)
        line2 = try values.decodeIfPresent(String.self, forKey: .line2)
        postal_code = try values.decodeIfPresent(String.self, forKey: .postal_code)
        state = try values.decodeIfPresent(String.self, forKey: .state)
    }

}

struct Shipping : Codable {
    let address : Address?
    let name : String?
    let phone : String?

    enum CodingKeys: String, CodingKey {

        case address = "address"
        case name = "name"
        case phone = "phone"
    }

    init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        address = try values.decodeIfPresent(Address.self, forKey: .address)
        name = try values.decodeIfPresent(String.self, forKey: .name)
        phone = try values.decodeIfPresent(String.self, forKey: .phone)
    }

}


class StripeCardModel : Codable {
    let id : String?
    let object : String?
    let address_city : String?
    let address_country : String?
    let address_line1 : String?
    let address_line1_check : String?
    let address_line2 : String?
    let address_state : String?
    let address_zip : String?
    let address_zip_check : String?
    let brand : StripeCardType?
    let country : String?
    let customer : String?
    let cvc_check : String?
    let dynamic_last4 : String?
    let exp_month : String?
    let exp_year : String?
    let fingerprint : String?
    let funding : String?
    let last4 : String?
    let metadata : [String]?
    let name : String?
    let tokenization_method : String?
    var isCardDeafultSeleted: Bool = true

    enum CodingKeys: String, CodingKey {

        case id = "id"
        case object = "object"
        case address_city = "address_city"
        case address_country = "address_country"
        case address_line1 = "address_line1"
        case address_line1_check = "address_line1_check"
        case address_line2 = "address_line2"
        case address_state = "address_state"
        case address_zip = "address_zip"
        case address_zip_check = "address_zip_check"
        case brand = "brand"
        case country = "country"
        case customer = "customer"
        case cvc_check = "cvc_check"
        case dynamic_last4 = "dynamic_last4"
        case exp_month = "exp_month"
        case exp_year = "exp_year"
        case fingerprint = "fingerprint"
        case funding = "funding"
        case last4 = "last4"
        case metadata = "metadata"
        case name = "name"
        case tokenization_method = "tokenization_method"
    }

    required init(from decoder: Decoder) throws {
        let values = try decoder.container(keyedBy: CodingKeys.self)
        id = try values.decodeIfPresent(String.self, forKey: .id)
        object = try values.decodeIfPresent(String.self, forKey: .object)
        address_city = try values.decodeIfPresent(String.self, forKey: .address_city)
        address_country = try values.decodeIfPresent(String.self, forKey: .address_country)
        address_line1 = try values.decodeIfPresent(String.self, forKey: .address_line1)
        address_line1_check = try values.decodeIfPresent(String.self, forKey: .address_line1_check)
        address_line2 = try values.decodeIfPresent(String.self, forKey: .address_line2)
        address_state = try values.decodeIfPresent(String.self, forKey: .address_state)
        address_zip = try values.decodeIfPresent(String.self, forKey: .address_zip)
        address_zip_check = try values.decodeIfPresent(String.self, forKey: .address_zip_check)
        brand = try values.decodeIfPresent(StripeCardType.self, forKey: .brand)
        country = try values.decodeIfPresent(String.self, forKey: .country)
        customer = try values.decodeIfPresent(String.self, forKey: .customer)
        cvc_check = try values.decodeIfPresent(String.self, forKey: .cvc_check)
        dynamic_last4 = try values.decodeIfPresent(String.self, forKey: .dynamic_last4)
        exp_month = try values.decodeIfPresent(String.self, forKey: .exp_month)
        exp_year = try values.decodeIfPresent(String.self, forKey: .exp_year)
        fingerprint = try values.decodeIfPresent(String.self, forKey: .fingerprint)
        funding = try values.decodeIfPresent(String.self, forKey: .funding)
        last4 = try values.decodeIfPresent(String.self, forKey: .last4)
        metadata = try values.decodeIfPresent([String].self, forKey: .metadata)
        name = try values.decodeIfPresent(String.self, forKey: .name)
        tokenization_method = try values.decodeIfPresent(String.self, forKey: .tokenization_method)
    }

}
