//
//  CategoriesVC.swift
//  YoKartBuyer
//
//  Created by SUMIT on 28/04/25.
//  Copyright © 2025 FatBit.com. All rights reserved.
//

import UIKit

struct NewCategory {
    var name: String
    var image: UIImage!
    var isSelected = false
}

class CategoriesVC: UIViewController {
    
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var subCategoryTableView: UITableView!
    
    lazy var categoriesManger: AppCategoriesManager = {
           return AppCategoriesManager()
       }()
    weak var showHideLoaderDelegate:ShowHideLoaderDelegate?
    var selectedIndex = 0
    
    override func viewDidLoad() {
        super.viewDidLoad()
        registerTableViewCell()
        categoryListApi()
        // Do any additional setup after loading the view.
    }
    
    override func viewDidAppear(_ animated: Bool) {
        self.navigationController?.interactivePopGestureRecognizer?.isEnabled = false
    }
    
    override func viewDidLayoutSubviews() {
        if (selectedIndex - 1) > -1 {
            if let cell = self.tableView.cellForRow(at: IndexPath(row: selectedIndex - 1, section: 0)) as? NewCategoryTableCell {
                cell.mainView.clipsToBounds = true
                cell.mainView.layer.cornerRadius = 10
                cell.mainView.layer.maskedCorners = [.layerMaxXMaxYCorner]
                cell.mainView.layoutIfNeeded()
            }
        }
        if (selectedIndex + 1) < (categoriesManger.categoryResponseModel?.categoryItems?.count ?? 0) {
            if let cell = self.tableView.cellForRow(at: IndexPath(row: selectedIndex + 1, section: 0)) as? NewCategoryTableCell {
                cell.mainView.clipsToBounds = true
                cell.mainView.layer.cornerRadius = 10
                cell.mainView.layer.maskedCorners = [.layerMaxXMinYCorner]
                cell.mainView.layoutIfNeeded()
            }
        }
        tableView.sectionHeaderHeight = 0
        tableView.sectionFooterHeight = 0
        subCategoryTableView.sectionHeaderHeight = 0
        subCategoryTableView.sectionFooterHeight = 0
    }
        
    private func registerTableViewCell() {
        let nib = UINib(nibName: "NewCategoryTableCell", bundle: nil)
        tableView.register(nib, forCellReuseIdentifier: "NewCategoryTableCell")
        tableView.delegate = self
        tableView.dataSource = self
        tableView.showsVerticalScrollIndicator = false
        tableView.showsHorizontalScrollIndicator = false
        subCategoryTableView.backgroundColor = .systemGray6.withAlphaComponent(0.4)
        tableView.backgroundColor = .systemGray6.withAlphaComponent(0.4)
    }
}

extension CategoriesVC: UITableViewDelegate, UITableViewDataSource {
    
