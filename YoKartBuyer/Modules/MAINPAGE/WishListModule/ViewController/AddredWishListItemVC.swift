//
//  AddredWishListItemVC.swift
//  YoKartBuyer
//
//  Created by Mac on 11/23/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

protocol AddItemtoWishListDelegate: AnyObject {
    func addItemtoWishList(additemSucessfully item: MainWishListCellViewModel, selproductId: String?)
    func addItemtoWishList(addProductInNewWishList selproductId: String)
}

class AddredWishListItemVC: UIViewController {
    
    
    @IBOutlet private weak var tableView: UITableView!
    @IBOutlet private weak var tableViewHeight: NSLayoutConstraint!
    @IBOutlet private weak var addNewWishBtn: UIButton!
    @IBOutlet weak var mainView: UIView!
    @IBOutlet private weak var lblWishlist: UILabel!
    @IBOutlet private weak var lblAddItemToList: UILabel!
    //MARK:- Variables
    
    private lazy var viewModel: MainWishListViewModel = { [unowned self] in
           return MainWishListViewModel(withDelegate: self)
       }()
    
    var selproductId = ""
    var isComingFromAddWishList: Bool = false
    var delegate : AddItemtoWishListDelegate?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        addGestureOnView()
        lblAddItemToList.attributedText = "app_add_wishlist_msg".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 15.0)!)
        tableView.layer.cornerRadius = 16
        lblWishlist.attributedText = "app_wishlist".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansBold, size: 18.0)!,range: nil)
        addNewWishBtn.setAttributedTitle("app_wishlist_create_new".localized.toAttributedString().addUnderline().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 15.0)!), for: .normal)
        addNewWishBtn.tintColor = .userAunteticationPageColor
        tableView.layer.masksToBounds = true
        _registerTableviewCells()
        _apiCalls()
    }
    
    func addGestureOnView() {
        let tapGesture : UITapGestureRecognizer = UITapGestureRecognizer.init(target: self, action:
            #selector(backView(tapGesture:)))
        tapGesture.numberOfTapsRequired = 1
        mainView.isUserInteractionEnabled = true
        mainView.addGestureRecognizer(tapGesture)
    }
    
    
    private func _apiCalls() {
        Utils.showLoading(forTargetVC: self)
        viewModel.fetchMainWishList()
        
    }
    
    @objc func backView(tapGesture:UITapGestureRecognizer){
        self.dismiss(animated: true, completion: nil)
    }
    
    
    private func _registerTableviewCells() {
        tableView.register(UINib(nibName: "MainWishListTableViewCell", bundle: nil), forCellReuseIdentifier: "MainWishListTableViewCell")
    }
   
    @IBAction func crossBtnPress(_ sender: Any) {
       self.dismiss(animated: true, completion: nil)
    }
   
    @IBAction func addNewWishListBtnPress(_ sender: Any) {
        self.dismiss(animated: true) {
            self.delegate?.addItemtoWishList(addProductInNewWishList: self.selproductId)
        }
    }
}

//MARK:- TableView Delegate method

extension AddredWishListItemVC: UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 85
    }
    
}

extension AddredWishListItemVC: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel.mainWishListVm.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "MainWishListTableViewCell", for: indexPath) as! MainWishListTableViewCell
       
        cell.deleteBtn.tag = indexPath.row
        cell.radioBtnPress.tag = indexPath.row
        cell.deleteWishList = { index in
            guard let wishListId = self.viewModel.mainWishListVm[index].wishListId else { return }
            let indexpath = IndexPath(row: index, section: 0)
            self.viewModel.deleteWishList(wishListId: wishListId, indexPath: indexpath)
        }
        
        cell.addItemtoWishList = { index in
             let wishList = self.viewModel.mainWishListVm[index]
            self.dismiss(animated: true) {
                self.delegate?.addItemtoWishList(additemSucessfully: wishList, selproductId: self.selproductId)
            }
        }
        cell.setupView(cellVm: viewModel.mainWishListVm[indexPath.row], isAddItemtoWishList: true)
        cell.selectionStyle = .none
        cell.contentView.backgroundColor = .lightGrayColor
        cell.layoutBottomView.constant = 0
        if indexPath.row == viewModel.mainWishListVm.count-1{
            cell.layoutBottomView.constant = 10
        }
        cell.radioBtnPress.isHidden = true
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let wishList = self.viewModel.mainWishListVm[indexPath.item]
        self.dismiss(animated: true) {
            self.delegate?.addItemtoWishList(additemSucessfully: wishList, selproductId: self.selproductId)
        }
    }
    
    
    
}

//MARK:- WishListDeleGate Methods

extension AddredWishListItemVC: MainWishListViewModelDelegate {
    func addNewWishList(_viewModel: MainWishListViewModel, createNewListSucessfully message: String, wishListId: String) {
         viewModel.fetchMainWishList()
    }
    
    
    func removeList(_viewModel: MainWishListViewModel, removeListSucessfully message: String, indexPath: IndexPath) {
        self.showToast(withMessage: message)
        self.viewModel.mainWishListVm.remove(at: indexPath.row)
        tableView.reloadData()
    }
    
    func fetchMainWishList(_viewModel: MainWishListViewModel, didFetchMainWishListSucessfully message: String) {
        Utils.hideLoading(forTargetVC: self)
        self.tableView.reloadData()
        if tableView.contentSize.height > 550 {
            self.tableView.isScrollEnabled = false
        } else {
            tableViewHeight.constant = tableView.contentSize.height + 170
            self.tableView.isScrollEnabled = true
        }
        
        
    }
    
    func fetchMainWishList(_viewModel: MainWishListViewModel, didgetError error: YKApiError) {
        Utils.hideLoading()
        self.showToast(withMessage: error.localizedDescription)
    }
    
}


extension AddredWishListItemVC: AddNewWishListViewControllerDelegate {
    func addWishList(_class: AddNewWishListViewController, wishListName: String) {
        viewModel.createWishList(title: wishListName, selproductId: "")
    }
}
