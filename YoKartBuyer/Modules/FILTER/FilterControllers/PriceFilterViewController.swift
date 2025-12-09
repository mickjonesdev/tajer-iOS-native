import Foundation
import UIKit
import RangeSeekSlider

protocol PriceFilterViewControllerDelegate: NSObject {
    func selectedPrice(minPrice: String, maxPrice: String, isFilterApplied:Bool)
}

class PriceFilterViewController: BaseVC {
    
    // MArk: - IBOutlet's
    @IBOutlet weak var rangeSlider: RangeSeekSlider!
    @IBOutlet weak var txtFldMinPrice: UITextField!
    @IBOutlet weak var txtFldMaxPrice: UITextField!
    @IBOutlet weak var applyResetContainerView: ApplyResetButtonView!
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var containerView: MSBView!
    
    weak var delegate: PriceFilterViewControllerDelegate?
    var selectedPrice: CGFloat = 0.0
    var filterResponseData : GetFilterDataModel?
    var appliedFilters: ProductListingFilterModel?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?){
        let touch = touches.first
        if touch?.view != self.containerView
        { self.dismiss(animated: true, completion: nil) }
    }
    
    //MArk:- General Methods
    private func setupUI() {
        rangeSlider.delegate = self
        containerView.clipsToBounds = true
        containerView.layer.cornerRadius = 30.0
        containerView.layer.maskedCorners = [.layerMaxXMinYCorner, .layerMinXMinYCorner]
        
        lblTitle.attributedText = "app_price_range".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansBold, size: 14)!).addForgroundColor(.black)
        applyResetContainerView.btnApply.addTarget(self, action: #selector(btnApplyAction), for: .touchUpInside)
        applyResetContainerView.btnReset.addTarget(self, action: #selector(btnResetAction), for: .touchUpInside)
        
        // TEXTFIELD SETUP
        setupTextField(txtFld: txtFldMinPrice, price: minPrice())
        setupTextField(txtFld: txtFldMaxPrice, price: maxPrice())
        setSlider()
    }
    
    private func setupTextField(txtFld: UITextField, price: String) {
        txtFld.delegate = self
        txtFld.textColor = .userAunteticationPageColor
        txtFld.font = UIFont.appFont(.NunitoSansRegular, size: 14.0)
        txtFld.placeholder = "\(filterResponseData?.currencySymbol ?? "") \(price)"
        txtFld.addTarget(self, action: #selector(self.textFieldDidChange(_:)), for: UIControl.Event.editingChanged)
        txtFld.keyboardToolbar.doneBarButton.setTarget(self, action: #selector(doneButtonClicked(_ :)))
    }
    
    func minPrice() -> String {
        if let price = filterResponseData?.filters?.first(where: {$0.type == .price})?.priceArr?.first?.minPrice?.emptyIsNIL {
            return price
        } else {
            return filterResponseData?.priceArr?.minPrice ?? ""
        }
    }
    
    func maxPrice() -> String {
        if let price = filterResponseData?.filters?.first(where: {$0.type == .price})?.priceArr?.first?.maxPrice?.emptyIsNIL {
            return price
        } else {
            return filterResponseData?.priceArr?.maxPrice ?? ""
        }
    }
    
    @objc private func doneButtonClicked(_ sender: UITextField) {
        if sender == txtFldMinPrice {
            if let price = filterResponseData?.filters?.first(where: {$0.type == .price})?.priceArr?.first?.minPrice?.emptyIsNIL {
                if CGFloat(price.toFloat ?? 0.0) <= selectedPrice {
                    self.setSlider(minimumPrice: selectedPrice)
                } else {
                    self.showToast(withMessage:"Selected price is out of range")
                }
            } else {
                if CGFloat(filterResponseData?.priceArr?.minPrice?.toFloat ?? 0.0) <= selectedPrice {
                    self.setSlider(minimumPrice: selectedPrice)
                } else {
                    self.showToast(withMessage:"Selected price is out of range")
                }
            }
            
        } else if sender == txtFldMaxPrice {
            if let price = filterResponseData?.filters?.first(where: {$0.type == .price})?.priceArr?.first?.maxPrice?.emptyIsNIL {
                if CGFloat(price.toFloat ?? 0.0) >= selectedPrice {
                    self.setSlider(maximumPrice: selectedPrice)
                } else {
                    self.showToast(withMessage:"Selected price is out of range")
                }
            } else {
               if CGFloat(filterResponseData?.priceArr?.maxPrice?.toFloat ?? 0.0) >= selectedPrice {
                    self.setSlider(maximumPrice: selectedPrice)
                } else {
                    self.showToast(withMessage: "Selected price is out of range")
                }
            }
        }
    }
    
    private func setSlider(resetFilter: Bool? = false, minimumPrice:CGFloat? = nil, maximumPrice:CGFloat? = nil) {
        var minumPrice = ""
        var maxPrice = ""

        if let minPrice = filterResponseData?.priceArr?.minPrice {
            minumPrice = minPrice
        }else {
            minumPrice = filterResponseData?.filters?.first(where: {$0.type == .price})?.priceArr?.first?.minPrice ?? ""
        }

        if let maxxPrice = filterResponseData?.priceArr?.maxPrice {
            maxPrice = maxxPrice
        }else {
            maxPrice = filterResponseData?.filters?.first(where: {$0.type == .price})?.priceArr?.first?.maxPrice ?? ""
        }
        
        rangeSlider.delegate = self
        rangeSlider.minValue = CGFloat(minumPrice.toDouble!)
        rangeSlider.maxValue = CGFloat(maxPrice.toDouble!)
        if resetFilter == true{
            rangeSlider.selectedMaxValue = CGFloat(maxPrice.toDouble!)
            rangeSlider.selectedMinValue = CGFloat(minumPrice.toDouble!)
        } else {
            if minimumPrice != nil {
                rangeSlider.selectedMinValue = CGFloat(minimumPrice ?? 0.0)
            } else if  maximumPrice != nil {
                rangeSlider.selectedMaxValue = CGFloat(maximumPrice ?? 0.0)
            } else {
                rangeSlider.selectedMaxValue = CGFloat((appliedFilters?.maxPriceRange?.toDouble) ?? maxPrice.toDouble ?? 0.0)
                rangeSlider.selectedMinValue = CGFloat((appliedFilters?.minPriceRange?.toDouble) ?? minumPrice.toDouble ?? 0.0)
            }
        }
        
        txtFldMinPrice.text = "\(filterResponseData?.currencySymbol ?? "")\(rangeSlider.selectedMinValue)"
        txtFldMaxPrice.text = "\(filterResponseData?.currencySymbol ?? "")\(rangeSlider.selectedMaxValue)" // UPDATE VALUE IN TEXTFIELDS
        
        rangeSlider.minDistance = 1.0
        rangeSlider.maxDistance =  CGFloat(maxPrice.toDouble!)
        rangeSlider.handleColor = UIColor.appThemeNavigationColor
        rangeSlider.handleDiameter = 32.0
        rangeSlider.selectedHandleDiameterMultiplier = 1.2
        rangeSlider.numberFormatter.numberStyle = .currency
        rangeSlider.colorBetweenHandles = UIColor.appThemeNavigationColor
        rangeSlider.numberFormatter.locale = Locale(identifier: "en_US")
        rangeSlider.numberFormatter.maximumFractionDigits = 2
        let Currency = filterResponseData?.currencySymbol
        rangeSlider.numberFormatter.positivePrefix = Currency
        rangeSlider.step = 1.0
        rangeSlider.layoutSubviews()
        rangeSlider.layoutIfNeeded()
    }
    
    //MArk:- IBAction's
    @objc func btnResetAction(_ sender: UIButton) {
        self.setSlider(resetFilter: true)
        self.delegate?.selectedPrice(minPrice: "", maxPrice: "", isFilterApplied: false)
        self.dismiss(animated: true, completion: nil)
    }
    
    @objc func btnApplyAction(_ sender: UIButton) {
        self.delegate?.selectedPrice(minPrice: rangeSlider.selectedMinValue.description, maxPrice: rangeSlider.selectedMaxValue.description, isFilterApplied: true)
        self.dismiss(animated: true, completion: nil)
    }
    
    @IBAction func btnClose(_ sender: UIButton) {
        self.dismiss(animated: true, completion: nil)
    }
}

extension PriceFilterViewController : RangeSeekSliderDelegate {
    func rangeSeekSlider(_ slider: RangeSeekSlider, didChange minValue: CGFloat, maxValue: CGFloat) {
        if slider === rangeSlider {
            print("Standard slider updated. Min Value: \(minValue) Max Value: \(maxValue)")
            self.txtFldMinPrice.text = "\(filterResponseData?.currencySymbol ?? "")\(minValue)"
            self.txtFldMaxPrice.text = "\(filterResponseData?.currencySymbol ?? "")\(maxValue)"
        }
    }
}

extension PriceFilterViewController : UITextFieldDelegate {
    
    func textFieldDidBeginEditing(_ textField: UITextField) {
        let currencySymbol = filterResponseData?.currencySymbol ?? ""
        textField.text = currencySymbol
    }
    
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        guard let oldText = textField.text, let r = Range(range, in: oldText) else {
            return true
        }
        let newText = oldText.replacingCharacters(in: r, with: string)
        let numberOfDots = newText.components(separatedBy: ".").count - 1

        let numberOfDecimalDigits: Int
        if let dotIndex = newText.firstIndex(of: ".") {
            numberOfDecimalDigits = newText.distance(from: dotIndex, to: newText.endIndex) - 1
        } else {
            numberOfDecimalDigits = 0
        }

        return numberOfDots <= 1 && numberOfDecimalDigits <= 2
    }
    
    private func updateTextField(txtFld: UITextField) {
        let currencySymbol = filterResponseData?.currencySymbol ?? ""
        let text = txtFld.text?.replacingOccurrences(of: currencySymbol, with: "")
        self.selectedPrice = CGFloat(text?.toFloat ?? 0.0)
        txtFld.text = "\(currencySymbol)\(text ?? "")"
    }
    
    func textFieldDidEndEditing(_ textField: UITextField) {
        let currencySymbol = filterResponseData?.currencySymbol ?? ""
        if textField.text != "" {
            updateTextField(txtFld:textField)
            self.doneButtonClicked(textField)
        } else {
            textField.placeholder = "\(currencySymbol)\(0.0)"
        }
    }
    
    @objc func textFieldDidChange(_ textField: UITextField) {
        updateTextField(txtFld:textField)
    }
}
