//
//  FilterContentViewController.swift
//  YoKartBuyer
//
//  Created by iOS on 26/08/24.
//  Copyright © 2024 FatBit.com. All rights reserved.
//

import UIKit
protocol FilterContentViewDelegate{
    func didSelectStatus(status:String?)
}
class FilterContentViewController: UIViewController {

    @IBOutlet weak var tblView: UITableView!
    var filterContentArr:[String] = []
    var objDelegate:FilterContentViewDelegate?
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        self.navigationController?.setNavigationBarHidden(true, animated: false)
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.setCell()

        // Do any additional setup after loading the view.
    }
    private func setCell(){
        self.tblView.register(FilterContentTableViewCell.nib, forCellReuseIdentifier: FilterContentTableViewCell.identifier)
        self.tblView.dataSource = self
        self.tblView.delegate = self
    }
}
extension FilterContentViewController:UITableViewDataSource,UITableViewDelegate{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return filterContentArr.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: FilterContentTableViewCell.identifier) as! FilterContentTableViewCell
        cell.setupData(content: filterContentArr[indexPath.row])
        return cell
    }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        self.dismiss(animated: true) {
            let title = self.filterContentArr[indexPath.row]
            self.objDelegate?.didSelectStatus(status: title)
        }
    }
}
