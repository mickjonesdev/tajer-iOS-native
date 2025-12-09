import Foundation
import UIKit

//MARK:- Protocol Delgate
protocol FilterOptionDelegate: class {
    func seltedFiltersOptions(_ filterVC: FilterOptionsVC, didUpdateOptionRow seletedFilter : ProductListingFilterModel, isFitlerReset: Bool)
}

class FilterOptionsVC: BaseVC {
    
    //MARK:- IBOulets
    @IBOutlet weak var applyResetContainerView: ApplyResetButtonView!
    @IBOutlet private weak var optionTblview: UITableView!
    @IBOutlet private weak var containerView: MSBView!
    
    //MARK:- Variables
    var options: [Values] = []
    weak var delegate : FilterOptionDelegate?
    var appliedFilters = ProductListingFilterModel()
    var localAppliedFilters = ProductListingFilterModel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        _setupNavigationView()
    }
    
    //MARK:- Setup UI
    private func _setupNavigationView(){
        
        containerView.clipsToBounds = true
        containerView.layer.cornerRadius = 30.0
        containerView.layer.maskedCorners = [.layerMaxXMinYCorner, .layerMinXMinYCorner]
        
        self.navigationController?.setNavigationBarHidden(true, animated: true)
        optionTblview.estimatedRowHeight = UITableView.automaticDimension
        optionTblview.rowHeight = UITableView.automaticDimension
        optionTblview.delegate = self
        optionTblview.dataSource = self
        optionTblview.register(FilterSortByCel.nib, forCellReuseIdentifier: FilterSortByCel.identifier)
        applyResetContainerView.btnApply.addTarget(self, action: #selector(applyBtnActn), for: .touchUpInside)
        applyResetContainerView.btnReset.addTarget(self, action: #selector(resetBtn), for: .touchUpInside)
        
        self.localAppliedFilters = appliedFilters
    }
    
    //MARK:- General Method's
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?){
        let touch = touches.first
        if touch?.view != self.containerView
        { self.dismiss(animated: true, completion: nil) }
    }
    
    //MARK:- IBaction's
    @objc func applyBtnActn(_ sender: Any) {
        self.appliedFilters = localAppliedFilters
        delegate?.seltedFiltersOptions(self, didUpdateOptionRow: appliedFilters, isFitlerReset: false)
        self.dismiss(animated: true, completion: nil)
    }
    
    @objc func resetBtn(_ sender: Any) {
        var indexes : [Int] = []
        for option in options {
            if let optinID = option.optionvalue_id?.toInt {
                if localAppliedFilters.otherSelectedFilters.contains(optinID) {
                    guard let index = localAppliedFilters.otherSelectedFilters.firstIndex(of: optinID) else { return }
                    indexes.append(index)
                }
            }
        }
        appliedFilters.otherSelectedFilters.remove(at: indexes)
        delegate?.seltedFiltersOptions(self, didUpdateOptionRow: appliedFilters, isFitlerReset: true)
        self.optionTblview.reloadData()
        self.dismiss(animated: true, completion: nil)
    }
    
    @IBAction func btnCloseAction(_ sender: UIButton) {
        self.dismiss(animated: true, completion: nil)
    }    
}

//MARK:- Tableview Option Methods
extension FilterOptionsVC : UITableViewDataSource,UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return options.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: FilterSortByCel.identifier, for: indexPath) as! FilterSortByCel
        cell.lblTitle.text = options[indexPath.row].optionvalue_name ?? ""
        if let optionId  = options[indexPath.row].optionvalue_id?.toInt {
            if let _ = localAppliedFilters.otherSelectedFilters.first(where: {$0 == optionId}) {
                cell.btnIsSelected.setImage(UIImage(named: "checkbox"), for: .normal)
                
            } else {
                cell.btnIsSelected.setImage(UIImage(named: "uncheck_box"), for: .normal)
            }
        }
        if let colorCode = options[indexPath.row].optionvalue_color_code?.emptyIsNIL {
            cell.lblColor.isHidden = false
            cell.lblColor.layer.borderWidth = 0.5
            cell.lblColor.layer.borderColor = UIColor.userAunteticationPageColor.cgColor
            cell.lblColor.backgroundColor = hexStringToUIColor(hex: colorCode)
        }else {
            cell.lblColor.isHidden = true
        }
        
        cell.selectionStyle = .none
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 50
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
        if let optionId = options[indexPath.row].optionvalue_id?.toInt {
            if let index = localAppliedFilters.otherSelectedFilters.firstIndex(where: {$0 == optionId }) {
                localAppliedFilters.otherSelectedFilters.remove(at: index)
                
            } else {
                localAppliedFilters.otherSelectedFilters.append(optionId)
            }
        }
        optionTblview.reloadData()
    }
}


