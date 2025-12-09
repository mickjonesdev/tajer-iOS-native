//
//  ChatVC.swift
//  YoKartBuyer
//
//  Created by Mac on 6/11/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit
import IQKeyboardManagerSwift

class ChatVC: BaseVC {
    
    private lazy var viewModel: PostVM = {
        return PostVM()
    }()
    @IBOutlet weak var headerView: NavigationHeaderView!
    @IBOutlet weak var userChatTblview: UITableView!
    @IBOutlet weak var msgeTxtview: GrowingTextView!
    @IBOutlet weak var sendMessageViewBtn: NSLayoutConstraint!
    @IBOutlet weak var sendMsgBtn: UIButton!
    @IBOutlet weak var sendMessageView: UIView!
    
    //MARK: - private properties
    fileprivate let tableViewMinimumBottomInset: CGFloat = 86
    fileprivate var refreshControl: UIRefreshControl?
    
    fileprivate var isFirstFetch: Bool = true
    fileprivate var isTableViewUpdating: Bool = false
    fileprivate var isRefreshForNewMessage: Bool = false
    fileprivate var tableViewBottomInset: CGFloat = 0.0 {
        didSet {
            let guide = view.safeAreaLayoutGuide
            let insets = UIEdgeInsets(top: guide.layoutFrame.size.height, left: 0, bottom: tableViewBottomInset, right: 0)
            //self.userChatTblview.scrollIndicatorInsets = insets
            //self.userChatTblview.contentInset = insets
        }
    }
    
    //MARK:- Public Varibles
    var theredId = Int()
    var username = ""
    var isComingFromReturnScreen = false
    var isFromExchange = false
    var returnOrderId = ""
    var isWithDraw = ""
    var oldMessagesData : [Messages] = []
    var newMessagesData : [Messages] = []
    
    var returnOldMessageData : [MessagesList] = []
    
    var returnNewMessageData : [MessagesList] = []
    
    var exchangeNewMessageData : [ExchangeMessage] = []
    var exchangeOldMessageData : [ExchangeMessage] = []
    
    var pullControl = UIRefreshControl()
    var pageCount = 1
    
    override func viewDidLoad() {
        super.viewDidLoad()
        _setupUI()
        setupHeaderView()
        pullControl.addTarget(self, action: #selector(pulledRefreshControl), for: .valueChanged)
        userChatTblview.addSubview(pullControl)
        msgeTxtview.placeholder = "app_type_message_here".localized + ".."
        //  self.navigationItem.title = username
        
        
        if isComingFromReturnScreen == true ||  isFromExchange == true{
            self.msgeTxtview.alwaysBounceVertical = true
            if isWithDraw == "1"{
                sendMessageView.isHidden = false
                DispatchQueue.main.async {
                    self.msgeTxtview.becomeFirstResponder()
                }
            } else {
                sendMessageView.isHidden = true
            }
            // _scrollRequestMessageViewToBottom(withAnimation: false)
        }else{
            DispatchQueue.main.async {
                self.msgeTxtview.becomeFirstResponder()
            }
            
        }
        _scrollTableViewToBottom(withAnimation: false)
        addKeyboardObserver()
    }

    @objc func pulledRefreshControl(sender:AnyObject) {
        if isComingFromReturnScreen == false {
            self.pullControl.endRefreshing()
            if pageCount != self.viewModel.singleUserChatList?.pageCount?.toInt {
                pageCount = pageCount + 1
                getchatListAPI(page: pageCount, isApiHitFirstTime: false)
            }
        }

    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        IQKeyboardManager.shared.enable = false
        IQKeyboardManager.shared.enableAutoToolbar = false
        // Debugging: Print the value of isApihit
        print("isApihit: \(isFromExchange)")
        
        if isComingFromReturnScreen == false {
            // If not coming from return screen, call the chat API
            print("Calling getchatListAPI")
            if !isFromExchange {
                getchatListAPI(page: 1, isApiHitFirstTime: true)
            } else {
                // If isApihit is true, hit the exchangeOrderMessagesApi
                print("isApihit is true, calling exchangeOrderMessagesApi")
                exchangeOrderMessagesApi(page: 1, isApiHitFirstTime: true)
            }
        } else {
            // Debugging: Check the condition for isApihit
                // If isApihit is false, hit the returnOrderMessagesApi
                print("isApihit is false, calling returnOrderMessagesApi")
                returnOrderMessagesApi(page: 1, isApiHitFirstTime: true)
        }
    }
    
    override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
        // Enable keyboard manager
        IQKeyboardManager.shared.enable = true
        IQKeyboardManager.shared.enableAutoToolbar = true
        
    }
    
