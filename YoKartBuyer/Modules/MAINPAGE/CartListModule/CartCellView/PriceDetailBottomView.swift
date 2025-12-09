//
//  PriceDetailBottomView.swift
//  YoKartBuyer
//
//  Created by iOS on 29/03/23.
//  Copyright © 2023 FatBit.com. All rights reserved.
//

import UIKit
protocol PriceDetailBottomViewDelegate:AnyObject {
    func didScrollToViewDetail()
    func didTapOnProceedButton()
}
class PriceDetailBottomView: UIView {
    @IBOutlet weak var viewBottom: UIView!
    @IBOutlet var containerView: UIView!
    @IBOutlet weak var lblPrice: UILabel!
    @IBOutlet weak var lblViewDetail: UILabel!
    @IBOutlet weak var payAmountBottomView: CustomButton!
    weak var delegate:PriceDetailBottomViewDelegate?
    @IBOutlet weak var priceLeading: NSLayoutConstraint!
    @IBOutlet weak var priceBackView: UIView!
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
        Bundle.main.loadNibNamed(PriceDetailBottomView.identifier, owner: self, options: nil)
        self.addSubview(containerView)
        self.containerView.frame = self.bounds
        self.containerView.autoresizingMask = [.flexibleHeight,.flexibleWidth]
        self.priceBackView.layer.borderWidth = 1
        self.priceBackView.layer.borderColor = UIColor.black.cgColor
        self.priceBackView.layer.cornerRadius = 5
    }
    func setupViewDetail(amount:String,buttonTitle:String){
        self.viewBottom.ticketView()
//        self.lblViewDetail.attributedText = "app_view_detail".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansMedium, size: 11.0)!).addForgroundColor(.appThemeNavigationColor)
        self.lblPrice.attributedText = amount.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.textBlackColor)
        self.lblViewDetail.isUserInteractionEnabled = true
        self.lblViewDetail.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(self.didTapOnViewDetail(tapGesture:))))
        self.payAmountBottomView.btnPayAmount.setAttributedTitle(buttonTitle.localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.buttonTextColor), for: .normal)
        self.payAmountBottomView.btnPayAmount.tintColor = .white
        self.payAmountBottomView.btnPayAmount.configuration?.imagePadding = 20
        let buttonImage = UIImage.init(named: "cart_Bag")
        let resizedImage = UIGraphicsImageRenderer(size: CGSize(width: 24, height: 24)).image { _ in
            buttonImage?.draw(in: CGRect(origin: .zero, size: CGSize(width: 18, height: 20)))
        }
        self.payAmountBottomView.btnPayAmount.setImage(resizedImage, for: .normal)
    }
    
    @objc func didTapOnViewDetail(tapGesture:UITapGestureRecognizer){
        self.delegate?.didScrollToViewDetail()
    }
    @objc func didTapOnProceedButton(_ sender:UIButton){
        self.delegate?.didTapOnProceedButton()
    }
}
