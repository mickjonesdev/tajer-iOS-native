import Foundation
import UIKit

protocol FilterSortByVCDelegate {
    func selectedSortByType(type: String)
}

class FilterSortByVC: BaseVC {
    
    //MARK:- IBOutlet's
    @IBOutlet private weak var tableView: UITableView!
    @IBOutlet private weak var applyResetContainerView: ApplyResetButtonView!
    @IBOutlet private weak var btnClose: UIButton!
    @IBOutlet private weak var containerView: MSBView!
    
    var sortByArray : [ConditionsArr] = []
    var delegate: FilterSortByVCDelegate?
    var selectedSortingType: String?
    
    //MARK:- ViewLifeCycle
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(true)
        self.navigationController?.setNavigationBarHidden(false, animated: true)
    }
    
    // Mark:- General Methods
    private func setupUI() {
        containerView.clipsToBounds = true
        containerView.layer.cornerRadius = 30.0
        containerView.layer.maskedCorners = [.layerMaxXMinYCorner, .layerMinXMinYCorner]
        
        self.tableView.tableFooterView = UIView()
        self.tableView.delegate = self
        self.tableView.dataSource = self
        self.tableView.register(FilterSortByCel.nib, forCellReuseIdentifier: FilterSortByCel.identifier)
        
        self.navigationController?.setNavigationBarHidden(true, animated: true)
        applyResetContainerView.btnApply.addTarget(self, action: #selector(btnApplyAction), for: .touchUpInside)
        applyResetContainerView.btnReset.addTarget(self, action: #selector(btnResetAction), for: .touchUpInside)
    }
    
    //MARK:- IBAction's
    @objc func btnApplyAction(_ sender: Any) {
        if sortByArray.count == 0 {
            self.showAlert(message: "Please select the brand")
            return
        }
        delegate?.selectedSortByType(type: selectedSortingType ?? "")
        self.dismiss(animated: true, completion: nil)
     }
    
    @objc func btnResetAction(_ sender: Any) {
        sortByArray.indices.forEach { sortByArray[$0].isSeleted = false }
        self.tableView.reloadData()
        delegate?.selectedSortByType(type: "")
        self.dismiss(animated: true, completion: nil)
     }
   
    @IBAction func btnCloseAction(_ sender: UIButton) {
        self.dismiss(animated: true, completion: nil)
    }
}

//MARK:- UITableViewDataSource's - UITableViewDelegate

extension FilterSortByVC : UITableViewDataSource,UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return sortByArray.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: FilterSortByCel.identifier, for: indexPath) as! FilterSortByCel
        cell.lblTitle.text = sortByArray[indexPath.row].title ?? ""
         let image = (sortByArray[indexPath.row].isSeleted ?? false ) ? UIImage(named: "radio_click") : UIImage(named: "radio_unclick")
        cell.btnIsSelected.setImage(image, for: .normal)
        cell.selectionStyle = .none
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 50
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let cell = tableView.cellForRow(at: indexPath) as? FilterSortByCel
        sortByArray.indices.forEach { sortByArray[$0].isSeleted = false }
        sortByArray[indexPath.row].isSeleted = !(sortByArray[indexPath.row].isSeleted ?? false)
        let image = (sortByArray[indexPath.row].isSeleted ?? false ) ? UIImage(named: "radio_click") : UIImage(named: "radio_unclick")
        cell?.btnIsSelected.setImage(image, for: .normal)
        self.selectedSortingType = sortByArray[indexPath.row].value
        tableView.reloadData()
    }
}


