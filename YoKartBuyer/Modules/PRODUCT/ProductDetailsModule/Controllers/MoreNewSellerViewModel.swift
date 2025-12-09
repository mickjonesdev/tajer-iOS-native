//
//  MoreNewSellerViewModel.swift
//  YoKartBuyer
//
//  Created by Mac on 3/20/23.
//  Copyright © 2023 FatBit.com. All rights reserved.
//

import Foundation
protocol MoreNewSellerDelegate{
    func didSetView()
    func registerCell()
}
class MoreNewSellerViewModel{
    var delegate:MoreNewSellerDelegate?
    init(withDelegate delegate: MoreNewSellerDelegate?) {
        self.delegate = delegate
    }
    func initiateView(){
        delegate?.didSetView()
        delegate?.registerCell()
    }
}
