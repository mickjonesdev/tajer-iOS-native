//
//  SplitRatingTableViewCell.swift
//  YoKartBuyer
//
//  Created by iOS on 21/03/23.
//  Copyright © 2023 FatBit.com. All rights reserved.
//
import UIKit

class SplitRatingTableViewCell: UITableViewCell {

    @IBOutlet weak var imgStar: UIImageView!
    @IBOutlet weak var progressView: UIProgressView!
    @IBOutlet weak var lblStarValue: UILabel!
    @IBOutlet weak var lblStarNumber: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        self.selectionStyle = .none
        self.imgStar.image = UIImage(named: "Star_blue")?.withRenderingMode(.alwaysTemplate)
        self.imgStar.tintColor = .gray
        
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
       

        // Configure the view for the selected state
    }
    class var identifier: String {
        return String(describing: self)
    }
    
    class var nib: UINib {
        return UINib(nibName: identifier, bundle: nil)
    }
    func didSetRatings(data:SplitRatingData,totalRating:Int,totalReviewsWithType:Int){
        
        self.lblStarNumber.attributedText = "\(data.ratingNumber ?? 0)".localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 11.0)!).addForgroundColor(.textBlackColor)
        self.didSetRatingView(totalRating: totalRating, data: data,totalReviewsWithType:totalReviewsWithType)
    }
    func didSetRatingView(totalRating:Int,data:SplitRatingData,totalReviewsWithType:Int){
        self.layoutIfNeeded()
        self.layoutSubviews()
        DispatchQueue.main.async {
            self.progressView.progress = 0.0
            self.progressView.tintColor = .buttonbagroundColor
            self.progressView.trackTintColor = .lightGrayColor//.buttonbagroundColor.withAlphaComponent(0.3)
            let newPercentage = Float((Float(data.ratingValue ?? 0)/Float(totalReviewsWithType))*100)
            
            //let percentage = Float((Float((data.ratingValue ?? 0)) * 100.00)/Float(totalRating))
            self.lblStarValue.attributedText = "\(String(format: "%.2f", newPercentage))%".localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 12.0)!).addForgroundColor(.textBlackColor).setAlign(align: .right)
            let percentageForOne = Float((Float((data.ratingValue ?? 0)))/Float(totalReviewsWithType))
            self.progressView.progress = Float(percentageForOne)
            
            //let width = self.viewProgressbar.frame.width
            //let pointWidth:Float = Float(percentage/100)
            //let actualWidth = CGFloat(pointWidth) * width
            //self.layoutWidthBlueProgress.constant = actualWidth
        }
    }
}