    func setupHeaderView(){
        headerView.delegate = self
        headerView.setTitleHeader(title: username)
    }
    
    
    //MARK: Distructor
    
    deinit {
        removeKeyboardObserver()
    }
    
    fileprivate func _setupUI() {
        sendMsgBtn.tintColor = UIColor.buttonbagroundColor
        self.tableViewBottomInset = tableViewMinimumBottomInset
        userChatTblview.estimatedRowHeight = 200
        userChatTblview.rowHeight = UITableView.automaticDimension
        
        
    }
    
    fileprivate func _scrollTableViewToBottom(withAnimation animation: Bool = true) {
        if isComingFromReturnScreen == true {
            if self.returnNewMessageData.count > 0 {
                self.userChatTblview.scrollToRow(at: IndexPath(row: self.returnNewMessageData.count - 1, section: 0), at: .bottom, animated: animation)
            }
        } else {
            if self.newMessagesData.count > 0 {
                self.userChatTblview.scrollToRow(at: IndexPath(row: self.newMessagesData.count - 1, section: 0), at: .bottom, animated: animation)
            }
        }
        
    }
    
    fileprivate func _scrollRequestMessageViewToBottom(withAnimation animation: Bool = true) {
        if self.newMessagesData.count > 0 {
            self.userChatTblview.scrollToRow(at: IndexPath(row: (self.viewModel.returnOrderChatList?.messagesList?.count ?? 0) - 1, section: 0), at: .bottom, animated: animation)
        }
    }
    
    
    @IBAction func sendMsgBtn(_ sender: Any) {
        if msgeTxtview.text == "" {
            return
        }
        if isComingFromReturnScreen == true {
            
            returnOrderSendMessageApi()
        } else {
            if !isFromExchange {
                sendMessageApi()
            }else{
                exchangeOrderSendMessageApi()
            }
            
        }
    }
    
    private func _setupChatMessageList(isFirstTimeApi : Bool) {
        if isComingFromReturnScreen == false {
            guard let messagesList = self.viewModel.singleUserChatList?.threads else{return}
            if isFirstTimeApi == true {
                self.newMessagesData.removeAll()
               self.newMessagesData.append(contentsOf: messagesList)
            } else {
                oldMessagesData.append(contentsOf: messagesList)
                oldMessagesData.append(contentsOf: newMessagesData)
                newMessagesData.removeAll()
                newMessagesData = oldMessagesData
                oldMessagesData.removeAll()
            }
        }
    }
    
    private func _setupReturnChatMessageList(isFirstTimeApi : Bool) {
            guard let messagesList = self.viewModel.returnOrderChatList?.messagesList else{return}
            if isFirstTimeApi == true {
                self.returnNewMessageData.removeAll()
                self.returnNewMessageData.append(contentsOf: messagesList)
            } else {
                returnOldMessageData.append(contentsOf: messagesList)
                returnOldMessageData.append(contentsOf: returnNewMessageData)
                returnNewMessageData.removeAll()
                returnNewMessageData = returnOldMessageData
                returnOldMessageData.removeAll()
            }
            self.userChatTblview.reloadData()
    }
    private func _setupExchangeChatMessageList(isFirstTimeApi : Bool) {
            guard let messagesList = self.viewModel.exchangeOrderChatList?.exchangeMessagesList else{return}
            if isFirstTimeApi == true {
                self.exchangeNewMessageData.removeAll()
                self.exchangeNewMessageData.append(contentsOf: messagesList)
            } else {
                exchangeOldMessageData.append(contentsOf: messagesList)
                exchangeOldMessageData.append(contentsOf: exchangeNewMessageData)
                exchangeNewMessageData.removeAll()
                exchangeNewMessageData = exchangeOldMessageData
                exchangeOldMessageData.removeAll()
            }
            self.userChatTblview.reloadData()
    }
    
}

//MARK: Message text view delegate methods
extension ChatVC: GrowingTextViewDelegate {
    func textViewDidChangeHeight(_ textView: GrowingTextView, height: CGFloat) {
        UIView.animate(withDuration: 0.3, delay: 0.0, usingSpringWithDamping: 0.7, initialSpringVelocity: 0.7, options: [.curveLinear], animations: { () -> Void in
            self.view.layoutIfNeeded()
        }, completion: nil)
    }
    func textViewDidBeginEditing(_ textView: UITextView) {
        print("textViewDidBeginEditing")
    }
    
    func textViewShouldBeginEditing(_ textView: UITextView) -> Bool {
        print("textViewShouldBeginEditing")
        _scrollTableViewToBottom()
        return true
    }
}


//MARK:- Tableview Methods

