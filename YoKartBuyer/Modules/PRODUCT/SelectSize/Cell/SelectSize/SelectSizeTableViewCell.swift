//
//  SelectSizeTableViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 3/20/23.
//  Copyright © 2023 FatBit.com. All rights reserved.
//

import UIKit

class SelectSizeTableViewCell: UITableViewCell {

    @IBOutlet weak var collectionView: UICollectionView!
    @IBOutlet weak var lblHeading: UILabel!
    @IBOutlet weak var sizeChartBtn: UIButton!
    
    var values : [Values]?
    var titleHeader:String?
    var btnSelectSizeComplitionHandler:((_ optionUrlValue:String?)->Void)?
    var imageURL: String = ""
    
    override func awakeFromNib() {
        super.awakeFromNib()
        lblHeading.font = UIFont.appFont(.NunitoSansSemiBold, size: 17.0)
        collectionView.delegate = self
        collectionView.dataSource = self
        collectionView.register(SelectSizeCollectionViewCell.nib, forCellWithReuseIdentifier: SelectSizeCollectionViewCell.identifier)
        self.selectionStyle = .none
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
    func setupCell(values:[Values]?,titleHeader:String?){
        self.values = values
        self.titleHeader = titleHeader
        self.lblHeading.attributedText =  ("\(titleHeader ?? "")").localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 16.0)!).addForgroundColor(.textBlackColor)
    }
    
    @IBAction func sizeChartBtnAct(_ sender: UIButton) {
//        delegate
        let storyboard = AppStoryboard.OldProductDetailPage.instance
        let detailVC = storyboard.instantiateViewController(withIdentifier: String(describing: SeeProductImagesVC.self)) as! SeeProductImagesVC
        detailVC.isComingFromReview = false
        detailVC.isSizeChartImage = true
        let reviewImagesArray = [ProductImagesArr(imageURL: imageURL)]
        detailVC.productImgArr = reviewImagesArray
        detailVC.hidesBottomBarWhenPushed = true
        detailVC.modalTransitionStyle = .crossDissolve
        detailVC.modalPresentationStyle = .overFullScreen
        Utils.topViewController()?.present(detailVC, animated: true, completion: nil)
    }
}

extension SelectSizeTableViewCell:UICollectionViewDelegate{
    
}
extension SelectSizeTableViewCell:UICollectionViewDataSource,UICollectionViewDelegateFlowLayout{
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return self.values?.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: SelectSizeCollectionViewCell.identifier, for: indexPath)as!SelectSizeCollectionViewCell
        cell.setupcell(value: self.values?[indexPath.item])
        cell.btnSelectSizeComplitionHandler = {[unowned self] optionUrlValue in
            DispatchQueue.main.async {
                self.btnSelectSizeComplitionHandler?(optionUrlValue)
            }
        }
        return cell
    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let sizeText = self.values?[indexPath.item].optionvalue_name
        let width:CGFloat = CGFloat((8 * (sizeText?.count ?? 0))+35)
        return CGSize(width: width, height: collectionView.frame.height-10)
    }
    
}
