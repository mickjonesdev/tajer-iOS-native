//
//  DownloadFileVC.swift
//  YoKartBuyer
//
//  Created by Mac on 7/30/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

class DownloadFileVC: BaseVC {
   
    @IBOutlet weak var downloadFileTblView: UITableView!
    
    lazy private var viewModel = { return UserVM() }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        downloadFileApi()
       
        // Do any additional setup after loading the view.
    }
    
    override func viewDidAppear(_ animated: Bool) {
         downloadFileApi()
    }


}

//MARK:- Tableview Methods

extension DownloadFileVC : UITableViewDataSource,UITableViewDelegate{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel.downloadfileList?.digitalDownloads?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "downloadcell", for: indexPath) as! downloadcell
        cell.selectionStyle = .none
        let fileData = viewModel.downloadfileList?.digitalDownloads?[indexPath.row]
        cell.filenameTxt.text = fileData?.afile_name
        cell.invoiceTxt.text = "#" + (fileData?.op_invoice_number ?? "")
        cell.downloadCountTxt.text = fileData?.downloadable_count
        cell.expireDateValuetxt.text = fileData?.expiry_date
        cell.downloadValueTxt.text = fileData?.afile_downloaded_times
        if let url = URL(string: fileData?.product_image_url ?? "") {
            cell.productTypeImg.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
        }
        cell.downloadBtn.tag = indexPath.row + 50000
        cell.downloadBtn.addTarget(self, action: #selector(self.downloadButtonAction(_:)), for: .touchUpInside)
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 210
    }
    
    //MARK- Tableview Button Action
    @objc func downloadButtonAction(_ sender : UIButton){
        let index = sender.tag - 50000
        let urlString = viewModel.downloadfileList?.digitalDownloads?[index].downloadUrl
         guard let urlDownload = urlString  else  {
            return
        }
        
        let download = viewModel.downloadfileList?.digitalDownloads?[index]
        let now = Date()
        guard let expdate = viewModel.downloadfileList?.digitalDownloads?[index].expiry_date?.dateFromString(format: DateFormatterType.yearMonthDay.rawValue) else { return }
        print(expdate)
        if now > expdate {
            self.showAlert(message: "app_download_file_date_expire".localized)
            return
        }
        if download?.downloadable_count == download?.afile_downloaded_times {
            self.showAlert(message: "app_app_reached_download_limit".localized)
            return
        }
        
        getTempToken(downloadUrl: urlDownload)
    }
    
}

//MARK:- API METHOD

extension DownloadFileVC {
    func downloadFileApi(){
        Utils.showLoading(forTargetVC: self)
        viewModel.downloadFile(page: 0){ (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil{
                if success{
                    self.downloadFileTblView.reloadData()
                    if self.viewModel.downloadfileList?.digitalDownloads?.count == 0 {
                        Utils.addEmptyIndicationView(inView: self.view, emptyMsgText: "app_you_have_no_recent_downloads_yet".localized)
                    } else {
                        Utils.removeEmptyIndicationView(inView: self.view)
                    }
                } else {
                    Utils.addEmptyIndicationView(inView: self.view, emptyMsgText: "app_you_have_no_recent_downloads_yet".localized)
                }
            } else {
                if error?.code == -1009{
                }
            }
            
        }
    }
    
    func refreshUI() {
        
    }
    
    
    
    func getTempToken(downloadUrl  : String?){
        viewModel.getTempToken { (success, message, error) in
            if error == nil {
                if success{
                    let tempId = self.viewModel.aggrementUrl?.tempToken
                    let userId = UserDeafultData.UserID
                    let downloadUrl = "\(downloadUrl ?? "")&ttk=\(tempId ?? "")&user_id=\(userId ?? "")"
                    if let url = URL(string: downloadUrl), UIApplication.shared.canOpenURL(url) {
                        //self.navigationController?.removeViewController(MainDownloadVC.self)
                        UIApplication.shared.open(url, options: [:])
                        DispatchQueue.main.asyncAfter(deadline: DispatchTime.now() + 1) {
                           self.navigationController?.popViewController(animated: false)
                        }
                    }
                } else {
                    
                }
            } else {
                if error?.code == -1009{
                    
                }
            }  }
    }
    
}


extension UINavigationController {
    func removeViewController(_ controller: UIViewController.Type) {
        if let viewController = viewControllers.first(where: { $0.isKind(of: controller.self) }) {
            viewController.removeFromParent()
        }
   }
    func popToViewController(ofClass: AnyClass, animated: Bool = true) {
        if let vc = viewControllers.last(where: { $0.isKind(of: ofClass) }) {
          popToViewController(vc, animated: animated)
        }
      }
}
