import UIKit
import TagListView
import RangeSeekSlider


struct SelectedItemsModel {
    var seletedName : String?
    var seletedId : String
    var isSelected: Bool?
    //var selectedParentId: String?
}

//MARK:- Protocol Delgate
protocol seltedFilterDelegate: AnyObject {
    func seltedFiltersOptions(_ filterVC: NewFilterVC, didUpdateOptionRow seletedFilter : ProductListingFilterModel, isFilterUpdated: Bool, isApplied: Bool)
    func shopSeltedFiltersOptions(_ filterVC: NewFilterVC, didUpdateOptionRow seletedFilter : ShopDetailListingFilterModel, isFilterUpdated: Bool, isApplied: Bool)

}

class FilterVC: BaseVC,TagListViewDelegate {
    
    
    @IBOutlet weak var vwBrand: UIView!
    //MARK:- IBOulets
    @IBOutlet weak var categoryView: UIView!
    @IBOutlet weak var categoryViewHeight: NSLayoutConstraint!
    @IBOutlet weak var categoryArrowImg: UIImageView!
    @IBOutlet weak var brandArrowImg: UIImageView!
    @IBOutlet private weak var categorylbl: UILabel!
    @IBOutlet private weak var brandsLbl: UILabel!
    @IBOutlet private weak var priceLbl: UILabel!
    @IBOutlet private weak var categoryTag: TagListView!
    @IBOutlet private weak var resetLbl: UILabel!
    @IBOutlet private weak var resetPriceLbl: UILabel!
    @IBOutlet private weak var brandsTag: TagListView!
    @IBOutlet private weak var rangeSlider: RangeSeekSlider!
    @IBOutlet private weak var colorCollectionView: UICollectionView!
    @IBOutlet private weak var applyBtn: MSBButton!
    @IBOutlet private weak var brandsTagviewHeight: NSLayoutConstraint!
    @IBOutlet private weak var categoryTagviewHeight: NSLayoutConstraint!
    @IBOutlet private weak var resetBtn: MSBButton!
    @IBOutlet private weak var optionTblview: UITableView!
    //@IBOutlet weak var optionTblview: SelfSizedTableView!
    
    
    //MARK:- Variables
    private var filterResponseData: GetFilterDataModel?
    
    private var newFilters : ProductListingFilterModel!
    private var initialFilter : ProductListingFilterModel!
    var resetFilters: ProductListingFilterModel!
    var appliedFilters: ProductListingFilterModel?
        
    var isSeletedResetBtn = false
    var isComingFromShopFilter = false
    var comeTo =  ""
    
    
    weak var delegate : seltedFilterDelegate?
    var shopId = 0
    
    private lazy var viewModel: PostVM = {
        return PostVM()
    }()
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        let tapGesture : UITapGestureRecognizer = UITapGestureRecognizer.init(target: self, action:
            #selector(resetSlider(tapGesture:)))
        tapGesture.delegate = self
        tapGesture.numberOfTapsRequired = 1
        resetLbl.isUserInteractionEnabled = true
        resetLbl.addGestureRecognizer(tapGesture)
        newFilters = appliedFilters ?? resetFilters
        
      
        
       // viewModel.filterResponseData?.brandsArr  = newFilters.seletedbrands
        getFilter(isFilterReset: false)
        
        vwBrand.isHidden = comeTo == "BrandList" ? true : false
        _setupNavigationView()
    }
    
