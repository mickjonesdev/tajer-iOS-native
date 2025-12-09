//
//  DownloadTableViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 10/14/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit


struct DownloadFileModel {
    var linkDownload: Bool
    var index: Int
}

class DownloadTableViewCell: UITableViewCell {
    
    //MARK:- IBOutlets
    @IBOutlet private weak var productImage: MSBImageView!
    @IBOutlet private weak var fileName: UILabel!
    @IBOutlet private weak var orderIdLbl: UILabel!
    @IBOutlet private weak var downloadbletimes: UILabel!
    @IBOutlet weak var downloadBtn: UIButton!
    
    @IBOutlet weak var downloadView: MSBView!
    @IBOutlet weak var downloadViewHeightAnchor: NSLayoutConstraint!
    @IBOutlet weak var linkBtnPress: UIButton!
    @IBOutlet weak var fileBtnPress: UIButton!
    
    //MARK:- Variables
    var seletedDigitalProduct: ((Int) -> ())? = nil
    var digitalProductCellVm: DownloadCellViewModel?
    var isSeletedFileDownload: ((DownloadFileModel) -> ())? = nil
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    
    class var identifier: String {
        return String(describing: self)
    }
    
    class var nib: UINib {
        return UINib(nibName: identifier, bundle: nil)
    }
    
    func setupView(model: DownloadCellViewModel?) {
        linkBtnPress.isUserInteractionEnabled = true
        fileBtnPress.isUserInteractionEnabled = true
        linkBtnPress.backgroundColor = .none
        fileBtnPress.backgroundColor = .none
        linkBtnPress.tintColor = .textBlackColor
        fileBtnPress.tintColor = .textBlackColor
        
        digitalProductCellVm = model
        if model?.productImage != nil {
           productImage.sd_setImage(with: model?.productImage, placeholderImage: nil, options: [], progress: nil, completed: nil)
        }
        fileName.attributedText = model?.downloads?.selprod_title?.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 17.0)!, range: nil)
        orderIdLbl.attributedText = model?.invoiceNumber?.toAttributedString().setFont(font: UIFont.appFont(DefaultFont.NunitoSansRegular, size: 13.0)!, range: nil)
        var downloadableCount = ""
        if model?.downloadableCount == "-1" {
            downloadableCount = "app_unlimited".localized
        }else {
            downloadableCount = model?.downloadableCount ?? ""
        }
        downloadbletimes.attributedText = ("app_download_times".localized + " " + (downloadableCount)).toAttributedString().setFont(font: UIFont.appFont(DefaultFont.NunitoSansRegular, size: 13.0)!)
        
        if (model?.isLinksAvailable == true) && !(model?.isFilesAvailable ?? false)  {
            fileBtnPress.isUserInteractionEnabled = false
            fileBtnPress.tintColor = .lightGray
        } else if  (model?.isFilesAvailable == true) && !(model?.isLinksAvailable ?? false) {
            linkBtnPress.isUserInteractionEnabled = false
            linkBtnPress.tintColor = .lightGray
        } else if !(model?.isFilesAvailable ?? false)  && !(model?.isLinksAvailable ?? false) {
            fileBtnPress.isUserInteractionEnabled = false
            fileBtnPress.tintColor = .lightGray
            linkBtnPress.isUserInteractionEnabled = false
            linkBtnPress.tintColor = .lightGray
        }
    }
    
    @IBAction func linkBtnPress(_ sender: UIButton) {
        let now = Date()
        let expdate = digitalProductCellVm?.downloads?.expiry_date?.dateFromString(format: DateFormatterType.yearMonthDay.rawValue)
        if expdate != nil {
            if now > expdate! {
                currentViewController?.showToast(withMessage: "app_download_file_date_expire".localized)
                return
            }
        }
        let model = DownloadFileModel(linkDownload: true, index: sender.tag)
        isSeletedFileDownload?(model)
    }
    
    @IBAction func fileBtnPress(_ sender: UIButton) {
        let now = Date()
        let expdate = digitalProductCellVm?.downloads?.expiry_date?.dateFromString(format: DateFormatterType.yearMonthDay.rawValue)
        if expdate != nil {
            if now > expdate! {
                currentViewController?.showToast(withMessage: "app_download_file_date_expire".localized)
                return
            }
        }
        let model = DownloadFileModel(linkDownload: false, index: sender.tag)
        isSeletedFileDownload?(model)
    }
    
    
    @IBAction func downloadBtnPress(_ sender: UIButton) {
        
        seletedDigitalProduct?(sender.tag)
    
    }
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
