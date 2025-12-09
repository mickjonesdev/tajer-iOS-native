//
//  DownloadLinkVC.swift
//  YoKartBuyer
//
//  Created by Mac on 7/30/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

class DownloadLinkVC: BaseVC {
    @IBOutlet weak var downloadLinktblView: UITableView!
    
    lazy private var viewModel = { return UserVM() }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        downloadlinksApi()
        // Do any additional setup after loading the view.
    }
    
}


//MARK:- Tableview Methods

extension DownloadLinkVC : UITableViewDataSource,UITableViewDelegate{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel.downloadlinkList?.digitalDownloadLinks?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "linkcell", for: indexPath) as! linkcell
        let linkData = viewModel.downloadlinkList?.digitalDownloadLinks?[indexPath.row]
        cell.invoiceTxt.text = "#" + (linkData?.op_invoice_number ?? "")
        cell.downloadCountTxt.text = linkData?.downloadable_count
        cell.expireDateValuetxt.text = linkData?.expiry_date
        cell.downloadValueTxt.text = linkData?.opddl_downloaded_times
        cell.linkBtn.tag = indexPath.row + 50000
        cell.linkBtn.addTarget(self, action: #selector(self.linkButtonAction(_:)), for: .touchUpInside)
        
        cell.linkLblTxt.isUserInteractionEnabled = true
        // Set how links should appear: blue and underlined
        cell.linkLblTxt.attributedText = NSAttributedString(string: "app_links".localized, attributes:
            [.underlineStyle: NSUnderlineStyle.single.rawValue])
        cell.linkLblTxt.textColor = UIColor.appThemeNavigationColor
        cell.selectionStyle = .none
        if let url = URL(string: linkData?.product_image_url ?? "") {
            cell.productImage.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
        }
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 165
    }
    
    //MARK- Tableview Button Action
    @objc func linkButtonAction(_ sender : UIButton){
        let index = sender.tag - 50000
        guard let odLink = viewModel.downloadlinkList?.digitalDownloadLinks?[index].opddl_link_id else {
            return
        }
        guard let opId = viewModel.downloadlinkList?.digitalDownloadLinks?[index].op_id else {
            return
        }
        getDownloadUrl(opddl_link_id: odLink, op_id: opId)
        
    }
    
    
}

//MARK:- Api Methods

extension DownloadLinkVC {
    func downloadlinksApi(){
        Utils.showLoading(forTargetVC: self)
        viewModel.downloadLink(page: 0){ (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil{
                if success{
                    self.downloadLinktblView.reloadData()
                    if self.viewModel.downloadfileList?.digitalDownloads?.count == 0 {
                        Utils.addEmptyIndicationView(inView: self.view, emptyMsgText: "app_you_have_no_recent_downloads_yet".localized)
                    } else {
                        Utils.removeEmptyIndicationView(inView: self.view)
                    }
                } else {
                    Utils.addEmptyIndicationView(inView: self.view, emptyMsgText: "app_you_have_no_recent_downloads_yet".localized)
                }
            }else{
                if error?.code == -1009{
                }
            } }
    }
    
    func getDownloadUrl(opddl_link_id : String,op_id : String){
        Utils.showLoading(forTargetVC: self)
        viewModel.getDownloadLink(linkId: opddl_link_id, orderId: op_id){ (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil{
                if success{
                    let linkurl = self.viewModel.aggrementUrl?.link
                    if let url = URL(string: linkurl ?? ""), UIApplication.shared.canOpenURL(url) {
                        UIApplication.shared.open(url, options: [:])
                        DispatchQueue.main.asyncAfter(deadline: DispatchTime.now() + 1) {
                            self.navigationController?.popViewController(animated: false)
                        }
                    }
                } else {
                    self.showAlert(message: message)                }
            }else{
                if error?.code == -1009{
                }
            } }
       }    
}

