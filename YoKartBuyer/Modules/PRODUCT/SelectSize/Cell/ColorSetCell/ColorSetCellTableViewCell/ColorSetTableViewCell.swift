//
//  ColorSetTableViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 3/20/23.
//  Copyright © 2023 FatBit.com. All rights reserved.
//

import UIKit

class ColorSetTableViewCell: UITableViewCell {

    @IBOutlet weak var lblHeading: UILabel!
    @IBOutlet weak var collectionView: UICollectionView!
    
    var values : [Values]?
    var titleHeader:String?
    var btnSelectColorComplitionHandler:((_ optionUrlValue:String?)->Void)?
    override func awakeFromNib() {
        super.awakeFromNib()
        self.collectionView.delegate = self
        self.collectionView.dataSource = self
        self.collectionView.clipsToBounds = false
        self.collectionView.register(ColorSetCollectionViewCell.nib, forCellWithReuseIdentifier: ColorSetCollectionViewCell.identifier)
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
}
extension ColorSetTableViewCell:UICollectionViewDelegate{
    
}
extension ColorSetTableViewCell:UICollectionViewDataSource{
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return self.values?.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: ColorSetCollectionViewCell.identifier, for: indexPath) as!ColorSetCollectionViewCell
        cell.clipsToBounds = false
        cell.contentView.clipsToBounds = false
        cell.setColorVarent(value: self.values?[indexPath.row])
        cell.btnSelectColorComplitionHandler = {[unowned self] optionUrlValue in
            DispatchQueue.main.async {
                self.btnSelectColorComplitionHandler?(optionUrlValue)
            }
        }
        return cell
    }
    
}
extension ColorSetTableViewCell:UICollectionViewDelegateFlowLayout{
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: self.collectionView.frame.height, height: self.collectionView.frame.height)
    }
}
