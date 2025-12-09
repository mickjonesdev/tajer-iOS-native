import UIKit

//MARK:- Protocol Delgate
protocol selectedCategorydelegate {
    func seletedCategotyItems(category : [SelectedItemsModel])
}

class FilterCategoryVC: BaseVC {
    
    //MARK:- IBAction's
    @IBOutlet weak var categoryTblView: UITableView!
    @IBOutlet weak var applyResetContainerView: ApplyResetButtonView!
    @IBOutlet weak var containerView: MSBView!
    
    //MARK:- Variables
    var categoryArray : [CategoryModel] = []
    var delegate : selectedCategorydelegate?
    var seletedCategoryArray : [SelectedItemsModel] = []
    
    //MARK:- View_Life_cycle
    override func viewDidLoad() {
        super.viewDidLoad()
        containerView.clipsToBounds = true
        containerView.layer.cornerRadius = 30.0
        containerView.layer.maskedCorners = [.layerMaxXMinYCorner, .layerMinXMinYCorner]
        
        self.navigationController?.setNavigationBarHidden(true, animated: true)
        navigationItem.title = "app_category".localized
        
        applyResetContainerView.btnApply.isHidden = true
        applyResetContainerView.btnReset.addTarget(self, action: #selector(applyBtnPress), for: .touchUpInside)
        
        // Do any additional setup after loading the view.
    }
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?){
        let touch = touches.first
        if touch?.view != self.containerView
        { self.dismiss(animated: true, completion: nil) }
    }
    
    //MARK:- IBAction's
    @IBAction func btnCloseAction(_ sender: Any) {
        self.dismiss(animated: true, completion: nil)
    }
    
    @objc func applyBtnPress(_ sender: Any) {
        if seletedCategoryArray.count == 0 {
            self.showAlert(message: "app_please_select_the_category".localized)
            return
        }
        delegate?.seletedCategotyItems(category: seletedCategoryArray)
        self.dismiss(animated: true, completion: nil)
    }
}

//MARK:- Tableview Methods
extension FilterCategoryVC : UITableViewDataSource,UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return categoryArray.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath) as! categoryFiltercell
        let contains = seletedCategoryArray.contains(where: {$0.seletedId == categoryArray[indexPath.row].prodcat_id})
        if contains {
            cell.checkBoxImg.image = UIImage(named: "checkbox")
            cell.checkBoxImg.tintColor = UIColor.greemTranstationColor
        } else {
            cell.checkBoxImg.image = UIImage(named: "uncheck_box")
            cell.checkBoxImg.tintColor = UIColor.lightGray
        }
        cell.categoryName.text = categoryArray[indexPath.row].prodcat_name
        cell.selectionStyle = .none
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 50
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let cell = categoryTblView.cellForRow(at: indexPath) as! categoryFiltercell
        if cell.checkBoxImg.image == UIImage(named: "uncheck_box") {
            cell.checkBoxImg.image = UIImage(named: "checkbox")
            cell.checkBoxImg.tintColor = UIColor.greemTranstationColor
            seletedCategoryArray.append(SelectedItemsModel(seletedName: categoryArray[indexPath.row].prodcat_name, seletedId: categoryArray[indexPath.row].prodcat_id ?? ""))
        }
        else {
            cell.checkBoxImg.image = UIImage(named: "uncheck_box")
            cell.checkBoxImg.tintColor = UIColor.lightGray
            for (index,brand) in seletedCategoryArray.enumerated() {
                if brand.seletedId == categoryArray[indexPath.row].prodcat_id {
                    seletedCategoryArray.remove(at: index)
                    return
                }
            }
        }
    }
}