    //MARK:- Setup UI
    private func _setupNavigationView(){
        optionTblview.estimatedRowHeight = UITableView.automaticDimension
        optionTblview.rowHeight = UITableView.automaticDimension
        categoryTag.delegate = self
        brandsTag.delegate = self
        categoryArrowImg.image = UIImage(named: "expand_arrow")?.imageFlippedForRightToLeftLayoutDirection()
        brandArrowImg.image = UIImage(named: "expand_arrow")?.imageFlippedForRightToLeftLayoutDirection()
        priceLbl.attributedText = "app_price".localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 15.0)!)
        resetLbl.attributedText = "app_reset".localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 15.0)!)
        resetLbl.underLine()
        
        categorylbl.attributedText = "app_category".localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 15.0)!)
        brandsLbl.attributedText = "app_brands".localized.toAttributedString().setFont(font: .appFont(.NunitoSansRegular, size: 15.0)!)
        navigationItem.title = "app_filter".localized
        navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
        applyBtn.setTitle("app_apply".localized, for: .normal)
        applyBtn.setTitleColor(UIColor.buttonTextColor, for: .normal)
        applyBtn.backgroundColor = UIColor.buttonbagroundColor
        applyBtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 17.0)
        resetBtn.titleLabel?.font = UIFont.appFont(.NunitoSansSemiBold, size: 17.0)
       // resetBtn.setTitleColor(UIColor.appThemeNavigationColor, for: .normal)
        resetBtn.backgroundColor = UIColor.buttonbagroundColor.withAlphaComponent(0.4)
        resetBtn.setTitle("app_reset".localized, for: .normal)
        
    }
    
    private func _refreshFilters(isReset : Bool) {
        addBrandsToTag(newFilters.seletedbrands)
        
        let finalIds =  newFilters.seletedbrands.map({$0.brand_id})
        for i in 0..<(viewModel.filterResponseData?.brandsArr?.count ?? 0) {
            let ids = viewModel.filterResponseData?.brandsArr?[i].brand_id ?? ""
            if finalIds.contains(ids) {
                viewModel.filterResponseData?.brandsArr?[i].isSeletedBrand = true
            }
        }
        
        addCategotyToTag(newFilters.seletedCategory)
        if isReset == false {
            _setRangeFilter()
            self.optionTblview.reloadData()
        } else {
            _resetSlider()
            self.optionTblview.reloadData {
                self.isSeletedResetBtn = false
              //  self.delegate?.seltedFiltersOptions(self, didUpdateOptionRow: self.newFilters, isFilterUpdated: true, isApplied: false)
                 self.navigationController?.popViewController(animated: true)
                
            }
        }
    }
    
    @objc func resetSlider(tapGesture:UITapGestureRecognizer) {
        _resetSlider()
    }
    
    
    
    private func _setRangeFilter(){
        guard let minumPrice = viewModel.filterResponseData?.priceArr?.minPrice  else{
            return
        }
        guard let maxPrice = viewModel.filterResponseData?.priceArr?.maxPrice else{
            return
        }
        
        if newFilters?.minPriceRange == nil {
            newFilters?.minPriceRange = minumPrice
            newFilters?.maxPriceRange = maxPrice
        }
        let minPriceRange = newFilters?.minPriceRange ?? minumPrice
        let maxPriceRange = newFilters?.maxPriceRange ?? maxPrice
        
        newFilters?.minPriceRange = minPriceRange
        newFilters?.maxPriceRange = maxPriceRange
        rangeSlider.delegate = self
        // rangeSlider.minValue = CGFloat(minumPrice.toDouble! - 1.0)
        print("Min\(minumPrice.toDouble!)")
        let doubleValue = (minumPrice.toDouble ?? 0.0)
        let str = String(format:"%.f", doubleValue)
        rangeSlider.minValue = CGFloat(str.toDouble ?? 0.0)
        
        rangeSlider.maxValue = CGFloat(maxPrice.toDouble!)
        rangeSlider.selectedMaxValue = CGFloat((appliedFilters?.maxPriceRange?.toDouble) ?? maxPrice.toDouble ?? 0.0)
        
        rangeSlider.selectedMinValue = CGFloat((appliedFilters?.minPriceRange?.toDouble) ?? minumPrice.toDouble ?? 0.0) //Experiment
        
        //rangeSlider.selectedMinValue = CGFloat(appliedFilters?.minPriceRange ?? Int(minumPrice.toDouble!))
        rangeSlider.minDistance = 1.0
        rangeSlider.maxDistance =  CGFloat(maxPrice.toDouble!)
        rangeSlider.handleColor = UIColor.appThemeNavigationColor
        rangeSlider.handleDiameter = 32.0
        rangeSlider.selectedHandleDiameterMultiplier = 1.2
        rangeSlider.numberFormatter.numberStyle = .currency
        rangeSlider.numberFormatter.locale = Locale(identifier: "en_US")
        rangeSlider.colorBetweenHandles = UIColor.appThemeNavigationColor
        rangeSlider.numberFormatter.maximumFractionDigits = 2
        let Currency = viewModel.filterResponseData?.currencySymbol
        rangeSlider.numberFormatter.positivePrefix = Currency
        rangeSlider.step = 1.0
        
    }
    
    private func _setupView() {
        if viewModel.filterResponseData?.categoriesArr?.count == 0 {
            categoryView.isHidden = true
            // categoryViewHeight.constant = 0
        }
       // delegate?.seltedFiltersOptions(self, didUpdateOptionRow: ProductListingFilterModel(), isFilterUpdated: false, isApplied: false)

    }
    
    override func viewWillLayoutSubviews() {
        super.viewWillLayoutSubviews()
        // rangeSlider.reloadInputViews()
        
    }
    
    
    private func _resetSlider() {
        //rangeSlider.removeFromSuperview()
        guard let minumPrice = viewModel.filterResponseData?.priceArr?.minPrice else{
            return
        }
        guard let maxPrice = viewModel.filterResponseData?.priceArr?.maxPrice else{
            return
        }
        
        newFilters?.minPriceRange = String(minumPrice.toDouble!)
        newFilters?.maxPriceRange = String(maxPrice.toDouble!)
//        let minPriceRange = newFilters?.minPriceRange ?? String(minumPrice.toDouble!)
//        let maxPriceRange = newFilters?.maxPriceRange ?? String(maxPrice.toDouble!)
//
//        newFilters?.minPriceRange = minPriceRange
//        newFilters?.maxPriceRange = maxPriceRange
        rangeSlider.delegate = self
        print("Min\(minumPrice.toDouble!)")
        let doubleValue = (minumPrice.toDouble ?? 0.0)
        let str = String(format:"%.f", doubleValue)
        rangeSlider.minValue = CGFloat(str.toDouble ?? 0.0)
        // rangeSlider.minValue = CGFloat(minumPrice.toDouble! - 1.0)
        rangeSlider.maxValue = CGFloat(maxPrice.toDouble!)
        
        
        rangeSlider.selectedMaxValue = CGFloat(Double(newFilters.maxPriceRange!) ?? maxPrice.toDouble ?? 0.0)
        rangeSlider.selectedMinValue = CGFloat((newFilters?.minPriceRange?.toDouble) ?? minumPrice.toDouble ?? 0.0)
        // rangeSlider.selectedMaxValue = CGFloat(newFilters?.maxPriceRange ?? String(maxPrice.toDouble!))
        
        // let rating = String(format:"%.f", Double((newFilters?.minPriceRange ?? "0.0")))
        
        // rangeSlider.selectedMinValue = CGFloat((rating.toInt)!) //Experiment
        
        //rangeSlider.selectedMinValue = CGFloat(newFilters?.minPriceRange ?? Int(minumPrice.toDouble!))
        rangeSlider.minDistance = 1.0
        rangeSlider.maxDistance =  CGFloat(maxPrice.toDouble!)
        rangeSlider.handleColor = UIColor.appThemeNavigationColor
        rangeSlider.handleDiameter = 32.0
        rangeSlider.selectedHandleDiameterMultiplier = 1.2
        rangeSlider.numberFormatter.numberStyle = .currency
        rangeSlider.colorBetweenHandles = UIColor.appThemeNavigationColor
        rangeSlider.numberFormatter.locale = Locale(identifier: "en_US")
        rangeSlider.numberFormatter.maximumFractionDigits = 2
        let Currency = viewModel.filterResponseData?.currencySymbol
        rangeSlider.numberFormatter.positivePrefix = Currency
        rangeSlider.step = 1.0
        rangeSlider.layoutSubviews()
        rangeSlider.layoutIfNeeded()
        
    }
    
    //MARK:- Change Controller Functions
    
    func selectSingleCategory() {
        let storyboard = AppStoryboard.ShowCategory.instance
        let filterVC = storyboard.instantiateViewController(withIdentifier: String.init(describing: CategoryFilterVC.self)) as! CategoryFilterVC
        filterVC.isComingfromFilterScreen = true
        filterVC.categoryDelegate = self
        filterVC.categoryArray = viewModel.filterResponseData?.categoriesArr ?? []
        self.present(filterVC, animated: true, completion: nil)
    }
    
    func selectMultipleCategory() {
        let storyboard = AppStoryboard.Filter.instance
        let filterVC = storyboard.instantiateViewController(withIdentifier: "FilterCategoryVC") as! FilterCategoryVC
        filterVC.delegate = self
        filterVC.categoryArray = viewModel.filterResponseData?.categoriesArr ?? []
        filterVC.seletedCategoryArray = newFilters.seletedCategory
        self.present(filterVC, animated: true, completion: nil)
    }
    
    @IBAction func choosecategoryBtn(_ sender: Any) {
        if isComingFromShopFilter == true {
            selectMultipleCategory()
        } else {
            selectSingleCategory()
        }
    }
    
    @IBAction func applyBtnActn(_ sender: Any) {
       // delegate?.seltedFiltersOptions(self, didUpdateOptionRow: newFilters, isFilterUpdated: true, isApplied: true)
        self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func resetBtn(_ sender: Any) {
        _resetFiler()
       
    }
    
    @IBAction func brandsBtnActn(_ sender: Any) {
        let storyboard = AppStoryboard.Filter.instance
        let filterVC = storyboard.instantiateViewController(withIdentifier: "FilterBrandsVC") as!  FilterBrandsVC
        filterVC.brandArray = viewModel.filterResponseData?.brandsArr ?? []
        filterVC.delegate = self
        self.navigationController?.present(filterVC, animated: true, completion: nil)
      //  self.navigationController?.pushViewController(filterVC, animated: true)
        
    }
    
    private func _resetFiler() {
        self.isSeletedResetBtn = true
        newFilters = resetFilters
        newFilters?.seletedbrands = []
        newFilters.seletedCategory = []
        newFilters?.otherSelectedFilters = []
        getFilter(isFilterReset: true)
    }
    
    // MARK: TagListViewDelegate
    
    func tagPressed(_ title: String, tagView: TagView, sender: TagListView) {
        print("Tag pressed: \(title), \(sender)")
        tagView.isSelected = !tagView.isSelected
    }
    
    func tagRemoveButtonPressed(_ title: String, tagView: TagView, sender: TagListView) {
        if self.brandsTag == sender {
            let index = brandsTag.tagViews.firstIndex(of: tagView)
            newFilters?.seletedbrands.remove(at: index!)
            
            let finalIds =  newFilters.seletedbrands.map({$0.brand_id})
            for i in 0..<(viewModel.filterResponseData?.brandsArr?.count ?? 0) {
                let ids = viewModel.filterResponseData?.brandsArr?[i].brand_id ?? ""
                if !finalIds.contains(ids) {
                    viewModel.filterResponseData?.brandsArr?[i].isSeletedBrand = nil
                }
            }

        } else if self.categoryTag == sender {
            let index = categoryTag.tagViews.firstIndex(of: tagView)
            newFilters?.seletedCategory.remove(at: index!)
            
        }
        sender.removeTagView(tagView)
        
    }
    
    private func addBrandsToTag(_ brands : [BrandsModel]){
        var brandsArr : [String] = []
        brandsTag.removeAllTags()
        brands.forEach { (brand) in
            let singleBrand = brand.brand_name ?? ""
            brandsArr.append(singleBrand)
        }
        brandsTag.addTags(brandsArr)
    }
    
    private func addCategotyToTag(_ category : [SelectedItemsModel]) {
        var categoryArr : [String] = []
        categoryTag.removeAllTags()
        category.forEach { (catgry) in
            let singleBrand = catgry.seletedName
            categoryArr.append(singleBrand!)
        }
        categoryTag.addTags(categoryArr)
    }
}

