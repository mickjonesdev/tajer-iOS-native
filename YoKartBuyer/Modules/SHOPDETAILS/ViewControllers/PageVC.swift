//
//  PageVC.swift
//  YoKartBuyer
//
//  Created by Mac on 8/3/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

//MARK:- ProtocolDelegate Methods

protocol ContainerScrollingDelegate: AnyObject {
    func containerScrollViewDidScroll(withHorizontalDifference diff: CGFloat, scrollView: UIScrollView)
    func containerStartBouncingOnTop(scrollView: UIScrollView)
}
protocol MainPageViewControllerDelegate: ContainerScrollingDelegate {
    func mainPage(_ pageVC: PageVC, didUpdatePageCount count: Int)
    func mainPage(_ pageVC: PageVC, didUpdatePageIndex index: Int)
    
}

class PageVC: UIPageViewController {
    
    weak var pageViewDelegate: MainPageViewControllerDelegate?
    
    private var openedVCs: [UIViewController] = []
    private var numberOfPages = 5
    private var curretPage: Int = 0
    var shopID = Int()
    var sellershopName = ""

    override func viewDidLoad() {
        super.viewDidLoad()
        if UserDeafultData.isSeeAddReview == "0" {
            numberOfPages = 4
        }
        delegate = self
        dataSource = self
        _setupInitialPage()
        // Do any additional setup after loading the view.
    }
    
    func scrollToViewController(index newIndex: Int) {
        // There will be only one view cotoller in viewControllers at a time, so first will be of current view controller
        guard let currentVC = viewControllers?.first else {
            if let vc = _getViewController(forPageNumer: newIndex) {
                scrollToViewController(viewController: vc)
            }
            return
        }
        guard newIndex != currentVC.view.tag, let moveToVC = _getViewController(forPageNumer: newIndex)  else {
            return
        }
        let currentIndex = currentVC.view.tag
        let direction: UIPageViewController.NavigationDirection = newIndex >= currentIndex ? .forward : .reverse
        scrollToViewController(viewController: moveToVC, direction: direction)
        
    }
    
    @objc fileprivate func _setupInitialPage() {
        guard let vc = _getViewController(forPageNumer: 0) else { return }
        setViewControllers([vc], direction: .forward, animated: false, completion: nil)
    }
    
