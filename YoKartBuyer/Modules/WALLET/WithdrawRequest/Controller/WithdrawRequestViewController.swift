import Foundation
import UIKit

class WithdrawRequestViewController: BaseVC {
    
    //MARK:- IBOUTLET'S
    @IBOutlet weak var btnSubmit: MSBButton!
    @IBOutlet weak var lblMoneyInYourWallet: UILabel!
    @IBOutlet weak var lblBalance: UILabel!
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var topHeaderView: MSBView!
    @IBOutlet weak var bottomContainerView: MSBView!
    @IBOutlet weak var headerView: NavigationHeaderView!
    var currencySymbol = ""
    var walletMoney = ""
    
    lazy var viewModel : WithdrawRequestViewModel = {
        return WithdrawRequestViewModel(delegate: self)
    }()
    
    //MARK:- VIEW_LIFE_CYCLE
    override func viewDidLoad() {
        super.viewDidLoad()
        _setUpMainView()
    }
    
    //MARK:- GENERAL_METHODS
    private func _setUpMainView() {
        _tableViewSetup()
        //_setNavigationBar()
        self.setupHeaderView()
        // SET COLOR
        topHeaderView.backgroundColor = UIColor.headerBlackColor
        lblBalance.textColor = UIColor.headerTextColor
        lblMoneyInYourWallet.textColor = UIColor.headerTextColor
        btnSubmit.backgroundColor = UIColor.buttonbagroundColor
        btnSubmit.setTitleColor(UIColor.buttonTextColor, for: .normal)
        btnSubmit.titleLabel?.font = UIFont.appFont(DefaultFont.NunitoSansSemiBold, size: 17.0)
        // SET TEXT
        lblBalance.attributedText = walletMoney.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansBold, size: 28.0)!, range: nil)
        lblMoneyInYourWallet.attributedText = "app_money_in_your_wallet".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansRegular, size: 16.0)!, range: nil)
        btnSubmit.setTitle("app_submit".localized, for: .normal)
        
        // Api Call
        self.viewModel.getUserProfileInfo()
    }
    override func viewWillAppear(_ animated: Bool) {
        self.navigationController?.setNavigationBarHidden(true, animated: animated)
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        navigationController?.setNavigationBarHidden(true, animated: animated)
    }
    func setupHeaderView(){
        headerView.delegate = self
        headerView.setTitleHeader(title: "app_bank_withdraw")
    }

    private func _setNavigationBar() {
        let back = UIImage(named: "back")?.withRenderingMode(.alwaysTemplate)
        self.navigationItem.leftBarButtonItem = UIBarButtonItem(image: back, style:.plain, target: self, action: #selector(btnBackAction(_:)))
        navigationController?.navigationBar.titleTextAttributes = [NSAttributedString.Key.foregroundColor: UIColor.white]
        navigationController?.navigationBar.isHidden = false
        navigationController?.navigationBar.barTintColor =  UIColor.appThemeNavigationColor
        navigationController?.navigationBar.tintColor = UIColor.headerTextColor
        navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
        navigationItem.title = "app_bank_withdraw".localized
    }
    
    private func _tableViewSetup() {
        self.tableView.delegate = self
        self.tableView.dataSource = self
        self.tableView.separatorStyle = UITableViewCell.SeparatorStyle.none
        self.tableView.estimatedRowHeight = UITableView.automaticDimension
        self.tableView.register(WithdrawDetailCell.nib, forCellReuseIdentifier: WithdrawDetailCell.identifier)
        self.tableView.register(BankAddressDetail.nib, forCellReuseIdentifier: BankAddressDetail.identifier)
    }
    
    func refreshTable() {
        self.tableView.reloadData()
    }
    
    func refreshTableCell(index: Int, for cellViewModel : WithdrawRequestTextFieldViewModel, name: String, refreshTable: Bool = false) {
        cellViewModel.error = nil
        let indexPath = IndexPath.init(row: index, section: 0)
        if let cell = self.tableView.cellForRow(at: indexPath) as? WithdrawDetailCell {
            cell.txtFldBankDetail.leadingAssistiveLabel.text = cellViewModel.error?.localizedDescription
        } else {
            let cell = self.tableView.cellForRow(at: indexPath) as? BankAddressDetail
            cell?.descriptionTextView.layer.borderColor = UIColor.lightGray.cgColor
        }
        if !name.isEmpty {
           let textfieldType = cellViewModel.textFieldType
            viewModel.setValue(forFieldType: textfieldType, value: name)
        }
        
        if refreshTable{
            self.tableView.reloadRows(at: [IndexPath.init(row: index, section: 0)], with: .automatic)
        }
    }
    
    //MARK:- IBACTION's
    @IBAction func btnSubmitAction(_ sender : UIButton) {
        self.viewModel.tryValidateBankDetailsForm()
    }
    
    @objc func btnBackAction(_ sender: UIButton) {
         self.navigationController?.popViewController(animated: true)
     }
}

 //MARK:- UITABLE_VIEW_DELEGATE's