    func numberOfSections(in tableView: UITableView) -> Int {
        if tableView == self.tableView {
            return 1
        } else {
            let count = categoriesManger.categoryResponseModel?.categoryItems?[selectedIndex + 1].children?.count ?? 0
            return count + 1 // +1 for banner
        }
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if tableView == self.tableView {
            return max((categoriesManger.categoryResponseModel?.categoryItems?.count ?? 1) - 1, 0)
        } else {
            return 1
        }
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if tableView == self.tableView {
            let cell = tableView.dequeueReusableCell(withIdentifier: "NewCategoryTableCell", for: indexPath) as! NewCategoryTableCell
            let categoryListData = categoriesManger.categoryResponseModel?.categoryItems?[indexPath.row + 1] // Skip 0th index

            cell.categoryNameLbl.attributedText = categoryListData?.prodcat_name?.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansMedium, size: 11)!)
            cell.categoryNameLbl.textColor = UIColor.darkGray
            cell.categoryImage.layer.cornerRadius = 5
            cell.categoryImage.clipsToBounds = true
            if let url = URL(string: categoryListData?.icon ?? "") {
             cell.categoryImage.sd_setImage(with: url, placeholderImage: UIImage(named: "imagePlaceHolder"), options: [], progress: nil, completed: nil)
            }
            else {
                cell.categoryImage.image = UIImage.init(named: "imagePlaceHolder")
            }
            if (categoryListData?.isSelected ?? false) {
                cell.mainView.backgroundColor = .clear
                cell.selectedView.isHidden = false
                cell.selectedView.backgroundColor = .redThemeColor
                cell.imageBackView.backgroundColor = .redThemeColor.withAlphaComponent(0.15)
            }
            else {
                cell.mainView.backgroundColor = .systemGray6
                cell.selectedView.isHidden = true
                cell.imageBackView.backgroundColor = .clear
            }
            cell.contentView.backgroundColor = .clear
            cell.backgroundColor = .clear
            return cell
        } else {
            if indexPath.section == 0 {
                // Banner Cell for index 0 category
                let cell = tableView.dequeueReusableCell(withIdentifier: "BannerCell", for: indexPath) as! BannerCell
                cell.comingSoonLbl.attributedText = "app_coming_soon".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 17)!)
                cell.bannerImage.image = UserDeafultData.currentLanguage?.language_code.uppercased() == "AR" ? UIImage(named: "ComingSoonArabic") : UIImage(named: "ComingSoon")
                cell.bannerImage.layer.maskedCorners = [.layerMinXMaxYCorner]
                cell.bannerImage.layer.cornerRadius = 15
                return cell
            } else {
                let cell = tableView.dequeueReusableCell(withIdentifier: "SubCategoryTableCell", for: indexPath) as! SubCategoryTableCell
                let categoryListData = categoriesManger.categoryResponseModel?.categoryItems?[selectedIndex + 1].children?[indexPath.section - 1]
                cell.parentViewController = self
                cell.section = indexPath.section
                cell.categoryProductsData = categoryListData?.children ?? []
                cell.collectionView.reloadData()
                return cell
            }
        }
    }
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        if tableView == self.tableView {
            return CGFloat.leastNonzeroMagnitude
        }
        else {
            return section == 0 ? CGFloat.leastNonzeroMagnitude : 40
        }
    }
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        guard tableView == subCategoryTableView else { return nil }
        if section == 0 {
            return nil // No header for banner
        }
        let categoryListData = categoriesManger.categoryResponseModel?.categoryItems?[selectedIndex + 1].children?[section - 1]

        let headerView = UIView()
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.attributedText = categoryListData?.prodcat_name?.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 14)!)
        label.textColor = .black.withAlphaComponent(0.75)
        label.isUserInteractionEnabled = false
        headerView.tag = section
        headerView.isUserInteractionEnabled = true
        headerView.addSubview(label)
        let gesture = UITapGestureRecognizer(target: self, action: #selector(productListingNav))
        headerView.addGestureRecognizer(gesture)
        NSLayoutConstraint.activate([
            label.leadingAnchor.constraint(equalTo: headerView.leadingAnchor, constant: 20),
            label.trailingAnchor.constraint(equalTo: headerView.trailingAnchor, constant: -20),
            label.topAnchor.constraint(equalTo: headerView.topAnchor, constant: 8),
            label.bottomAnchor.constraint(equalTo: headerView.bottomAnchor, constant: -8)
        ])

        return headerView
    }
    
    @objc func productListingNav(sender: UITapGestureRecognizer) {
        guard let section = sender.view?.tag else { return }
        let storyboard = AppStoryboard.ShowCategory.instance
        let productListVC = storyboard.instantiateViewController(withIdentifier: "ProductListingViewController") as! ProductListingViewController
        productListVC.productListingType = .categoryList
        productListVC.listingId = categoriesManger.categoryResponseModel?.categoryItems?[selectedIndex + 1].children?[section - 1].prodcat_id ?? ""
        productListVC.navigationTitle = categoriesManger.categoryResponseModel?.categoryItems?[selectedIndex + 1].children?[section - 1].prodcat_name ?? ""
        Utils.topViewController()?.navigationController?.pushViewController(productListVC, animated: true)

    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if tableView == self.tableView {
            return UITableView.automaticDimension
        } else {
            if indexPath.section == 0 {
                return 90 // Banner height
            } else {
                let categoryCount = 1 + (categoriesManger.categoryResponseModel?.categoryItems?[selectedIndex + 1].children?[indexPath.section - 1].children?.count ?? 0)
                guard categoryCount > 0 else {
                    return .leastNonzeroMagnitude
                }
                let rowHeight: CGFloat = ((UIScreen.main.bounds.width - 160)/3) + 40
                let itemsPerRow = 3
                let numberOfRows = ceil(Double(categoryCount) / Double(itemsPerRow))
                return (CGFloat(numberOfRows) * rowHeight) + CGFloat(30)
            }
        }
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if tableView == self.tableView {
            changeSelectedIndexView(index: indexPath.row)
        }
        else {
            if indexPath.section == 0 {
                let storyboard = AppStoryboard.ShowCategory.instance
                let productListVC = storyboard.instantiateViewController(withIdentifier: "ProductListingViewController") as! ProductListingViewController
                productListVC.productListingType = .categoryList
                productListVC.listingId = categoriesManger.categoryResponseModel?.categoryItems?[indexPath.row].prodcat_id ?? ""
                productListVC.navigationTitle = categoriesManger.categoryResponseModel?.categoryItems?[indexPath.row].prodcat_name ?? ""
                self.navigationController?.pushViewController(productListVC, animated: true)
            }
        }
    }
    
    func changeSelectedIndexView(index: Int) {
        for (index,_) in (categoriesManger.categoryResponseModel?.categoryItems ?? []).enumerated() {
            categoriesManger.categoryResponseModel?.categoryItems?[index].isSelected = false
            if let cell = self.tableView.cellForRow(at: IndexPath(row: index, section: 0)) as? NewCategoryTableCell {
                cell.mainView.layer.cornerRadius = 0
                cell.mainView.layoutIfNeeded()
                cell.mainView.layoutSubviews()
            }
        }
        selectedIndex = index
        categoriesManger.categoryResponseModel?.categoryItems?[index + 1].isSelected = true
        tableView.reloadData()
        subCategoryTableView.reloadData()
        self.viewDidLayoutSubviews()
        tableView.scrollToRow(at: IndexPath(row: index, section: 0), at: .middle, animated: true)

    }
}

