//
//  UserBlogCell.swift
//  YoKartBuyer
//
//  Created by Mac on 1/27/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit

class UserBlogCell: UITableViewCell {

    @IBOutlet weak var blogsCollectionView: UICollectionView!
    
    //MARK:- Variable
    var blogList : [BlogsModel] = []
    
    override func awakeFromNib() {
        super.awakeFromNib()
        blogsCollectionView.dataSource = self
        blogsCollectionView.delegate = self
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func setupUI(blogModels : [BlogsModel]) {
       blogList = blogModels
       blogsCollectionView.reloadData()
    }

}

//MARK:- Collection View Delegate Methods

extension UserBlogCell : UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return blogList.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
         collectionView.register(UINib.init(nibName: "BlogCellXib", bundle: nil), forCellWithReuseIdentifier: "BlogCellXib")
         let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "BlogCellXib", for: indexPath) as! BlogCellXib
         if let url = URL(string: blogList[indexPath.row].post_image ?? "") {
             cell.blogImage.sd_setImage(with: url, placeholderImage: nil, options: [], progress: nil, completed: nil)
         }
        cell.blogTitle.text = blogList[indexPath.row].post_title
        cell.blogDescrption.attributedText = blogList[indexPath.row].post_description?.setFont(font: .systemFont(ofSize: 12.0))
        
       // cell.blogDescrption.attributedText = blogList[indexPath.row].post_description?.htmlStringToAttributedString().setFont(font: .systemFont(ofSize: 12.0))
       
        
         return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        Utils.topViewController()?.openBlogDetailsPage(blogID: blogList[indexPath.row].post_id ?? "", blogName:"")
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: 250, height: 250)
    }
    
}
