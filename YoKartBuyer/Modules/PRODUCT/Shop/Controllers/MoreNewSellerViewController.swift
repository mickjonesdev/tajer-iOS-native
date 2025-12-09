//
//  MoreNewSellerViewController.swift
//  YoKartBuyer
//
//  Created by Mac on 3/20/23.
//  Copyright © 2023 FatBit.com. All rights reserved.
//

import UIKit

class MoreNewSellerViewController: UIViewController {
    
    @IBOutlet weak var viewMoreSellers: UIView!
    @IBOutlet weak var layoutHeightTblView: NSLayoutConstraint!
    @IBOutlet weak var viewBckground: UIView!
    @IBOutlet weak var tblView: UITableView!
    @IBOutlet weak var lblMoreSeller: UILabel!
    @IBOutlet weak var btnCancel: UIButton!
    
    private lazy var objMoreNewSellerViewModel = MoreNewSellerViewModel(withDelegate: self)
    
    var moreSellerList : [MoreSellersData]?
    var currency:String?
    var cellHeight:CGFloat = 0.0
    var disSelectShopComplition:((_ productID:String?)->Void)?
    override func viewDidLoad() {
        super.viewDidLoad()
        self.objMoreNewSellerViewModel.initiateView()

        // Do any additional setup after loading the view.
    }
    
    @IBAction func actionCancel(_ sender: Any) {
        self.dismiss(animated: true)
    }
    
    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
extension MoreNewSellerViewController:MoreNewSellerDelegate{
    func didSetView() {
        self.lblMoreSeller.attributedText = "\("app_more_sellers".localized)".toAttributedString().addForgroundColor(.textBlackColor).setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 16.0)!)
        self.tblView.dataSource = self
        self.tblView.delegate = self
        let image = UIImage(named: "camera_cancel.png")?.withRenderingMode(.alwaysTemplate)
        self.btnCancel.setImage(image, for: .normal)
        self.btnCancel.tintColor = .textBlackColor
        self.viewBckground.layer.cornerRadius = 20
    }
    func registerCell() {
        self.tblView.register(MoreNewSallersTableViewCell.nib, forCellReuseIdentifier: MoreNewSallersTableViewCell.identifier)
        self.updateTableViewHeight()
    }
    func updateTableViewHeight(){
        self.view.layoutIfNeeded()
        self.view.layoutSubviews()
        DispatchQueue.main.async {
            for item in self.moreSellerList ?? []{
                if let shoprating =  item.shop_rating?.toInt{
                    if shoprating > 0{
                        self.cellHeight = self.cellHeight + 100
                    }else{
                        self.cellHeight = self.cellHeight + 75
                    }
                }
            }
            if self.cellHeight > (self.view.frame.height-250){
                self.layoutHeightTblView.constant = self.view.frame.height-250
            }else{
                self.layoutHeightTblView.constant = self.cellHeight
            }
//            let cellHeight:CGFloat = (self.view.frame.height-250)/6
//            self.cellHeight = cellHeight
//            if self.moreSellerList?.count ?? 0 > 6{
//                self.layoutHeightTblView.constant = CGFloat(6 * Int(cellHeight))
//            }else{
//                self.layoutHeightTblView.constant = CGFloat((self.moreSellerList?.count ?? 0) * Int(cellHeight))
//            }
            self.tblView.reloadData()
        }
    }
}
extension MoreNewSellerViewController:UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        self.moreSellerList?.count ?? 0
    }
    
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: MoreNewSallersTableViewCell.identifier)as!MoreNewSallersTableViewCell
        cell.setupCell(moreSellersData: self.moreSellerList?[indexPath.row], currency: self.currency)
        cell.viewBottom.isHidden = false
        if indexPath.row == (self.moreSellerList?.count ?? 0) - 1{
            cell.viewBottom.isHidden = true
        }
        cell.dismissComplition = { [unowned self] in
            self.dismiss(animated: true){
                DispatchQueue.main.async {
                    Utils.topViewController()?.handleShopDetailsPage(shopId: self.moreSellerList?[indexPath.row].shop_id ?? "", shopName: self.moreSellerList?[indexPath.row].shop_name ?? "")
                }
            }
        }
        return cell
    }
    
    
}
extension MoreNewSellerViewController:UITableViewDelegate{
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        tableView.estimatedRowHeight = 100
        return UITableView.automaticDimension//cellHeight
    }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        self.dismiss(animated: true){
            self.disSelectShopComplition?(self.moreSellerList?[indexPath.row].selprod_id)
        }
        
    }
}
