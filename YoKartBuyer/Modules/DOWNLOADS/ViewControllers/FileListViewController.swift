//
//  FileListViewController.swift
//  YoKartBuyer
//
//  Created by Mac on 4/12/21.
//  Copyright © 2021 FatBit.com. All rights reserved.
//

import UIKit


enum DownloadType: Int {
    case link = 2
    case file = 1
}

protocol FileListViewControllerDelegate: AnyObject {
    func fileDownload(_class: FileListViewController, downloadFiles: [DownloadCellViewModel]?, type: DownloadType,fileId:String?)
}


class FileListViewController: UIViewController, UIGestureRecognizerDelegate{
    
    
    //MARK:- IBOutlets
    
    @IBOutlet private weak var mainView: UIView!
    @IBOutlet private weak var tableView: UITableView!
    @IBOutlet private weak var viewConstant: NSLayoutConstraint!
    @IBOutlet private weak var viewBottomAnchor: NSLayoutConstraint!
    @IBOutlet private weak var downloadBtn: MSBButton!
    @IBOutlet private weak var containerView: UIView!
    @IBOutlet private weak var btnDownloadAll: MSBButton!
    
    //MARK:- Variables
    
    var downloadFiles: [DownloadCellViewModel] = []
    var delegate: FileListViewControllerDelegate?
    
    lazy private var viewModel = { return UserVM() }()
    
    var downloadType: DownloadType?
    var op_id: String = ""
    var afile_record_id:String?
    override func viewDidLoad() {
        super.viewDidLoad()
        _registerTableViewCells()
        self.mainView.alpha = 0
        viewBottomAnchor.constant = -500
        _setupView()
        tableView.reloadData()
      
        // Do any additional setup after loading the view.
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        UIView.animate(withDuration: 0.7, delay: 0, usingSpringWithDamping: 1.0, initialSpringVelocity: 1.0, options: UIView.AnimationOptions.curveEaseIn, animations: {
            self.mainView.alpha = 0.6
            self.viewBottomAnchor.constant = -10
            self.view.layoutIfNeeded()
            self.tableView.reloadData()
        }, completion: nil)
    }
    
    
    private func _registerTableViewCells() {
        tableView.register(UINib(nibName: "DownloadFilesListTableViewCell", bundle: nibBundle), forCellReuseIdentifier: "DownloadFilesListTableViewCell")
    }
    
    
    private func _setupView() {
        let tapGesture : UITapGestureRecognizer = UITapGestureRecognizer.init(target: self, action:
                                                                                #selector(backView(tapGesture:)))
        tapGesture.delegate = self
        tapGesture.numberOfTapsRequired = 1
        mainView.isUserInteractionEnabled = true
        mainView.addGestureRecognizer(tapGesture)
        containerView.backgroundColor = .white
        tableView.backgroundColor = .white
        containerView.layer.cornerRadius = 8
        containerView.layer.masksToBounds = true
        
        downloadBtn.setTitle("app_download".localized, for: .normal)
        downloadBtn.backgroundColor = .buttonbagroundColor
        downloadBtn.setTitleColor(.buttonTextColor, for: .normal)
        downloadBtn.titleLabel?.font = UIFont.appFont(.NunitoSansBold, size: 16.0)
        
        btnDownloadAll.setTitle("app_download_all".localized, for: .normal)
        btnDownloadAll.setTitleColor(.textBlackColor, for: .normal)
        btnDownloadAll.titleLabel?.font = UIFont.appFont(.NunitoSansBold, size: 16.0)
    }
    
    @objc func backView(tapGesture:UITapGestureRecognizer) {
        self.dismiss(animated: true, completion: nil)
    }

    @IBAction func btnDownloadAllAction(_ sender: UIButton) {
        guard let downloadType = self.downloadType else { return }

        let urlString = "\(DownLoadURL + downloadDigitalFilesUrl)/\(downloadType.rawValue)/\(op_id)" // need to add type nad op id
         
        getTempToken(downloadUrl: urlString)
        
        
//        if let url = URL(string: urlString) {
//            UIApplication.shared.open(url)
//        }
    }
}


//MARK:- TableView Delegate Methods


extension FileListViewController: UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
}


//MARK:- TableView Data Source

