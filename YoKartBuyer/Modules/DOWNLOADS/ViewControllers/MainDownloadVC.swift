
import UIKit
import CarbonKit

class MainDownloadVC: UIViewController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        navigationItem.title = "app_downloads".localized
        navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
        setLayoutOfTopSegmentBar()
    }
    
    fileprivate func setLayoutOfTopSegmentBar(){
        let items = ["app_files".localized,"app_links".localized]
        let carbonTabSwipeNavigation = CarbonTabSwipeNavigation(items: items, delegate: self)
        carbonTabSwipeNavigation.setCustomSegmentView(items: items, targetView: nil, rootView: self, delegate: self,textEmpty: "")
    }
}

//MARK:- CARBON TABSWIPE NAVIGATION DELEGATE
extension MainDownloadVC:CarbonTabSwipeNavigationDelegate{
    func carbonTabSwipeNavigation(_ carbonTabSwipeNavigation: CarbonTabSwipeNavigation, viewControllerAt index: UInt) -> UIViewController {
        var selectedViewController = UIViewController()
        let storyboard = UIStoryboard(name: "Downloads", bundle: nil)
        if index == 0{
            selectedViewController = storyboard.instantiateViewController(withIdentifier: "DownloadFileVC") as!  DownloadFileVC
        }else if index == 1{
            selectedViewController = storyboard.instantiateViewController(withIdentifier: "DownloadLinkVC") as! DownloadLinkVC
        }
        return selectedViewController
    }
}