    fileprivate func _getViewController(forPageNumer pageNumber: Int)-> UIViewController? {
        guard pageNumber < numberOfPages else {
            return nil
        }
        if let feedsTableVC = openedVCs.filter( { $0.view.tag == pageNumber } ).first {
            return feedsTableVC
        } else if pageNumber == 0 {
            let stoneBidCalculatorVC = self.storyboard?.instantiateViewController(withIdentifier: "ShopProductVC") as? ShopProductVC
            stoneBidCalculatorVC?.scrolDelegate = self.pageViewDelegate
            stoneBidCalculatorVC?.shopId = shopID
            curretPage = pageNumber
            openedVCs.append(stoneBidCalculatorVC!)
            stoneBidCalculatorVC?.view.tag = pageNumber
            return stoneBidCalculatorVC
            
        } else if (pageNumber == 1){
            let stoneBidCalculatorVC = self.storyboard?.instantiateViewController(withIdentifier: "CollectionItemsVC") as? CollectionItemsVC
            stoneBidCalculatorVC?.scrolDelegate = self.pageViewDelegate
            stoneBidCalculatorVC?.shopID = shopID.toString
            curretPage = pageNumber
            openedVCs.append(stoneBidCalculatorVC!)
            stoneBidCalculatorVC?.view.tag = pageNumber
            return stoneBidCalculatorVC
         
        } else if (pageNumber == 2) {
            if UserDeafultData.isSeeAddReview == "0" {
                let stoneBidCalculatorVC = self.storyboard?.instantiateViewController(withIdentifier: "SendshopMessageVC") as? SendshopMessageVC
                stoneBidCalculatorVC?.scrolDelegate = self.pageViewDelegate
                stoneBidCalculatorVC?.shopID = shopID
                stoneBidCalculatorVC?.shopName =  shopNameTxt
                curretPage = pageNumber
                openedVCs.append(stoneBidCalculatorVC!)
                stoneBidCalculatorVC?.view.tag = pageNumber
                return stoneBidCalculatorVC
           } else {
                let stoneBidCalculatorVC = self.storyboard?.instantiateViewController(withIdentifier: "ShopReviewVC") as? ShopReviewVC
                stoneBidCalculatorVC?.scrolDelegate = self.pageViewDelegate
                stoneBidCalculatorVC?.shopId = shopID
                curretPage = pageNumber
                openedVCs.append(stoneBidCalculatorVC!)
                stoneBidCalculatorVC?.view.tag = pageNumber
                return stoneBidCalculatorVC
            }
        } else if (pageNumber == 3){
            if UserDeafultData.isSeeAddReview == "0" {
               let stoneBidCalculatorVC = self.storyboard?.instantiateViewController(withIdentifier: "ShopprivacyPolicyVC") as? ShopprivacyPolicyVC
               stoneBidCalculatorVC?.scrolDelegate = self.pageViewDelegate
               stoneBidCalculatorVC?.shopId = shopID
               curretPage = pageNumber
               openedVCs.append(stoneBidCalculatorVC!)
               stoneBidCalculatorVC?.view.tag = pageNumber
               return stoneBidCalculatorVC
            } else {
                let stoneBidCalculatorVC = self.storyboard?.instantiateViewController(withIdentifier: "SendshopMessageVC") as? SendshopMessageVC
                stoneBidCalculatorVC?.scrolDelegate = self.pageViewDelegate
                stoneBidCalculatorVC?.isHiddenHeader = true
                stoneBidCalculatorVC?.shopID = shopID
                if sellershopName == ""  {
                   stoneBidCalculatorVC?.shopName  = shopNameTxt
                } else {
                   stoneBidCalculatorVC?.shopName = sellershopName
                }
                curretPage = pageNumber
                openedVCs.append(stoneBidCalculatorVC!)
                stoneBidCalculatorVC?.view.tag = pageNumber
                return stoneBidCalculatorVC
            }
            
        } else {
            if UserDeafultData.isSeeAddReview == "0" {
               return nil
            } else {
                let stoneBidCalculatorVC = self.storyboard?.instantiateViewController(withIdentifier: "ShopprivacyPolicyVC") as? ShopprivacyPolicyVC
                stoneBidCalculatorVC?.scrolDelegate = self.pageViewDelegate
                stoneBidCalculatorVC?.shopId = shopID
                curretPage = pageNumber
                openedVCs.append(stoneBidCalculatorVC!)
                stoneBidCalculatorVC?.view.tag = pageNumber
                return stoneBidCalculatorVC
            }
        }
  
    }
    
    fileprivate func scrollToViewController(viewController: UIViewController, direction: UIPageViewController.NavigationDirection = .forward) {
        setViewControllers([viewController], direction: direction,  animated: true, completion: { (finished) -> Void in
            self._notifyOfNewIndex()
        })
    }
    
    /**
     Notifies that the current page index was updated.
     */
    fileprivate func _notifyOfNewIndex() {
        if let pageNumber = viewControllers?.first?.view.tag {
            self.pageViewDelegate?.mainPage(self, didUpdatePageIndex: pageNumber)
            return
        }
    }
    
}

extension PageVC: UIPageViewControllerDelegate {
    func pageViewController(_ pageViewController: UIPageViewController, didFinishAnimating finished: Bool, previousViewControllers: [UIViewController], transitionCompleted completed: Bool) {
        _notifyOfNewIndex()
    }
}

extension PageVC: UIPageViewControllerDataSource {
    func pageViewController(_ pageViewController: UIPageViewController, viewControllerBefore viewController: UIViewController) -> UIViewController? {
        let pageNumber = viewController.view.tag
        guard pageNumber > 0 else {
            return nil
        }
        return _getViewController(forPageNumer: pageNumber - 1)
    }
    
    func pageViewController(_ pageViewController: UIPageViewController, viewControllerAfter viewController: UIViewController) -> UIViewController? {
        let pageNumber = viewController.view.tag
        guard pageNumber < numberOfPages - 1 else {
            return nil
        }
     //   return _getViewController(forPageNumer:pageNumber)
      return _getViewController(forPageNumer:pageNumber + 1)
    }
    
    
}
