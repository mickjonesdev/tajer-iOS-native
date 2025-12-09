import Foundation
import UIKit

enum SearchAddressType {
    case countrySearch
    case stateSearch
}


protocol CountryPickerViewControllerDelegate {
    
    func updateSearchAddress(_class: CountryPickerViewController,countryModel: LocationData, searchType: SearchAddressType?, selectedTextFieldIndex: Int?)
   // func updateSelectedCountry(country : Country, for selectedIndex : Int?)
}
 class CountryPickerViewController : BaseVC {
    
    //MARK:- IBOUTLET's
    @IBOutlet private weak var tableView : UITableView!
    @IBOutlet private weak var topContainerView : UIView!
    @IBOutlet private weak var btnClosePopup : UIButton!
    @IBOutlet private weak var containerViewBottomAnchor : NSLayoutConstraint!
    @IBOutlet private weak var searchBar : UISearchBar!
    
    //MARK:- VARIABLES's
  //  var countries : [Country] = []
    var delegate : CountryPickerViewControllerDelegate?
    var selectedIndex : Int?
    
    var addressSearchArray: [LocationData] = []
    var addressFilterArr: [LocationData] = []
    var isSearchType: SearchAddressType?
    
    
    //MARK:- VIEW_LIFE_CYCLE
    override func viewDidLoad() {
        super.viewDidLoad()
        self.setupViewUI()
    }
    
     override func viewWillDisappear(_ animated:Bool){
          super.viewWillDisappear(true)
          NotificationCenter.default.removeObserver(self, name:UIResponder.keyboardWillShowNotification,object:nil)
          NotificationCenter.default.removeObserver(self, name:UIResponder.keyboardWillHideNotification,object:nil)
      }
    
    //MARK:- GENERAL_METHOD'S
    private func setupViewUI() {
        
        self._handleKeyboardApperance()
        
        self.searchBar.delegate = self
        topContainerView.clipsToBounds = true
        topContainerView.layer.cornerRadius = 32.0
        topContainerView.layer.maskedCorners = [.layerMinXMinYCorner, .layerMaxXMinYCorner]
        topContainerView.backgroundColor = defaultBackgroundColor
        btnClosePopup.backgroundColor = defaultBackgroundColor
        
        // Tableview setup
        tableView.backgroundColor = defaultBackgroundColor
        tableView.delegate = self
        tableView.dataSource = self
        tableView.register(UINib(nibName:"CountryPickerCell", bundle: nil), forCellReuseIdentifier: "CountryPickerCell")
       
        addressFilterArr = addressSearchArray
       
    }
    private func _setupNavigationBar() {
        
        let back = UIImage(named: "Icon_back")?.withRenderingMode(.alwaysOriginal)
        self.navigationItem.leftBarButtonItem = UIBarButtonItem(image: back, style:.plain, target: self, action: #selector(btnBackAction(_:)))
        navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
        navigationItem.title = "app_hint_country".localized
        
        let navigationBar = self.navigationController?.navigationBar
        navigationBar?.tintColor = appThreamColor
        navigationBar?.titleTextAttributes = [NSAttributedString.Key.foregroundColor: UIColor.white]
        navigationBar?.barTintColor =  appThreamColor
        navigationBar?.tintColor = UIColor.white
    }
    
    private func _handleKeyboardApperance() {
        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillShow(sender:)), name: UIResponder.keyboardWillShowNotification, object: nil);
        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillHide(sender:)), name: UIResponder.keyboardWillHideNotification, object: nil);
    }
    
    
    
    func dismissView() {
        self.view.endEditing(true)
        self.dismiss(animated: true, completion: nil)
        
    }
    // MARK: - IBACTION'S
    @IBAction func btnClosePopupAction(_ sender : Any) {
        self.dismissView()
    }
    
    @objc func btnBackAction(_ sender : Any) {
        self.dismissView()
    }
    
    //MARK:- HANDLE_KEYBOARD
    @objc func keyboardWillShow(sender: Notification) {
        if let keyboardSize = (sender.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? NSValue)?.cgRectValue {
            
            if  self.containerViewBottomAnchor.constant == 0 {
                self.containerViewBottomAnchor.constant =  keyboardSize.height / 2 
            }
            UIView.animate(withDuration: 0.25, animations: { () -> Void in
                self.view.layoutIfNeeded()
            })
        }
    }
    
    @objc func keyboardWillHide(sender: Notification) {
        if let keyboardSize = (sender.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? NSValue)?.cgRectValue {
            if  self.containerViewBottomAnchor.constant != 0 {
                self.containerViewBottomAnchor.constant =  keyboardSize.minX
            }
            UIView.animate(withDuration: 0.25, animations: { () -> Void in self.view.layoutIfNeeded() })
        }
    }
    
     //MARK:- SEARCH_BAR_DELEGATE
    
    
    @objc func btnCheckmarkTapped(_ sender : UIButton) {
        let index = IndexPath(row: sender.tag, section: 0)
        let cell = tableView.cellForRow(at: index) as? CountryPickerCell
        let selectedImage = sender.isSelected ? UIImage(named: "icon_checkmark_selected") : UIImage(named: "icon_checkmark_deselected")
        cell?.btnSelectedCountry.setImage(selectedImage, for: .normal)

        sender.isSelected = !sender.isSelected
    }
}

extension CountryPickerViewController : UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 50.0
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        self.delegate?.updateSearchAddress(_class: self, countryModel: addressFilterArr[indexPath.row], searchType: isSearchType, selectedTextFieldIndex: selectedIndex)
        self.dismissView()
    }
}

extension CountryPickerViewController : UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return addressFilterArr.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "CountryPickerCell", for: indexPath) as? CountryPickerCell else { return UITableViewCell() }
        cell.lblCountryName.text = addressFilterArr[indexPath.row].name
        cell.selectionStyle = .none
        return cell
    }
}

extension CountryPickerViewController : UISearchBarDelegate {
    
    func searchBarSearchButtonClicked(_ searchBar: UISearchBar) {
        searchBar.resignFirstResponder()
    }
    
    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        print(searchText)
        guard let text = searchText.emptyIsNIL else {
            addressFilterArr = addressSearchArray
            tableView.reloadData()
            return
        }
        self.addressFilterArr = addressSearchArray.filter( { $0.name.lowercased().range(of: text.lowercased()) != nil } ).compactMap({$0})
        tableView.reloadData()
    }
    
}
