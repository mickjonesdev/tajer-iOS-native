//
//  CustomerReviewsView.swift
//  YoKartBuyer
//
//  Created by iOS on 21/03/23.
//  Copyright © 2023 FatBit.com. All rights reserved.
//

import UIKit
struct SplitRatingData {
    var ratingNumber:Int?
    var ratingValue:Int?
    init(ratingNumber: Int, ratingValue: Int) {
        self.ratingNumber = ratingNumber
        self.ratingValue = ratingValue
    }
}
class CustomerReviewsView: UIView {
    
    @IBOutlet var containerView: UIView!
    @IBOutlet weak var lblCustomerReviews: UILabel!
    @IBOutlet weak var lblReviews: UILabel!
    @IBOutlet weak var imgRating: UIImageView!
    @IBOutlet weak var lblRatings: UILabel!
    @IBOutlet weak var tblView: UITableView!
    @IBOutlet weak var btnRateProduct: UIButton!
    
    var reviewDataDict:ReviewData?
    
    
    var objSplitRatingData:[SplitRatingData] = []
    var totalRating:Int = 0
    class var identifier: String {
        return String(describing: self)
    }
    
    class var nib: UINib {
        return UINib(nibName: identifier, bundle: nil)
    }
    override init(frame: CGRect) {
        super.init(frame: frame)
        self.commonInit()
    }
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        self.commonInit()
    }
    private func commonInit(){
        Bundle.main.loadNibNamed(CustomerReviewsView.identifier, owner: self, options: nil)
        self.addSubview(containerView)
        self.containerView.frame = self.bounds
        self.containerView.autoresizingMask = [.flexibleHeight,.flexibleWidth]
        self.registerCell()
        self.setUpView(reviewDataDict: reviewDataDict)
    }
    func setUpView(reviewDataDict:ReviewData?){
        self.imgRating.image = UIImage(named: "Star_blue")?.withRenderingMode(.alwaysTemplate)
        self.imgRating.tintColor = .orangeRatingColor
        self.btnRateProduct.setAttributedTitle("Rate Product".toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 12.0)!).addForgroundColor(.textBlackColor), for: .normal)
        self.lblCustomerReviews.attributedText = "Customer Reviews".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 16.0)!).addForgroundColor(.textBlackColor)
        if let rating = Double(reviewDataDict?.withoutImagesDict?.prod_rating ?? ""){
            let newRating = rating.rounded(toPlaces: 1)
            self.lblRatings.attributedText = "\(newRating)".toAttributedString().setFont(font: .appFont(.NunitoSansMedium, size: 42.0)!).addForgroundColor(.textBlackColor)
        }
        
        self.lblReviews.attributedText = "\(reviewDataDict?.withoutImagesDict?.totReviews ?? "") \("app_review".localized)" .toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 16.0)!).addForgroundColor(.textBlackColor)
        self.btnRateProduct.layer.cornerRadius = 5
        self.btnRateProduct.layer.borderWidth = 1
        self.btnRateProduct.layer.borderColor = UIColor.textBlackColor.cgColor
        self.addData()
        
    }
    func addData(){
        let data:[[String:Int]] = [["no":5,"value":Int(self.reviewDataDict?.withoutImagesDict?.rated_5 ?? "0")!],["no":4,"value":Int(self.reviewDataDict?.withoutImagesDict?.rated_4 ?? "0")!],["no":3,"value":Int(self.reviewDataDict?.withoutImagesDict?.rated_3 ?? "0")!],["no":2,"value":Int(self.reviewDataDict?.withoutImagesDict?.rated_2 ?? "0")!],["no":1,"value":Int(self.reviewDataDict?.withoutImagesDict?.rated_1 ?? "0")!]]
        self.totalRating = Int(reviewDataDict?.withoutImagesDict?.totalType ?? "0")! * Int(reviewDataDict?.withoutImagesDict?.totReviews ?? "0")!
        self.objSplitRatingData.removeAll()
        for item in data{
            //self.totalRating += item["value"] ?? 0
            let splitRating = SplitRatingData(ratingNumber: item["no"] ?? 0, ratingValue: item["value"] ?? 0)
            self.objSplitRatingData.append(splitRating)
        }
        self.tblView.reloadData()
    }
    private func registerCell(){
        self.tblView.register(SplitRatingTableViewCell.nib, forCellReuseIdentifier: SplitRatingTableViewCell.identifier)
        self.tblView.delegate = self
        self.tblView.dataSource = self
    }
    
}


extension CustomerReviewsView:UITableViewDelegate{
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return self.tblView.frame.height/5
    }
}
extension CustomerReviewsView:UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        self.objSplitRatingData.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: SplitRatingTableViewCell.identifier)as!SplitRatingTableViewCell
        cell.didSetRatings(data: self.objSplitRatingData[indexPath.row], totalRating: self.totalRating, totalReviewsWithType: totalRating)
        return cell
    }
    
    
}
