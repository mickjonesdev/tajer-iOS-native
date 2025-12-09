//
//  optionTypetblviewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 8/12/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

protocol PassSelectedOption {
    func passSelectedOption(selectedId: Values?)
}

class optionTypetblviewCell: UITableViewCell {
    @IBOutlet weak var optionCollectionview: UICollectionView!
    var colorOptionArray = [Values]()
    var isColorType = ""
    var delegate: PassSelectedOption?
    var selectedOption: Values?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        optionCollectionview.dataSource = self
        optionCollectionview.delegate = self
        let collectionViewLayout = UICollectionViewFlowLayout()
        collectionViewLayout.scrollDirection = .horizontal
        optionCollectionview.collectionViewLayout = collectionViewLayout
    }
    
    func setcollectionView(collectionData: [Values], isColor: String) {
        colorOptionArray = collectionData
        isColorType = isColor
    }
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}

//MARK:- Collection View Methods

extension optionTypetblviewCell : UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return colorOptionArray.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "OptionsCollectionviewCell", for: indexPath) as! OptionsCollectionviewCell
        cell.availableLbl.isHidden = colorOptionArray[indexPath.row].isAvailable == "1"
        cell.availableLbl.attributedText = "app_not_available".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 9)!)
        if isColorType == "1" {
            cell.nameLblView.isHidden = true
            cell.colorView.isHidden = false
            cell.colorView.layer.cornerRadius = 27.5
            cell.colorView.clipsToBounds = true
            cell.nameMainView.isHidden = true
            cell.colorView.borderColor = UIColor.systemGray6
            cell.colorView.borderWidth = 1
            cell.colorView.backgroundColor = hexStringToUIColor(hex: colorOptionArray[indexPath.row].optionvalue_color_code ?? "")
        } else {
            cell.nameTxt.attributedText = colorOptionArray[indexPath.row].optionvalue_name?.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansMedium, size: 15)!)
            cell.nameLblView.setHalfCorner()
            cell.nameLblView.isHidden = false
             cell.colorView.isHidden = true
            cell.nameMainView.isHidden = false
            contentView.layer.borderColor = UIColor.lightGray.cgColor
        }
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        selectedOption = colorOptionArray[indexPath.row]
        for (index,_) in colorOptionArray.enumerated() {
            colorOptionArray[index].isSelected = "0"
            if let cell = collectionView.cellForItem(at: IndexPath(row: index, section: 0)) as? OptionsCollectionviewCell {
                if isColorType == "1" {
                    cell.colorView.borderColor = .clear
                    cell.colorView.borderWidth = 0
                }
                else {
                    cell.nameTxt.backgroundColor = .systemGray6
                    cell.nameTxt.textColor = .black
                }
            }
        }
        if let cell = collectionView.cellForItem(at: IndexPath(row: indexPath.row, section: 0)) as? OptionsCollectionviewCell {
            if isColorType == "1" {
                cell.colorView.borderColor = UIColor.redThemeColor
                cell.colorView.borderWidth = 2
            }
            else {
                cell.nameTxt.backgroundColor = UIColor.redThemeColor
                cell.nameTxt.textColor = .white
            }
        }
        selectedOption?.isSelected = "1"
        self.delegate?.passSelectedOption(selectedId: selectedOption)
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        if isColorType == "1" {
            return CGSize(width: 65, height: 65)
        } else {
            let name = colorOptionArray[indexPath.row].optionvalue_name ?? ""
            let font = UIFont.systemFont(ofSize: 16)
            let textAttributes = [NSAttributedString.Key.font: font]
            let textSize = (name as NSString).size(withAttributes: textAttributes)
            let width = textSize.width + 20 // Add horizontal padding
            let newWidth = width < 65 ? 65 : width
            return CGSize(width: newWidth, height: 85)
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        return 10
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumInteritemSpacingForSectionAt section: Int) -> CGFloat {
        return 10
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
        return UIEdgeInsets(top: 0, left: 20, bottom: 0, right: 20)
    }
}
