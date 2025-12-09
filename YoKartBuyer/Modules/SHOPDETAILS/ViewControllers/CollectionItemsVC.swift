//
//  CollectionItemsVC.swift
//  YoKartBuyer
//
//  Created by Mac on 12/9/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

class CollectionItemsVC: BaseVC {
    
    private lazy var viewModel: PostVM = {
        return PostVM()
    }()
    
    @IBOutlet weak var collectionsTableview: UITableView!
    
    //MARK:- Variables
    weak var scrolDelegate: ContainerScrollingDelegate?
    var previousContantOffset = CGPoint()
    var shopID = ""
    
     override func viewDidLoad() {
        super.viewDidLoad()
        navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
        collectionListAPI()
    }

}

//MARK:- Tableview Methods

extension CollectionItemsVC : UITableViewDataSource,UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel.shopCollectionList?.shopCollectionDetail?.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "CollectionItemCell", for: indexPath) as! CollectionItemCell
        let collectionData = viewModel.shopCollectionList?.shopCollectionDetail?[indexPath.row]
        if let url = URL(string: collectionData?.shopCollectionImage ?? "") {
            cell.bannerImage.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
            }
        cell.label.text = collectionData?.scollection_name
        cell.selectionStyle = .none
        cell.contentView.backgroundColor = .lightGrayColor
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let storyboard = AppStoryboard.ShopReview.instance
        let singleProductVC = storyboard.instantiateViewController(withIdentifier: "CollectionProductsVC") as! CollectionProductsVC
        singleProductVC.shopID = shopID
        singleProductVC.collectionName = viewModel.shopCollectionList?.shopCollectionDetail?[indexPath.row].scollection_name ?? ""
        singleProductVC.collectionId = viewModel.shopCollectionList?.shopCollectionDetail?[indexPath.row].scollection_id ?? ""
        self.navigationController?.pushViewController(singleProductVC, animated: true)
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 220
    }
    
    func scrollViewWillBeginDragging(_ scrollView: UIScrollView) {
        let isScrollingDown = scrollView.panGestureRecognizer.translation(in: scrollView.superview).y > 0
        if previousContantOffset.y <= 0 && isScrollingDown {
            scrolDelegate?.containerStartBouncingOnTop(scrollView: scrollView)
        }
    }
    
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        let diff = scrollView.contentOffset.y - previousContantOffset.y
        previousContantOffset.y = scrollView.contentOffset.y
        self.scrolDelegate?.containerScrollViewDidScroll(withHorizontalDifference: diff, scrollView: scrollView)
    }
    
}

//MARK:- API Methods

extension CollectionItemsVC {
    func collectionListAPI() {
        Utils.showLoading(forTargetVC: self)
        viewModel.shopCollectionItemsList(shopID: shopID) { (success, message, error) in
            Utils.hideLoading(forTargetVC: self)
            if error == nil{
                if success{
                    if (self.viewModel.shopCollectionList?.shopCollectionDetail?.count ?? 0) < 5 {
                        self.collectionsTableview.isScrollEnabled = false
                    }
                    if self.viewModel.shopCollectionList?.shopCollectionDetail?.count != 0 {
                        Utils.removeEmptyIndicationView(inView: self.view)
                        self.collectionsTableview.reloadData()
                    } else {
                       Utils.addEmptyIndicatorViewConstant(inView: self.view, emptyMsgeTxt: "app_no_data_found".localized, middleConstant: -175)
                    }
                } else {
                    Utils.addEmptyIndicatorViewConstant(inView: self.view, emptyMsgeTxt: "app_no_data_found".localized, middleConstant: -175)
                }
            } else {
                if error?.code == -1009{
                }
                //self.showAlert(message: error?.domain)
            }
        }
    }
}