//MARK:- Protocol Delegate Method

extension FilterVC : selectedBrandsdelegate {
    func seletedBrands(selectedBrands: [BrandsModel]) {
        if let seelectedBrands = selectedBrands.filter({$0.isSeletedBrand == true }) as? [BrandsModel] {
            newFilters?.seletedbrands = seelectedBrands
            let selectedArray:[BrandsModel] = selectedBrands
              viewModel.filterResponseData?.brandsArr  = selectedArray
            addBrandsToTag(seelectedBrands)
        }
    }
}

extension FilterVC : selectedCategorydelegate {
    func seletedCategotyItems(category: [SelectedItemsModel]) {
        newFilters.seletedCategory = category
        addCategotyToTag(category)
    }
}

extension FilterVC : CategoryFilterVCDelegate {
    
    func categoryOption(_ cell: CategoryFilterVC, didUpdateOptionRow chooseCategoryItem: [SelectedItemsModel]) {
        if chooseCategoryItem.count > 0 {
          //  newFilters?.categoryID = chooseCategoryItem[0].seletedId.toInt
            newFilters?.seletedCategory = chooseCategoryItem
            //categorylbl.text = chooseCategoryItem[0].seletedName
        }
        addCategotyToTag(chooseCategoryItem)
        // addCategotyToTag(chooseCategoryItem)
    }
}

