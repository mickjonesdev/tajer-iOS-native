//
//  HomePageViewModel.swift
//  YoKartBuyer
//
//  Created by Mac on 11/17/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation

protocol HomePageViewModelDelegate: AnyObject {
    func fetchHomePageDetails(_viewModel: HomePageViewModel, didFetchHomePageDetailsSucessfully message: String)
    func fetchHomePageDetails(_viewModel: HomePageViewModel, didGetError error: YKApiError)
}


class HomePageViewModel {
    
    //MARK:- Variables
    
    weak var delegate: HomePageViewModelDelegate?
    var homeDetails: HomePageDetailModel?
    
    var homepageCellVms: HomeCellViewModel?
    
  
    
    lazy var controller: HomeDetailManager = {
        return HomeDetailManager(withDelegate: self)
    }()
    
    
    func fetchHomePageDetails() {
        self.homepageCellVms = nil
        controller.page = 1
        controller.fetchHomePageDetails()
    }
    
    func fetchNextPageFavouriteProducts() {
        controller.fetchHomePageDetails()
    }
    
    //MARK:- INIT
    
    init(withDelegate delegate: HomePageViewModelDelegate?) {
        self.delegate = delegate
    }
    
    func creatHomePageCellVms() {
      
        
        
//        let newProducts = homeDetails?.collections[homepageCellVms?.collections.count...]
//        let newProductsCellVMs = newProducts?.map({ CollectionsCellViewModel(model: $0, currency: currency) })
//
//        self.productCollectionCellVMS.append(contentsOf: newProductsCellVMs)
//
        
        
        
        if  controller.collections.count == 0 {
            homeDetails = controller.homePageDetails
            let slides = homeDetails?.slides?.map({ SliderCellViewModel(model: $0)})
            let currency = homeDetails?.currencySymbol ?? "$"
            let collections = homeDetails?.collections?.map({ CollectionsCellViewModel(model: $0, currency: currency) })
            homepageCellVms = HomeCellViewModel(homeslides: slides, collections: collections)
            self.delegate?.fetchHomePageDetails(_viewModel: self, didFetchHomePageDetailsSucessfully: "")
                
        } else {
            homeDetails = nil
            homepageCellVms = nil
            homeDetails = controller.homePageDetails
            print(controller.homePageDetails?.collections?.count ?? 0)
            print(homeDetails?.collections?.count ?? 0)
            print(homepageCellVms?.collections?.count ?? 0)
            let slides = homeDetails?.slides?.map({ SliderCellViewModel(model: $0)})
            let currency = homeDetails?.currencySymbol ?? "$"
            let collections = controller.collections.map({ CollectionsCellViewModel(model: $0, currency: currency) })
            print(collections.count )
            homepageCellVms = HomeCellViewModel(homeslides: slides, collections: collections)
            
            self.delegate?.fetchHomePageDetails(_viewModel: self, didFetchHomePageDetailsSucessfully: "")
        }
     
//       collections?.append(homepageCellVms.)
        
        
    }
    
}

//MARK:- Delegate Methods

extension HomePageViewModel: HomeDetailManagerDelegate {
    func fetchHomePageDetails(_manager: HomeDetailManager, didFetchHomePageDetailsSucessfully message: String) {
        creatHomePageCellVms()
    }
    
    func fetchHomePageDetails(_manager: HomeDetailManager, didGetError error: YKApiError) {
        homepageCellVms?.homeslides?.removeAll()
        self.delegate?.fetchHomePageDetails(_viewModel: self, didGetError: error)
    }
    
    
}
