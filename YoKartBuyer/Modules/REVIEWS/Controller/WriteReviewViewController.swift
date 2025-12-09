import Foundation
import UIKit
import Moya
import DKImagePickerController
import Photos

class WriteReviewViewController: BaseVC {
    
    // Mark:- IBOutlet's
    @IBOutlet private weak var tableview: UITableView!
    @IBOutlet private weak var applyResetContainerView: ApplyResetButtonView!
    @IBOutlet weak var headerView: NavigationHeaderView!
    let placeHolderText = "app_description".localized
    var selectedImagesArr : [UIImage] = []
    var arrayOfImages = [UIImage]()
    lazy var viewModel : WriteReviewViewModel = {
        return WriteReviewViewModel(withDelegate: self,delegateVC: self)
    }()
    
    var reviewReqModel = WriteReviewReqModel()
    var reviewRatingModel : ReviewRatingModel?
    var orderId: String?
    var productRating: String?
    
    // Mark:- View_Life_Cycle's
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        viewModel.addFieldsForSignupForm()
        self.tableview.reloadData()
    }
    
    // Mark:- General_Method's
    private func setupUI() {
        self.setupHeaderView()
        tableview.delegate = self
        tableview.dataSource = self
        tableview.tableFooterView = UIView()
        tableview.estimatedRowHeight = 44.0
        tableview.register(AddReviewDescriptionCell.nib, forCellReuseIdentifier: AddReviewDescriptionCell.identifier)
        tableview.register(AgreeReviewTerms.nib, forCellReuseIdentifier: AgreeReviewTerms.identifier)
        tableview.register(AddReviewCell.nib, forCellReuseIdentifier: AddReviewCell.identifier)
        tableview.register(AddImagesTableCell.nib, forCellReuseIdentifier: AddImagesTableCell.identifier)
        applyResetContainerView.btnApply.setTitle("app_next".localized, for: .normal)
        applyResetContainerView.btnReset.setTitle("app_cancel".localized, for: .normal)
        applyResetContainerView.btnApply.addTarget(self, action: #selector(btnApplyAction), for: .touchUpInside)
        applyResetContainerView.btnReset.addTarget(self, action: #selector(btnResetAction), for: .touchUpInside)
        
        viewModel.manager.writeReviewReqModel = self.reviewReqModel
        self.viewModel.updateAgreeToTerms(0)
    }
    override func viewWillAppear(_ animated: Bool) {
        Utils.hideLoading()
        self.navigationController?.setNavigationBarHidden(true, animated: animated)
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        navigationController?.setNavigationBarHidden(true, animated: animated)
    }
    
    func setupHeaderView(){
        headerView.delegate = self
        headerView.setTitleHeader(title: "app_write_a_review")
    }
    
    private func openSellerRatingView() {
        let storyboard = AppStoryboard.OrderDetails.instance
        let reviewVC = storyboard.instantiateViewController(withIdentifier: String.init(describing: ProductReviewsViewController.self)) as!  ProductReviewsViewController
        reviewVC.reviewRatingModel = self.reviewRatingModel
        reviewVC.reviewReqModel = self.viewModel.manager.writeReviewReqModel
        reviewVC.reviewType = .seller
        reviewVC.hidesBottomBarWhenPushed = true
        self.navigationController?.pushViewController(reviewVC, animated: true)
    }
    
    //MARK:- IBAction's
    @objc func btnApplyAction(_ sender: UIButton) {
    
        if viewModel.tryValidateSignupForm() {
            viewModel.manager.writeReviewReqModel.orderId = orderId?.toInt
          //  viewModel.manager.writeReviewReqModel.productRating = RatingReqModel(id: self.reviewRatingModel?.deliveryRating?.id?.toString ?? "", rating: productRating?.toInt ?? 0)
            
            if isSellerRatingEnabled {
                openSellerRatingView()
            } else {
                viewModel.submitReviewForm()
            }
        }
        
     }
    
    @objc func btnResetAction(_ sender: UIButton) {
//        if isSellerRatingEnabled {
//            openSellerRatingView()
//        }
        self.navigationController?.popViewController(animated: true)
     }
    
    func formDidGetError() {
        self.tableview.reloadData()
    }
    
    @objc func btnTermsSelected(_ sender: UIButton) {
        sender.isSelected = !sender.isSelected
        let selectedImage = sender.isSelected ? UIImage(named: "checkbox") : UIImage(named: "uncheck_box")
        sender.setImage(selectedImage?.withTintColor(.buttonbagroundColor), for: .normal)
        sender.tintColor = .buttonbagroundColor
        let isAgree = sender.isSelected ? 1 : 0
        self.viewModel.updateAgreeToTerms(isAgree)
    }
}

// Mark:- UITableViewDelegate's
extension WriteReviewViewController: UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, heightForFooterInSection section: Int) -> CGFloat {
        if section == WriteReviewSectionType.addImages.rawValue {
            return 10.0
        }
        return 0.0
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if indexPath.section == WriteReviewSectionType.writeReview.rawValue  {
            if indexPath.row == WriteFields.title.rawValue {
                return 80.0 // Default height for textField
            }
            if indexPath.row == WriteFields.descripion.rawValue  {
               if let cell = tableView.cellForRow(at: indexPath) as? AddReviewDescriptionCell {
    
                    return cell.txtViewMessage.contentSize.height + 40 // Custom height for description cell
                }
            }
            return UITableView.automaticDimension // Height based on cell size
        } else {
            return UITableView.automaticDimension // Height based on cell size
        }
    }
}
// Mark:- UITableViewDataSource's
extension WriteReviewViewController: UITableViewDataSource {
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return WriteReviewSectionType.allCases.count
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        var count = 1
        if section == WriteReviewSectionType.writeReview.rawValue {
            count = WriteFields.allCases.count
        }
        return count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
       
      
        let selectedSection = WriteReviewSectionType.init(rawValue: indexPath.section)
        switch selectedSection {
        case .addImages:
            guard let cell = tableview.dequeueReusableCell(withIdentifier: AddImagesTableCell.identifier, for: indexPath) as? AddImagesTableCell else { return UITableViewCell() }
            cell.selectionStyle = .none
            cell.delegate = self
            cell.imagesModel = self.selectedImagesArr
            return cell
            
        default:
            let selectedRow = WriteFields.init(rawValue: indexPath.row)
            switch selectedRow {
            case .title:
                guard let cell = tableview.dequeueReusableCell(withIdentifier: AddReviewCell.identifier, for: indexPath) as? AddReviewCell else { return UITableViewCell() }
                cell.txtFld.delegate = self
                if let reviewTitle = viewModel.manager.writeReviewReqModel.title?.emptyIsNIL {
                    cell.txtFld.text = reviewTitle
                } else {
                    cell.txtFld.label.text = WriteFields(rawValue: indexPath.row)?.title
                }
                let cellVM = viewModel.writeFieldType[indexPath.row]
                cell.setCellData(withCellViewModel: cellVM)
                return cell
                
            case .descripion:
                guard let cell = tableview.dequeueReusableCell(withIdentifier: AddReviewDescriptionCell.identifier, for: indexPath) as? AddReviewDescriptionCell else { return UITableViewCell() }
                cell.txtViewMessage.delegate = self
                cell.txtViewMessage.isScrollEnabled = false
                if let description = viewModel.manager.writeReviewReqModel.descriptionn?.emptyIsNIL {
                    cell.txtViewMessage.text = description
                } else {
                    cell.txtViewMessage.text = WriteFields(rawValue: indexPath.row)?.title
                }
                cell.txtViewMessage.delegate = self
                let cellVM = viewModel.writeFieldType[indexPath.row]
                cell.setCellData(withCellViewModel: cellVM)
                return cell
                
            case .termsAndConditions:
                guard let cell = tableview.dequeueReusableCell(withIdentifier: AgreeReviewTerms.identifier, for: indexPath) as? AgreeReviewTerms else { return UITableViewCell() }
                cell.btnTermsCheckmark.addTarget(self, action: #selector(btnTermsSelected), for: .touchUpInside)
                return cell
                
            default:
                return UITableViewCell()
            }
        }
    }
   
}