extension FilterVC : RangeSeekSliderDelegate {
    func rangeSeekSlider(_ slider: RangeSeekSlider, didChange minValue: CGFloat, maxValue: CGFloat) {
        if slider === rangeSlider {
            let min = "\(minValue)"
            let max = "\(maxValue)"
            newFilters?.minPriceRange = min
            newFilters?.maxPriceRange = max
            print("Standard slider updated. Min Value: \(minValue) Max Value: \(maxValue)")
        }
    }
}

//MARK:- Tableview Option Methods

extension FilterVC : UITableViewDataSource,UITableViewDelegate {
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return viewModel.filterResponseData?.options?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 1
    }
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        let cell = tableView.dequeueReusableCell(withIdentifier: "optionHeaderview") as! optionHeaderview
        cell.optionHeaderTxt.text = viewModel.filterResponseData?.options?[section].option_name
        return cell
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "optionCell", for: indexPath) as! FilterOptionTVCell
        cell.delegate = self
        if isSeletedResetBtn {
            brandsTag.removeAllTags()
            categoryTag.removeAllTags()
            cell.setupOptionUIview(optionsvalue: viewModel.filterResponseData?.options?[indexPath.section], selectedOtherFilterIDs: [], isComingFromProductDetailsPage: false)
        }else {
            cell.setupOptionUIview(optionsvalue: viewModel.filterResponseData?.options?[indexPath.section], selectedOtherFilterIDs: newFilters?.otherSelectedFilters ?? [], isComingFromProductDetailsPage: false)
        }
        cell.selectionStyle = .none
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 35
    }
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return 35
    }    
}

