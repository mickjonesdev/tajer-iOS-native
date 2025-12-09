//
//  ProductMoreOptionsCell.swift
//  YoKartBuyer
//
//  Created by Mac on 8/9/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit

class ProductMoreOptionsCell: UITableViewCell {
    @IBOutlet weak var optionsTblView: UITableView!
    
    
    //MARK:- Variables
    var productOptions : [OptionRows] = []
    var optionsData : OptionRows?
    var delegate : SeletedOptionTVCellDelegate?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
         optionsTblView.delegate = self
         optionsTblView.dataSource = self
    }
    
    func setupOptionsData(options : [OptionRows]) {
       productOptions = options
       optionsTblView.reloadData()
    }

}

extension ProductMoreOptionsCell : UITableViewDataSource,UITableViewDelegate {
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return productOptions.count
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 1
    }
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        let cell = tableView.dequeueReusableCell(withIdentifier: "optionHeaderview") as! optionHeaderview
        cell.optionHeaderTxt.text = productOptions[section].option_name
        return cell
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "optionCell", for: indexPath) as! FilterOptionTVCell
        cell.seletedOptionDelegate = delegate
        cell.setupOptionUIview(optionsvalue: productOptions[indexPath.section], selectedOtherFilterIDs: [], isComingFromProductDetailsPage: true)
        cell.selectionStyle = .none
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 50
    }
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return 35
    }
    
    
}