extension WriteReviewViewController: AddImagesTableCellDelegate {
    
    func getAssetThumbnail(assets: [DKAsset]) -> [UIImage] {
         
          for asset in assets {
              let manager = PHImageManager.default()
              let option = PHImageRequestOptions()
              var image = UIImage()
              option.isSynchronous = true
            manager.requestImage(for: asset.originalAsset ?? PHAsset(), targetSize: CGSize(width: 500, height: 700), contentMode: .aspectFit, options: option, resultHandler: {(result, info)->Void in
                  image = result!
                
                if self.arrayOfImages.count < 8 {
                    self.arrayOfImages.append(image)
                    
                } else {
                    self.showAlert(message: "app_you_cannot_add_more_than_images".localized)
                }
               
              })
          }
          return arrayOfImages
      }
    
    func removeImages(index: Int) {
        self.selectedImagesArr.remove(at: index)
        self.arrayOfImages.remove(at: index)
        tableview.beginUpdates()
        tableview.endUpdates()
    }
    
    func addProductImages() {
        if selectedImagesArr.count < 8{
            let pickerController = DKImagePickerController()
            pickerController.assetType = .allPhotos
            pickerController.maxSelectableCount = 8 // As per max count limit set on web
            //pickerController.modalPresentationStyle = .overFullScreen
            pickerController.didSelectAssets = { (assets: [DKAsset]) in
                self.selectedImagesArr = self.getAssetThumbnail(assets: assets)
                self.viewModel.manager.writeReviewReqModel.productImages = self.selectedImagesArr
                self.tableview.reloadSections(IndexSet(integer: WriteReviewSectionType.addImages.rawValue), with: .automatic)
            }
            self.present(pickerController, animated: true) {}
        } else {
            
            //You can add only 8 images
            showAlert(message: "app_you_cannot_add_more_than_images".localized)
        }
        
        
    }
}