extension FilterVC: FilterOptionTVCellDelegate {
    func filterOption(_ cell: FilterOptionTVCell, didSelectOptionWithID optionID : Int) {
        if let index = newFilters?.otherSelectedFilters.firstIndex(of: optionID) {
            newFilters?.otherSelectedFilters.remove(at: index)
        } else {
            newFilters?.otherSelectedFilters.append(optionID)
        }
    }
}

//MARK:- API Methods //

extension FilterVC {
    func getFilter(isFilterReset : Bool){
        let brandId = newFilters.brandID ?? 0
        Utils.showLoading(forTargetVC: self)
        viewModel.getFilters(keyword: newFilters.keyword ?? "", category: newFilters?.categoryID?.toString ?? "", shop_id: shopId, featured: 0, top_products: 0, brand: "",brand_id: brandId){ (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil{
                if success{
                    self._refreshFilters(isReset: isFilterReset)
                    self._setupView()
                }
            }else{
                if error?.code == -1009{
                }
                //self.showAlert(message: error?.domain)
            }
        }
    }
}

extension UILabel{

    func underLine(){
        if let textUnwrapped = self.text{
            let underlineAttribute = [NSAttributedString.Key.underlineStyle: NSUnderlineStyle.single.rawValue]
            let underlineAttributedString = NSAttributedString(string: textUnwrapped, attributes: underlineAttribute)
            self.attributedText = underlineAttributedString
        }
    }
}
//
