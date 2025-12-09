//
//  MessagesListVC.swift
//  YoKartBuyer
//
//  Created by Mac on 6/11/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit
import IQKeyboardManagerSwift

class MessagesListVC: BaseVC {
    
    private lazy var viewModel: PostVM = {
        return PostVM()
    }()
    
    @IBOutlet weak var chatlistTblview: UITableView!
    @IBOutlet weak var headerView: NavigationHeaderView!
    override func viewDidLoad() {
        super.viewDidLoad()
        self.setupHeaderView()
        userchatListApi()
        self.navigationItem.title = "app_btn_messages".localized
        navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(messageReferesh), name: Notification.Name("messageListReferesh"), object: nil)
       
        // Do any additional setup after loading the view.
    }
    
    //MessageList Referesh
    @objc func messageReferesh(notification : Notification){
        userchatListApi()
    }
    override func viewWillAppear(_ animated: Bool) {
        self.navigationController?.setNavigationBarHidden(true, animated: animated)
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        navigationController?.setNavigationBarHidden(true, animated: animated)
    }
    
    func setupHeaderView(){
        headerView.delegate = self
        headerView.setTitleHeader(title: "app_btn_messages")
    }
    
    //    override func viewWillAppear(_ animated: Bool) {
    //        IQKeyboardManager.shared.enable = false
    //        IQKeyboardManager.shared.enableAutoToolbar = false
    //    }
    
    
}


//MARK:- Tableview Methods

extension MessagesListVC : UITableViewDataSource,UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel.chatListResponse?.messages?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath) as! chatListcell
        let chatListData = viewModel.chatListResponse?.messages?[indexPath.row]
        cell.usernameTxt.text = "\(chatListData?.message_to_name ?? "" )(\(chatListData?.message_to_shop_name ?? ""))"
        cell.lblSubject.text = chatListData?.thread_subject
        cell.lastMsgTxt.text = chatListData?.message_text
        cell.dateTxt.text =  chatListData?.message_date
        if let url = URL(string: chatListData?.message_to_profile_url ?? "") {
            cell.userImage.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
        }
        cell.selectionStyle = .none
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let storyboard = AppStoryboard.MessageView.instance
        let chattingVC = storyboard.instantiateViewController(withIdentifier: "ChatVC") as! ChatVC
        chattingVC.hidesBottomBarWhenPushed = true
        chattingVC.theredId = (viewModel.chatListResponse?.messages?[indexPath.row].thread_id?.toInt!)!
        chattingVC.username = viewModel.chatListResponse?.messages?[indexPath.row].message_to_username ?? ""
        self.navigationController?.pushViewController(chattingVC, animated: true)
    }
    
//    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
//        return 100
//    }
}

//MARK:- API Methods

extension MessagesListVC {
    func userchatListApi(){
        Utils.showLoading(forTargetVC: self)
        viewModel.messageList(page: 1){ (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil{
                if success{
                    self.chatlistTblview.reloadData()
                    if self.viewModel.chatListResponse?.messages?.count == 0 {
                        Utils.addEmptyIndicationView(inView: self.view, emptyMsgText: "app_you_have_no_message_yet".localized)
                    } else {
                        Utils.removeEmptyIndicationView(inView: self.view)
                    }
                } else {
                    Utils.addEmptyIndicationView(inView: self.view, emptyMsgText: "app_you_have_no_message_yet".localized)
                }
            } else {
                if error?.code == -1009{
                }
            }
            self.view.bringSubviewToFront(self.headerView)
         }
     }
}
extension MessagesListVC: NavigationHeaderViewDelegate {
    func didTapOnBackButton() {
        self.navigationController?.popViewController(animated: true)
    }
}





