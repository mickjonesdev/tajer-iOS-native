//
//  TrackOrderTableViewCell.swift
//  YoKartBuyer
//
//  Created by Mac on 9/5/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class TrackOrderTableViewCell: UITableViewCell {
   
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var tableViewHeightAnchor: NSLayoutConstraint!
    
    var reverseCommentArray: [Comments] = []
    var trackOrderUrl: String = ""
    
    override func awakeFromNib() {
        super.awakeFromNib()
        tableView.layer.cornerRadius = 8
        _registerTableviewCell()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func setupUI(orderStatustrackList: [Comments]) {
        tableView.delegate = self
        tableView.dataSource = self
        reverseCommentArray = orderStatustrackList.reversed()
        tableView.reloadData()
        tableView.layoutSubviews()
        tableViewHeightAnchor?.constant = tableView.contentSize.height
    }
    
    private func _registerTableviewCell() {
        tableView.register(UINib.init(nibName: "TrackOrderStatusCell", bundle: nil), forCellReuseIdentifier: "TrackOrderStatusCell")
    }
    
    
    
}

//MARK:- TableView Delgate Methods

extension TrackOrderTableViewCell: UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
}

//MARK:- TableView DataSource Method

extension TrackOrderTableViewCell: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return reverseCommentArray.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "TrackOrderStatusCell", for: indexPath) as! TrackOrderStatusCell
        cell.selectionStyle = .none
        let tapGesture : UITapGestureRecognizer = UITapGestureRecognizer.init(target: self, action:
            #selector(lblClick(tapGesture:)))
        tapGesture.delegate = self
        tapGesture.numberOfTapsRequired = 1
        cell.trackingLabel.isUserInteractionEnabled = true
        cell.trackingLabel.tag = indexPath.row
        cell.trackingLabel.addGestureRecognizer(tapGesture)
        if indexPath.row == (reverseCommentArray.count - 1) {
            cell.lineView.isHidden = true
        } else {
              cell.lineView.isHidden = false
        }
        if indexPath.row == 0 {
            cell.imgTopAnchor.constant = 20
        } else {
            cell.imgTopAnchor.constant = 0
        }
        if trackOrderUrl == "" {
            cell.trackingLabel.textColor = .black
        }
        
        cell.setupUI(trackStatusCellVM: reverseCommentArray[indexPath.row], index: indexPath.row)
        return cell
    }
    
    
    //MARK:- Tap Gasture
    @objc func lblClick(tapGesture:UITapGestureRecognizer) {
        let index = tapGesture.view!.tag
        if  reverseCommentArray[index].oshistory_tracking_number != "" &&  reverseCommentArray[index].oshistory_tracking_number != nil {
            if reverseCommentArray[index].oshistory_courier != "" &&  reverseCommentArray[index].oshistory_courier != nil {
                Utils.topViewController()?.openOrderTrackingPage(commentModel: reverseCommentArray[index])
            } else {
                guard let codeString = reverseCommentArray[index].oshistory_tracking_number else { return }
                UIPasteboard.general.string = codeString
                currentViewController?.showToast(withMessage: "app_Copied".localized)
                guard let urlString = trackOrderUrl.emptyIsNIL else { return  } // Need to replaced url
                if let url = URL(string: urlString), UIApplication.shared.canOpenURL(url) {
                    UIApplication.shared.open(url, options: [:], completionHandler: nil)
                }
            }
        }
    }
}
