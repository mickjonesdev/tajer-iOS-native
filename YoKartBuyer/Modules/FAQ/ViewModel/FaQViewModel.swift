//
//  FaQViewModel.swift
//  YoKartBuyer
//
//  Created by Mac on 11/4/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation

protocol FaQViewModelDelegate: AnyObject {
    func fetchFaQList(_viewModel: FaQViewModel, didFetchFaQCategoryListSucessfully message: String)
    func fetchFaQList(_viewModel: FaQViewModel, didFetchCategoryDetailsListSucessfully message: String)
    func fetchFaQList(_viewModel: FaQViewModel, didGetError error: YKApiError)
    
}


class FaQViewModel {
    
    //MARK:- Variable
    
    weak var delegate: FaQViewModelDelegate?
    
    var faQCategoryList: FaqCategoryDataModel?
    var faQCategoryDetailsList: FaqCategoryDetailsModel?
    var categoryListCellVm: [FaQCategoryListCellViewModel] = []
    var faqCategoryDetailsCellVm: [FaqCategoryDetailsCellViewModel] = []
    
    lazy var controller: FaQManager = {
        return FaQManager(withDelegate: self)
    }()
    
    
    //MARK:- INIT
    init(withDelegate delegate: FaQViewModelDelegate ) {
        self.delegate = delegate 
    }
    
    //Create CellView Models
    
    func createCategoeyCellViewModel() {
        self.faQCategoryList = controller.faQCategoryList
        categoryListCellVm = faQCategoryList?.listCategories?.map({FaQCategoryListCellViewModel(model: $0)}) ?? []
        self.delegate?.fetchFaQList(_viewModel: self, didFetchFaQCategoryListSucessfully: "")
    }
    
    func createCategoeyDetailsCellViewModel() {
        self.faQCategoryDetailsList = controller.faQCategoryDetailsList
        faqCategoryDetailsCellVm = faQCategoryDetailsList?.list?.map({FaqCategoryDetailsCellViewModel(model: $0)}) ?? []
        self.delegate?.fetchFaQList(_viewModel: self, didFetchCategoryDetailsListSucessfully: "")
    }
    
    //Call Manager Class
    
    func fetchFaQCategoryList() {
        Utils.showLoading()
        controller.fetchFaqCategoryList()
    }
    
    func fetchCategoryDetail(categoryId: String) {
        Utils.showLoading()
        controller.fetchfaQCategoryDetails(faqCatId: categoryId)
    }
    
    
}


//MARK:- Manager Delegate Methods

extension FaQViewModel: FaQManagerDelegate {
    func fetchFaQList(_manager: FaQManager, didFetchFaQCategoryListSucessfully message: String) {
        createCategoeyCellViewModel()
    }
    
    func fetchFaQList(_manager: FaQManager, didFetchCategoryDetailsListSucessfully message: String) {
        createCategoeyDetailsCellViewModel()
    }
    
    func fetchFaQList(_manager: FaQManager, didGetError error: YKApiError) {
        self.delegate?.fetchFaQList(_viewModel: self, didGetError: error)
    }
    
    
}