extension ChatVC : UITableViewDataSource,UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if isComingFromReturnScreen == true {
            //return viewModel.returnOrderChatList?.messagesList?.count ?? 0
            return returnNewMessageData.count
        } else {
          // return viewModel.singleUserChatList?.threads?.count ?? 0
            if !isFromExchange {
                return newMessagesData.count
            }else{
                return exchangeNewMessageData.count
            }
        }
        
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let otherCell = tableView.dequeueReusableCell(withIdentifier: "otherUserchatcell") as! otherUserchatcell
        let myCell = tableView.dequeueReusableCell(withIdentifier: "myChatcell") as! myChatcell
        myCell.messageView.backgroundColor = UIColor.appThemeNavigationColor
        otherCell.vwMsgBackGround.backgroundColor = UIColor.buttonbagroundColor
        if isComingFromReturnScreen == false {
            //let threadsMessages = viewModel.singleUserChatList?.threads?[indexPath.row]
            if !isFromExchange {
                let threadsMessages = newMessagesData[indexPath.row]
                if UserDeafultData.UserID == threadsMessages.message_from_user_id {
                    myCell.selectionStyle = .none
                    myCell.mymsgeTxt.text = threadsMessages.message_text
                    myCell.dateTxt.text = threadsMessages.message_date
                    return myCell
                }
                else{
                    otherCell.otherUserChatTxt.text = threadsMessages.message_text
                    otherCell.timeTXt.text = threadsMessages.message_date
                    otherCell.selectionStyle = .none
                    return otherCell
                }
            }else{
                let threadsMessages = exchangeNewMessageData[indexPath.row]
                if UserDeafultData.UserID == threadsMessages.oermsgFromUserID {
                    myCell.selectionStyle = .none
                    myCell.mymsgeTxt.text = threadsMessages.oermsgMsg
                    myCell.dateTxt.text = threadsMessages.oermsgDate
                    
                    return myCell
                }
                else{
                    otherCell.otherUserChatTxt.text = threadsMessages.oermsgMsg
                    otherCell.timeTXt.text = threadsMessages.oermsgDate
                    otherCell.selectionStyle = .none
                    return otherCell
                }
            }
        } else {
            // let threadsMessages = newMessagesData[indexPath.row]
            let threadsMessages = returnNewMessageData[indexPath.row]
            if UserDeafultData.UserID == threadsMessages.orrmsg_from_user_id {
                myCell.selectionStyle = .none
                myCell.mymsgeTxt.text = threadsMessages.orrmsg_msg
                myCell.dateTxt.text = threadsMessages.orrmsg_date
                
                return myCell
            }
            else{
                otherCell.otherUserChatTxt.text = threadsMessages.orrmsg_msg
                otherCell.timeTXt.text = threadsMessages.orrmsg_date
                otherCell.selectionStyle = .none
                return otherCell
            }
            
        }
        
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
}


//MARK:- API Methods