extension WithdrawRequestViewController : UITableViewDelegate {
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        let cellVM = viewModel.withdrawRequestTextFieldVM[indexPath.row]
        let bankDetailFields = cellVM.textFieldType
     
        switch bankDetailFields {
        case .bank_address, .other_info:
            return 100
        default:
            return UITableView.automaticDimension
        }
    }
}

 //MARK:- UITABLE_VIEW_DATRA_SOURCE's
extension WithdrawRequestViewController : UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        
        return viewModel.withdrawRequestTextFieldVM.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cellVM = viewModel.withdrawRequestTextFieldVM[indexPath.row]
        let bankDetailFields = cellVM.textFieldType
     
        switch bankDetailFields {
        case .bank_address, .other_info:
            guard let cell = tableView.dequeueReusableCell(withIdentifier: BankAddressDetail.identifier, for: indexPath) as? BankAddressDetail else { return UITableViewCell() }
            cell.descriptionTextView.delegate = self
            cell.descriptionTextView.tag = cellVM.textFieldType.rawValue
            if ((viewModel.getValue(forFieldType: cellVM.textFieldType)?.emptyIsNIL) != nil) {
                cell.descriptionTextView.textColor = UIColor.black
                cell.descriptionTextView.text = viewModel.getValue(forFieldType: cellVM.textFieldType)
            } else {
                cell.descriptionTextView.textColor = UIColor.lightGray
                cell.descriptionTextView.text = cellVM.textFieldType.title()
            }
            return cell
            
        default:
            guard let cell = tableView.dequeueReusableCell(withIdentifier: WithdrawDetailCell.identifier, for: indexPath) as? WithdrawDetailCell else { return UITableViewCell() }
            cell.txtFldBankDetail.keyboardType = cellVM.textFieldType.keyboardType
            cell.txtFldBankDetail.tag = cellVM.textFieldType.rawValue
            cell.txtFldBankDetail.label.text = cellVM.textFieldType.title()
            cell.txtFldBankDetail.text = viewModel.getValue(forFieldType: cellVM.textFieldType)
            cell.txtFldBankDetail.delegate = self
            cell.txtFldBankDetail.addTarget(self, action: #selector(self.textFieldDidChange(_:)),
                                            for: UIControl.Event.editingChanged)
            cell.txtFldBankDetail.leadingAssistiveLabel.text = cellVM.error?.localizedDescription
            return cell
        }
    }
}

//MARK:- UITEXT_FIELD_DELEGATE's
extension WithdrawRequestViewController : UITextFieldDelegate {
    
     func textFieldShouldBeginEditing(_ textField: UITextField) -> Bool {
         let cellVM = viewModel.withdrawRequestTextFieldVM[textField.tag]
         cellVM.error = nil
         return true
     }
     
     func textFieldShouldReturn(_ textField: UITextField) -> Bool {
         textField.resignFirstResponder()
         return true
     }
     
     @objc func textFieldDidChange(_ textField: UITextField) {
         let cellVM = viewModel.withdrawRequestTextFieldVM[textField.tag]
         self.refreshTableCell(index: textField.tag, for: cellVM, name:  textField.text ?? "", refreshTable: false)
     }
    
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        let cellVM = viewModel.withdrawRequestTextFieldVM[textField.tag]
        switch cellVM.textFieldType {
        case .amount:
            if(string == "," || string == "." ){
                if ((textField.text?.contains(","))! || (textField.text?.contains("."))!){
                    return false
                }
            }
        default:
            return true
        }
         return true
    }
}

//MARK:- UITEXTVIEW_DELEGATE
extension WithdrawRequestViewController : UITextViewDelegate {
    
    func textViewDidBeginEditing(_ textView: UITextView) {
        let cellVM = viewModel.withdrawRequestTextFieldVM[textView.tag]
        if textView.text == cellVM.textFieldType.title() {
            textView.text = ""
            textView.textColor = UIColor.black
        }
    }
    
    func textView(_ textView: UITextView, shouldChangeTextIn range: NSRange, replacementText text: String) -> Bool {
        let cellVM = viewModel.withdrawRequestTextFieldVM[textView.tag]
        if textView.text == cellVM.textFieldType.title() {
            textView.text = ""
            textView.textColor = UIColor.black
        }
        return true
    }
    
    func textViewDidEndEditing(_ textView: UITextView) {
        let cellVM = viewModel.withdrawRequestTextFieldVM[textView.tag]
        if textView.text.isEmpty {
            textView.text = cellVM.textFieldType.title()
            textView.textColor = UIColor.lightGray
        } else {
            self.refreshTableCell(index: textView.tag, for: cellVM, name:  textView.text, refreshTable: false)
        }
    }
}
extension WithdrawRequestViewController: NavigationHeaderViewDelegate {
    func didTapOnBackButton() {
        self.navigationController?.popViewController(animated: true)
    }
}
