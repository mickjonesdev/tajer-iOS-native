//
//  SelectCouponViewController.swift
//  YoKartBuyer
//
//  Created by Mac on 9/1/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

protocol SelectCouponViewControllerDelegate: AnyObject {
    func applyCoupons(couponCode: String)
}


class SelectCouponViewController: UIViewController {

    //MARK:- IBoutlets
   
    @IBOutlet private weak var tableView: UITableView!
    @IBOutlet private weak var applyBtnPress: MSBButton!
    @IBOutlet private weak var viewHeightAnchor: NSLayoutConstraint!
    
    
    //MARK:- Variabels
    
    var delegate: SelectCouponViewControllerDelegate?
    
    private lazy var viewModel: CouponsViewModel = { [unowned self] in
        return CouponsViewModel(withDelegate: self)
    } ()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        _registerTableViewCell()
        _setupUI()
         _callAPI()
      
    }
    
    private func _setupUI() {
        applyBtnPress.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 17.0)
        applyBtnPress.backgroundColor = .buttonbagroundColor
        applyBtnPress.setTitleColor(.buttonTextColor, for: .normal)
        applyBtnPress.setTitle("app_apply".localized, for: .normal)    }
    
    
    private func _callAPI() {
        Utils.showLoading(forTargetVC: self)
        viewModel.fetchCouponsList()
    }
    
    override func viewWillLayoutSubviews() {
        super.viewWillLayoutSubviews()
        tableView.roundCorners(corners: [.topLeft, .topRight], radius: 32)
    }
    
    private func _registerTableViewCell() {
         tableView.register(UINib.init(nibName: "CouponListTableViewCell", bundle: nil), forCellReuseIdentifier: "CouponListTableViewCell")
    }
    
    
    //MARK:- Button Actions:-
    @IBAction func crossBtnPress(_ sender: Any) {
        dismiss(animated: true, completion: nil)
    }
    
    @IBAction func applyBtnPress(_ sender: Any) {
        let selectCode = viewModel.couponsCellVms.filter({$0.isCouponsSeletd == true })
        if selectCode.first?.couponCode == nil {
            currentViewController?.showToast(withMessage: "app_please_select_coupon_code".localized)
            return
        } else {
            dismiss(animated: true) {
                self.delegate?.applyCoupons(couponCode: selectCode.first?.couponCode ?? "")

            }
        }
    }
    
    func setupView() {
        DispatchQueue.main.asyncAfter(deadline: .now()) {
            self.tableView.roundCorners(corners: [.topLeft,.topRight], radius: 32)
        }
        
    }
    
}


//MARK:- TableView Delegate Method

extension SelectCouponViewController: UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
}

//MARK:- TableView DataSource Method

extension SelectCouponViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel.couponsCellVms.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "CouponListTableViewCell", for: indexPath) as! CouponListTableViewCell
        cell.setupView(cellVm:  viewModel.couponsCellVms[indexPath.row])
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
        let alreadySelected = viewModel.couponsCellVms.first(where: {$0.isCouponsSeletd == true})
        if alreadySelected != nil {
            alreadySelected?.isCouponsSeletd.toggle()
            self.tableView.reloadData()
        }
        viewModel.couponsCellVms[indexPath.row].isCouponsSeletd.toggle()
        self.tableView.reloadData()
    }
    
    
}


//MARK:- View Model Delegate Methods

extension SelectCouponViewController: CouponsViewModelDelegate {
    func fetchCoupons(_viewModel: CouponsViewModel, didFetchCouponsListSucessfully message: String) {
        Utils.hideLoading(forTargetVC: self)
         self.tableView.reloadData()
         tableView.layoutSubviews()
        if tableView.contentSize.height > 570 {
           viewHeightAnchor.constant = 660
            tableView.isScrollEnabled = true
        } else {
             tableView.isScrollEnabled = false
            viewHeightAnchor.constant = tableView.contentSize.height + 160
        }
    }
    
    func fetchCoupons(_viewModel: CouponsViewModel, didGetError error: YKApiError) {
         Utils.hideLoading(forTargetVC: self)
        self.dismiss(animated: true) {
             self.showToast(withMessage: error.localizedDescription)
        }
        
    }
    
    
}
