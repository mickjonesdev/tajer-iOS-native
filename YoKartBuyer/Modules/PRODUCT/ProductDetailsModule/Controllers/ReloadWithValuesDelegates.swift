//
//  ReloadWithValuesDelegates.swift
//  YoKartBuyer
//
//  Created by iOS on 21/03/23.
//  Copyright © 2023 FatBit.com. All rights reserved.
//

import Foundation
protocol ReloadWithValuesDelegates {
    func willReloadProductOption(optionUrlValue:String?,complition:(()->Void)?)
    func willReloadProductShop(productId:String?,complition:(()->Void)?)
}
