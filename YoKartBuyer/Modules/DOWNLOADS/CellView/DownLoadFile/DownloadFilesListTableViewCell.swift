//
//  DownloadFilesListTableViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 3/1/21.
//  Copyright © 2021 FatBit.com. All rights reserved.
//

import UIKit

class DownloadFilesListTableViewCell: UITableViewCell {
     
    @IBOutlet weak var productName: UILabel!
    @IBOutlet weak var fileName: UILabel!
    @IBOutlet weak var downloadBtn: UIButton!
    @IBOutlet weak var downloadedCount: UILabel!
    @IBOutlet weak var expireDateLbl: UILabel!
    
    //MARK:- Variables
    var isDownloadButtonPress: ((Int) -> ())? = nil
    override func awakeFromNib() {
        super.awakeFromNib()
        fileName.font = UIFont.appFont(DefaultFont.NunitoSansRegular, size: 12.0)
        productName.font = UIFont.appFont(DefaultFont.NunitoSansRegular, size: 12.0)
        downloadedCount.font = UIFont.appFont(DefaultFont.NunitoSansRegular, size: 12.0)
        expireDateLbl.font = UIFont.appFont(DefaultFont.NunitoSansRegular, size: 12.0)
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    @IBAction func downloadBtnPress(_ sender: UIButton) {
        isDownloadButtonPress?(sender.tag)
        
    }
    
}
