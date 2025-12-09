//
//  DownloadFooterView.swift
//  YoKartBuyer
//
//  Created by Mac on 3/1/21.
//  Copyright © 2021 FatBit.com. All rights reserved.
//

import UIKit

class DownloadFooterView: UITableViewCell {

    @IBOutlet weak var downloadBtn: MSBButton!
  
    
    override func awakeFromNib() {
        super.awakeFromNib()
         setupView()
    }
    
    
    func setupView() {
       
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    @IBAction func downloadBtnPress(_ sender: Any) {
        
    }
}
