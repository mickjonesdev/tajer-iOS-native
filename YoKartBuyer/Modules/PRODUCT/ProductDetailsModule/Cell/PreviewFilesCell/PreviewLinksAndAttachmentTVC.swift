//
//  PreviewLinksAndAttachmentTVC.swift
//  YoKartBuyer
//
//  Created by iOS on 25/04/23.
//  Copyright © 2023 FatBit.com. All rights reserved.
//

import UIKit

class PreviewLinksAndAttachmentTVC: UITableViewCell {
    @IBOutlet weak var viewBottom: UIView!
    @IBOutlet weak var btnDownload: UIButton!
    @IBOutlet weak var imgView: UIImageView!
    @IBOutlet weak var lblContent: UILabel!
    
    var downloadUrlComplition:((_ urlStr:String?)->Void)?
    var copyFileNameComplition:((_ fileName:String?)->Void)?
    var content:String?
    override func awakeFromNib() {
        super.awakeFromNib()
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
    
    func setupData(data:String,isAttachment:Bool){
        self.content = data
        isAttachment == true ? (self.imgView.image = UIImage(named: "cloud-arrow-down")):(self.imgView.image = UIImage(named: "attachment-preview"))
        self.lblContent.attributedText = data.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 13.0)!).addForgroundColor(.textBlackColor)
    }
    @IBAction func actionDownloadOrCopy(_ sender: Any) {
        if let button = sender as?UIButton{
            let tag = button.tag
            if tag == 0{
                self.copyFileNameComplition?(self.content)
            }else{
                self.downloadUrlComplition?(self.content)
            }
        }
    }
    

}