extension FileListViewController: UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return downloadFiles.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "DownloadFilesListTableViewCell", for: indexPath) as! DownloadFilesListTableViewCell
        cell.downloadBtn.tag = indexPath.row
        
        if downloadType == .file {
            cell.fileName.attributedText = downloadFiles[indexPath.row].fileName?.toAttributedString().addForgroundColor(.black).setFont(font: UIFont.appFont(.NunitoSansRegular, size: 16.0)!)
            cell.productName.attributedText = downloadFiles[indexPath.row].downloads?.selprod_title?.toAttributedString().addForgroundColor(.black).setFont(font: UIFont.appFont(.NunitoSansRegular, size: 16.0)!)
            cell.downloadBtn.setImage(UIImage(named: "download_icon"), for: .normal)
            cell.downloadedCount.attributedText = ("app_download_count".localized + " " + (downloadFiles[indexPath.row].downloads?.afile_downloaded_times ?? "")).toAttributedString().addForgroundColor(.darkGray).setFont(font: UIFont.appFont(.NunitoSansRegular, size: 14.0)!)
          //  cell.downloadBtn.isHidden = false
        } else {
         //   cell.productName.text = "app_download".localized + " " + "app_links".localized
            // cell.downloadBtn.isHidden = true
            cell.fileName.attributedText = ("app_download".localized + " " + "app_links".localized).toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 14.0) ?? .systemFont(ofSize: 13.0)).addForgroundColor(.black).addUnderline()
            cell.downloadedCount.attributedText = ("app_download_count".localized + " " + (downloadFiles[indexPath.row].downloads?.opddl_downloaded_times ?? "")).toAttributedString().addForgroundColor(.darkGray).setFont(font: UIFont.appFont(.NunitoSansRegular, size: 14.0)!)
            cell.downloadBtn.setImage(UIImage(named: "link_download_icon"), for: .normal)
            cell.downloadBtn.tintColor = .darkGray
            let tapGesture : UITapGestureRecognizer = UITapGestureRecognizer.init(target: self, action:
                #selector(lblClick(tapGesture:)))
            tapGesture.delegate = self
            tapGesture.numberOfTapsRequired = 1
            cell.fileName.isUserInteractionEnabled = true
            cell.fileName.tag = indexPath.row
            cell.fileName.addGestureRecognizer(tapGesture)
        }
       
        if let downloadable_count = downloadFiles[indexPath.row].downloadableCount{
            if downloadable_count == "-1"{
                
                cell.expireDateLbl.attributedText = "\("app_download_times".localized) : \("app_unlimited".localized)".toAttributedString().addForgroundColor(.darkGray).setFont(font: UIFont.appFont(.NunitoSansRegular, size: 14.0)!)
            }else{
                if let date = downloadFiles[indexPath.row].downloads?.expiry_date?.emptyIsNIL  {
                    cell.expireDateLbl.attributedText = ("app_expiry_date".localized + " " + (date)).toAttributedString().addForgroundColor(.darkGray).setFont(font: UIFont.appFont(.NunitoSansRegular, size: 14.0)!)
                } else {
                    cell.expireDateLbl.attributedText = ("app_expiry_date".localized + " " +  "N/A").toAttributedString().addForgroundColor(.darkGray).setFont(font: UIFont.appFont(.NunitoSansRegular, size: 14.0)!)
                }
            }
        }
        
        
        cell.isDownloadButtonPress = { index in
            let now = Date()
            let expdate = self.downloadFiles[indexPath.row].downloads?.expiry_date?.dateFromString(format: DateFormatterType.yearMonthDay.rawValue)
            if expdate != nil {
                if now > expdate! {
                    currentViewController?.showToast(withMessage: "app_download_file_date_expire".localized)
                    return
                }
            }
            self.dismiss(animated: true) { [self] in
                var fileArr: [DownloadCellViewModel] = []
                let file = self.downloadFiles[index]
                fileArr.append(file)
                self.delegate?.fileDownload(_class: self, downloadFiles: fileArr, type: self.downloadType ?? .file, fileId: self.op_id)
            }
        }
        cell.selectionStyle = .none
        return cell
    }
    
    @objc func lblClick(tapGesture:UITapGestureRecognizer){
        print("Lable tag is:\(tapGesture.view!.tag)")
        let index = tapGesture.view!.tag
        
        let now = Date()
        let expdate = self.downloadFiles[index].downloads?.expiry_date?.dateFromString(format: DateFormatterType.yearMonthDay.rawValue)
        if expdate != nil {
            if now > expdate! {
                currentViewController?.showToast(withMessage: "app_download_file_date_expire".localized)
                return
            }
        }
        self.dismiss(animated: true) { [self] in
            var fileArr: [DownloadCellViewModel] = []
            var file = self.downloadFiles[index]
            fileArr.append(file)
            self.delegate?.fileDownload(_class: self, downloadFiles: fileArr, type: self.downloadType ?? .file, fileId: self.op_id)
        }
        
    }
    
  
}
extension FileListViewController {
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
            }
        }
    }
}