extension WriteReviewViewController: WriteReviewViewModelDelegate {
    func writeReview(_ viewModel: WriteReviewViewModel, didSentRequestSuccessfully message: String) {
        Utils.hideLoading()
        self.showAlert(message: message, title: "", otherButtons: nil, cancelTitle: "app_Ok".localized, cancelAction: { (Action) in
            self.navigationController?.popToRootViewController(animated: true)
        })
    }
    
    func writeReview(_ viewModel: WriteReviewViewModel, didGetErrorWithMessage error: YKApiError) {
        Utils.hideLoading()
        self.showAlert(message: error.localizedDescription)
    }
}

extension WriteReviewViewController: UITextFieldDelegate {
    
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        
        self.viewModel.manager.writeReviewReqModel.title = textField.text
       
        return true
    }
    
    func textFieldDidEndEditing(_ textField: UITextField) {
        self.viewModel.manager.writeReviewReqModel.title = textField.text
        
    }
}

extension WriteReviewViewController : UITextViewDelegate {
    
    func textViewDidChange(_ textView: UITextView) {
        UIView.setAnimationsEnabled(false)
        textView.sizeToFit()
        tableview.beginUpdates()
        tableview.endUpdates()
     //   tableview.reloadData()
        
        let section = WriteReviewSectionType.writeReview.rawValue
        let row = WriteFields.descripion.rawValue
        let indexPath = IndexPath(row: row, section: section)
        let cell: AddReviewDescriptionCell = self.tableview.cellForRow(at: indexPath) as! AddReviewDescriptionCell
        
        if cell.txtViewMessage.text != nil {
            cell.txtViewAlertLbl.isHidden = true
        } else {
            cell.txtViewAlertLbl.isHidden = false
        }
        UIView.setAnimationsEnabled(true)
    }
    
    func textViewDidBeginEditing(_ textView: UITextView) {
        textView.layer.borderColor = appThreamColor.cgColor
        if textView.text == placeHolderText {
            textView.text = ""
            textView.textColor = appThreamColor
        }
    }
    
    func textView(_ textView: UITextView, shouldChangeTextIn range: NSRange, replacementText text: String) -> Bool {
        if textView.text == placeHolderText {
            textView.text = ""
            textView.textColor = appThreamColor
            textView.layer.borderColor = appThreamColor.cgColor
        }
        
        let section = WriteReviewSectionType.writeReview.rawValue
        let row = WriteFields.descripion.rawValue
        let indexPath = IndexPath(row: row, section: section)
        let cell: AddReviewDescriptionCell = self.tableview.cellForRow(at: indexPath) as! AddReviewDescriptionCell
        
        if cell.txtViewMessage.text == "" {
            cell.txtViewAlertLbl.isHidden = false
        }
        viewModel.manager.writeReviewReqModel.descriptionn = textView.text
        return true
    }
    
    func textViewDidEndEditing(_ textView: UITextView) {
        textView.layer.borderColor = UIColor.gray.cgColor
        if textView.text.isEmpty {
            textView.text = placeHolderText
            textView.textColor = UIColor.darkGray
        }
    }
}



extension WriteReviewViewController: NavigationHeaderViewDelegate {
    func didTapOnBackButton() {
        self.navigationController?.popViewController(animated: true)
    }
}
