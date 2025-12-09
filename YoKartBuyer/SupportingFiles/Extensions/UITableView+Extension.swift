//
//  UITableView+Extension.swift
//  YoKartBuyer
//
//  Created by Mac on 9/8/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import Foundation
import UIKit

extension UITableView {
    class var identifier: String {
        return String(describing: self)
    }
    
    class var nib: UINib {
        return UINib(nibName: identifier, bundle: nil)
    }
    func reloadData(completion:@escaping ()->()) {
        UIView.animate(withDuration: 0, animations: reloadData)
            { _ in completion() }
    }
    
    func addTopBounceAreaView(color: UIColor = .white) {
        var frame = UIScreen.main.bounds
        frame.origin.y = -frame.size.height
        
        let view = UIView(frame: frame)
        view.backgroundColor = .appThemeNavigationColor
        
        self.addSubview(view)
    }
    
    func isCellVisible(indexPath: IndexPath) -> Bool {
        guard let indexes = self.indexPathsForVisibleRows else {
            return false
        }
        return indexes.contains(indexPath)
    }
    
    /// The section header views that are visible in the table view.
    var visibleHeaderViews: [UITableViewHeaderFooterView] {
        
        var headerViews = [UITableViewHeaderFooterView]()
        guard let indexPaths = indexPathsForVisibleRows else { return headerViews }
        for indexPath in indexPaths {
            if let headerView = headerView(forSection: indexPath.section) {
                headerViews.append(headerView)
            }
        }
        return headerViews
    }
    
    var isTableHeaderViewVisible: Bool {
            guard let tableHeaderView = tableHeaderView else {
                return false
            }
            let currentYOffset = self.contentOffset.y;
            let headerHeight = tableHeaderView.frame.size.height;
            return currentYOffset < headerHeight
        }
}

class ContentSizedTableView: UITableView {
    override var contentSize:CGSize {
        didSet {
            invalidateIntrinsicContentSize()
        }
    }

    override var intrinsicContentSize: CGSize {
        layoutIfNeeded()
        return CGSize(width: UIView.noIntrinsicMetric, height: contentSize.height)
    }
}