//MARK: API Call
extension CategoriesVC {
    func categoryListApi(){
        self.showHideLoaderDelegate?.showHideLoader(isloading: true, message: nil)
        categoriesManger.getCategoryList(parentId: 0){ (success, message, error) in
            self.showHideLoaderDelegate?.showHideLoader(isloading: false, message: nil)
            if error == nil{
                if success{
                    self.changeSelectedIndexView(index: 0)
                } else {
                    self.showHideLoaderDelegate?.showHideLoader(isloading: false, message: "app_no_data_found".localized)
                }
            }else{
                if error?.code == -1009{
                }
            }
        }
    }
}


class BannerCell : UITableViewCell {
    @IBOutlet weak var bannerImage: UIImageView!
    @IBOutlet weak var comingSoonLbl: UILabel!
}


class SubCategoryTableCell: UITableViewCell {
    
    @IBOutlet weak var collectionView: UICollectionView!
    
    //MARK: variables
    var categoryProductsData = [CategoryData]()
    weak var parentViewController: CategoriesVC?
    var section = 0
    
    override func awakeFromNib() {
        super.awakeFromNib()
        self.backgroundColor = .clear
        self.contentView.backgroundColor = .clear
        registerCell()
        initialSetup()
    }
    
    private func initialSetup() {
        collectionView.backgroundColor = .clear
        
        self.collectionView.delegate = self
        self.collectionView.dataSource = self
        let collectionViewLayout = UICollectionViewFlowLayout()
        collectionViewLayout.scrollDirection = .vertical
        self.collectionView.collectionViewLayout = collectionViewLayout
    }
    