extension ChatVC {
    func getchatListAPI(page : Int,isApiHitFirstTime : Bool){
        Utils.showLoading(forTargetVC: self)
        viewModel.singleuserMessagesList(thread_id: theredId, page: page){ (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil{
                if success{
                    self._setupChatMessageList(isFirstTimeApi: isApiHitFirstTime)
                    self.userChatTblview.reloadData()
                    if page == 1 {
                        self._scrollTableViewToBottom(withAnimation: false)
                    }
                } else {
                    self.showAlert(message: message)
                }
            } else {
                if error?.code == -1009{
                }
            }
        }
    }
    
    func sendMessageApi(){
        let messageID = viewModel.singleUserChatList?.threads?.last?.message_id?.toInt
        Utils.showLoading(forTargetVC: self)
        viewModel.sendMessages(message_text: msgeTxtview.text, message_thread_id: theredId, message_id: messageID!){ (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil{
                if success{
                     self.pageCount = self.viewModel.singleUserChatList?.page?.toInt ?? 0
                     self.msgeTxtview.text = ""
                     self.msgeTxtview.placeholder = "app_type_message_here".localized + ".."
                     NotificationCenter.default.post(name: Notification.Name("messageListReferesh"), object: nil)
                     self.getchatListAPI(page: 1, isApiHitFirstTime: true)
                } else {
                    self.showAlert(message: message)
                }
            } else {
                if error?.code == -1009{
                }
            }
        }
    }
    
    func returnOrderSendMessageApi(){
        Utils.showLoading(forTargetVC: self)
        viewModel.returnOrderSendMesage(orrmsg_msg : msgeTxtview.text,orrmsg_orrequest_id : returnOrderId.toInt ?? 0){ (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil{
                if success{
                    self.pageCount = self.viewModel.returnOrderChatList?.page?.toInt ?? 0
                     self.msgeTxtview.text = ""
                     self.msgeTxtview.placeholder = "app_type_message_here".localized + ".."
                     self.returnOrderMessagesApi(page: 1, isApiHitFirstTime: true)
                } else {
                    self.showAlert(message: message)
                }
            } else {
                if error?.code == -1009{
                }
            }
          }
     }
    func exchangeOrderSendMessageApi(){
        Utils.showLoading(forTargetVC: self)
        viewModel.exchangeOrderSendMesage(orrmsg_msg : msgeTxtview.text,orrmsg_orrequest_id : returnOrderId.toInt ?? 0){ (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil{
                if success{
                    self.pageCount = self.viewModel.exchangeOrderChatList?.page?.toInt ?? 0
                     self.msgeTxtview.text = ""
                     self.msgeTxtview.placeholder = "app_type_message_here".localized + ".."
                     self.exchangeOrderMessagesApi(page: 1, isApiHitFirstTime: true)
                } else {
                    self.showAlert(message: message)
                }
            } else {
                if error?.code == -1009{
                }
            }
          }
     }
    
    func exchangeOrderMessagesApi(page : Int,isApiHitFirstTime : Bool){
        viewModel.exchangeOrderMessages(page : 0,orrequest_id : returnOrderId.toInt ?? 0){ (success, message, error) in
            if error == nil{
                if success{
                    self._setupExchangeChatMessageList(isFirstTimeApi : isApiHitFirstTime)
                    if page == 1 {
                        self._scrollTableViewToBottom(withAnimation: false)
                    }
                   
                } else {
                    self.showAlert(message: message)
                }
            } else {
                if error?.code == -1009{
                }
            }
        }
      }

    func returnOrderMessagesApi(page : Int,isApiHitFirstTime : Bool){
        viewModel.returnOrderMessages(page : 0,orrequest_id : returnOrderId.toInt ?? 0){ (success, message, error) in
            if error == nil{
                if success{
                    self._setupReturnChatMessageList(isFirstTimeApi : isApiHitFirstTime)
                    if page == 1 {
                        self._scrollTableViewToBottom(withAnimation: false)
                    }
                   
                } else {
                    self.showAlert(message: message)
                }
            } else {
                if error?.code == -1009{
                }
            }
        }
    }
    
}//



//MARK: Keyboad Handling
extension ChatVC {
    
    fileprivate func addKeyboardObserver() {
        // add observer for keyboard
        NotificationCenter.default.addObserver(self, selector: #selector(self.keyboardWillChange), name: UIResponder.keyboardWillChangeFrameNotification, object: nil)
    }
    
    fileprivate func removeKeyboardObserver() {
        // remove observer for keyboard
        NotificationCenter.default.removeObserver(self, name: UIResponder.keyboardWillChangeFrameNotification, object: nil)
    }
    
    @objc func keyboardWillChange(_ notification: Notification) {
        // Get duration of keyboard appearance/ disappearance animation
        
        guard let userInfo = notification.userInfo else { return }
        
        // Convert animation curve to animation option
        let animationDuration = (userInfo[UIResponder.keyboardAnimationDurationUserInfoKey]) as? TimeInterval
        // Get the final size of the keyboard
        let keyboardEndFrame: CGRect = (userInfo[UIResponder.keyboardFrameEndUserInfoKey] as AnyObject).cgRectValue
        // Calculate the new bottom constraint, which is equal to the size of the keyboard
        let screen: CGRect = UIScreen.main.bounds
        var newBottomConstraint: CGFloat = (screen.size.height - keyboardEndFrame.origin.y)
        
        if #available(iOS 11.0, *), newBottomConstraint > 0 {
            let window = UIApplication.shared.windows.first { $0.isKeyWindow }
            let bottomPadding = window?.safeAreaInsets.bottom ?? 0.0
            newBottomConstraint -= bottomPadding
        }
        
        UIView.animate(withDuration: animationDuration!, delay: 0, options: [], animations: {() -> Void in
            // Set the new bottom constraint
            self.sendMessageViewBtn.constant = newBottomConstraint + 2
            
            // Calculate the tableview content offset
            self.tableViewBottomInset = newBottomConstraint + self.tableViewMinimumBottomInset
            //self._scrollRequestMessageViewToBottom()
            self._scrollTableViewToBottom()
            // Request layout with the new bottom constraint
            self.view.layoutIfNeeded()
            
        }) { _ in }
    }
    
}

extension ChatVC: NavigationHeaderViewDelegate {
    func didTapOnBackButton() {
        self.navigationController?.popViewController(animated: true)
    }
}


