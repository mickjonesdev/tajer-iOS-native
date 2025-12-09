//
//  PreviewFilesTVC.swift
//  YoKartBuyer
//
//  Created by iOS on 25/04/23.
//  Copyright © 2023 FatBit.com. All rights reserved.
//

import UIKit

class PreviewFilesTVC: UITableViewCell {
    @IBOutlet weak var lblHeader: UILabel!
    @IBOutlet weak var tableView: UITableView!
    
    @IBOutlet weak var layoutTableHeight: NSLayoutConstraint!
    var previewFilesData:PreviewFilesData?
    var updateRowHeight:((_ rowHeight:CGFloat)->Void)?
    var coppyedSuccefully:(()->Void)?
    override func awakeFromNib() {
        super.awakeFromNib()
        self.registerCell()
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
    
    func registerCell(){
        tableView.register(PreviewLinksAndAttachmentTVC.nib, forCellReuseIdentifier: PreviewLinksAndAttachmentTVC.identifier)
        tableView.register(PreviewLinksAndAttachmentHV.nib, forHeaderFooterViewReuseIdentifier: PreviewLinksAndAttachmentHV.identifier)
        tableView.delegate = self
        tableView.dataSource = self
        tableView.removeAllSpace()
    }
    func setupDetails(previewFilesData:PreviewFilesData?){
        self.previewFilesData = previewFilesData
    
        
        let height_preview_links = ((self.previewFilesData?.preview_links?.count ?? 0) * 40)
        let height_preview_attachments = ((self.previewFilesData?.preview_attachments?.count ?? 0) * 60)
        self.layoutTableHeight?.constant = CGFloat(height_preview_links + height_preview_attachments)
        self.tableView.reloadData{
            UIView.setAnimationsEnabled(false)
            self.tableView.beginUpdates()
            self.tableView.endUpdates()
            UIView.setAnimationsEnabled(true)
            self.tableView.layoutSubviews()
            self.tableView.layoutIfNeeded()
            self.layoutTableHeight?.constant = self.tableView.contentSize.height
            self.updateRowHeight?(self.tableView.contentSize.height+10)
        }
    }
    
}
extension PreviewFilesTVC:UITableViewDelegate{
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        
        if section == 0{
            if (self.previewFilesData?.preview_links?.count ?? 0) == 0{
                return 0
            }
            return 30
        }else{
            if (self.previewFilesData?.preview_attachments?.count ?? 0) == 0{
                return 0
            }
            if (self.previewFilesData?.preview_links?.count ?? 0) == 0{
                return 30
            }
            return 50
        }
    }
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        let headerView = tableView.dequeueReusableHeaderFooterView(withIdentifier: PreviewLinksAndAttachmentHV.identifier)as!PreviewLinksAndAttachmentHV
        
        section == 0 ? (headerView.lblHeader.attributedText = "app_links".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.textBlackColor)) : (headerView.lblHeader.attributedText = "app_attachments".localized.toAttributedString().setFont(font: .appFont(.NunitoSansSemiBold, size: 14.0)!).addForgroundColor(.textBlackColor))
        
        return headerView
    }
    
}
extension PreviewFilesTVC:UITableViewDataSource{
    func numberOfSections(in tableView: UITableView) -> Int {
        return 2
    }
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return section == 0 ? self.previewFilesData?.preview_links?.count ?? 0 : self.previewFilesData?.preview_attachments?.count ?? 0
        
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: PreviewLinksAndAttachmentTVC.identifier)as!PreviewLinksAndAttachmentTVC
        var content = ""
        var isAttachment = false
        cell.viewBottom.isHidden = false
        if indexPath.section == 0{
            content = self.previewFilesData?.preview_links?[indexPath.row].pdl_preview_link ?? ""
            isAttachment = false
            cell.btnDownload.tag = 0
            if indexPath.row == (self.previewFilesData?.preview_links?.count ?? 0)-1{
                cell.viewBottom.isHidden = true
            }
        }else{
            content = self.previewFilesData?.preview_attachments?[indexPath.row].preview ?? ""
            isAttachment = true
            cell.btnDownload.tag = 1
            if indexPath.row == (self.previewFilesData?.preview_attachments?.count ?? 0)-1{
                cell.viewBottom.isHidden = true
            }
        }
        cell.downloadUrlComplition = { [unowned self] urlStr in
            if let url = URL(string: self.previewFilesData?.preview_attachments?[indexPath.row].downloadUrl ?? ""), UIApplication.shared.canOpenURL(url) {
                UIApplication.shared.open(url, options: [:])
//                DispatchQueue.main.asyncAfter(deadline: DispatchTime.now() + 2) {
//                    self.navigationController?.popViewController(animated: false)
//                }
            }
        }
        cell.copyFileNameComplition = { [unowned self] fileName in
            UIPasteboard.general.string = fileName
            self.coppyedSuccefully?()
        }
        cell.setupData(data: content, isAttachment: isAttachment)
        cell.selectionStyle = .none
        return cell
    }
}