    private func registerCell() {
        let categoryProductNib = UINib(nibName: "CategoryProductCell", bundle: nil)
        collectionView.register(categoryProductNib, forCellWithReuseIdentifier: "CategoryProductCell")
    }
}

extension SubCategoryTableCell: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return categoryProductsData.count + 1
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell =  collectionView.dequeueReusableCell(withReuseIdentifier: "CategoryProductCell", for: indexPath) as! CategoryProductCell
        
        cell.productImage.image = nil
        if indexPath.row == 0 {
            cell.productLbl.attributedText = "app_view_all".localized.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 11)!)
            cell.productLbl.textColor = .black.withAlphaComponent(0.6)
            DispatchQueue.main.async { 
                cell.productImage.layer.cornerRadius = cell.productImage.frame.height/2
                cell.productImage.clipsToBounds = true
                DispatchQueue.main.async {
                    cell.productImage.layer.cornerRadius = cell.productImage.frame.height/2
                    cell.productImage.clipsToBounds = true
                }
//                if let productImage = parentViewController?.categoriesManger.categoryResponseModel?.categoryItems?[(parentViewController?.selectedIndex ?? 0) + 1].children?[section - 1].icon , let url = URL(string: productImage) {
//                    cell.productImage.sd_setImage(with: url, placeholderImage: UIImage(named: "imagePlaceHolder"), options: [], progress: nil, completed: nil)
//                }
                cell.productImage.image = UIImage(named: "view_all_icon")
            }
        }
        else {
            let product = categoryProductsData[indexPath.row - 1]
            cell.productLbl.attributedText = product.prodcat_name?.toAttributedString().setFont(font: UIFont.appFont(.NunitoSansSemiBold, size: 11)!)
            cell.productLbl.textColor = .black.withAlphaComponent(0.6)
            DispatchQueue.main.async {
                cell.productImage.layer.cornerRadius = cell.productImage.frame.height/2
                cell.productImage.clipsToBounds = true
            }
            if let url = URL(string: product.icon ?? "") {
                cell.productImage.sd_setImage(with: url, placeholderImage: UIImage(named: "imagePlaceHolder"), options: [], progress: nil, completed: nil)
            }
        }
        cell.layoutIfNeeded()
        cell.layoutSubviews()
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let storyboard = AppStoryboard.ShowCategory.instance
        let productListVC = storyboard.instantiateViewController(withIdentifier: "ProductListingViewController") as! ProductListingViewController
        productListVC.productListingType = .categoryList

        if indexPath.row == 0 {
            // View All tapped
            productListVC.listingId = parentViewController?.categoriesManger.categoryResponseModel?.categoryItems?[(parentViewController?.selectedIndex ?? 0) + 1].children?[section - 1].prodcat_id ?? ""
            productListVC.navigationTitle = parentViewController?.categoriesManger.categoryResponseModel?.categoryItems?[(parentViewController?.selectedIndex ?? 0) + 1].children?[section - 1].prodcat_name ?? ""
        } else {
            // Normal subcategory item
            let product = categoryProductsData[indexPath.row - 1]
            productListVC.listingId = product.prodcat_id ?? ""
            productListVC.navigationTitle = product.prodcat_name ?? ""
        }

        Utils.topViewController()?.navigationController?.pushViewController(productListVC, animated: true)
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumInteritemSpacingForSectionAt section: Int) -> CGFloat {
        return 0
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        return 0
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: ((UIScreen.main.bounds.width - 160)/3), height: ((UIScreen.main.bounds.width - 160)/3) + 40)
    }
}
