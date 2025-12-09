//
//  PickupSechdularViewController.swift
//  YoKartBuyer
//
//  Created by Mac on 8/5/20.
//  Copyright © 2020 FatBit.com. All rights reserved.
//

import UIKit
import FSCalendar

enum GetTimeSlotListApiType {
    case alreadyDateSeleted
    case userSeleteDateManually
}


protocol SelectTimeSlotDelegate {
    func fetchTimeSlot(addressModel:PickUpAddressCellViewModel?, slotModel: TimeSlots?)
}

struct SeletedAddressSlotModel {
    var seletedAddress: PickUpAddressCellViewModel?
    var timeSlot: TimeSlots?
    var seletdDate:String?
}



class PickupSechdularViewController: UIViewController {
    
    
    @IBOutlet weak var calenderView: FSCalendar!
    @IBOutlet weak var headerView: NavigationHeaderView!
    @IBOutlet weak var bottomView: CustomButton!
    @IBOutlet weak var timeSechdularView: UIView!
    @IBOutlet weak var sechdularViewHeightAnchor: NSLayoutConstraint!
    @IBOutlet weak var collectionView: UICollectionView!
    @IBOutlet weak var timeSlotLbl: UILabel!
    
    //MARK:- Variables
    
    private lazy var viewModel: PickupAddressTimeSlotViewModel = { [unowned self] in
        return PickupAddressTimeSlotViewModel(withDelegate: self)
        }()
    
    private var startPosition: CGPoint!
    private var originalHeight: CGFloat = 0
    private var topSafeArea: CGFloat = 20.0
    var trayOriginalCenter: CGPoint!
    var trayUp: CGPoint!
    var trayDown: CGPoint!
   
    var seletedWeeks:[Int] = []
    var totalDatesArray = [Date]()
    var addressTypeSlot:PickUpAddressCellViewModel?
    var pickupBy = ""
    var seletedSlot:TimeSlots?
    var seletedDate = ""
    var initialSelectedDate = "2023-11-10"
    var delegate: SelectTimeSlotDelegate?
    
    var productPickupTypeCellVM: PickupSummarySectionViewModels?
    
    private var bottomSafeArea: CGFloat {
        if UIDevice.current.hasNotch {
            return 50.0
        }
        return 75.0
    }
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        timeSlotLbl.font = UIFont.appFont(.NunitoSansSemiBold, size: 14.0)
        self.setupHeaderView()
        //_setupNavigationUI()
        setupBottomView()
        _setupView()
        calendarViewMethods()
        fetchTimeSlot()
        
    }
    override func viewWillAppear(_ animated: Bool) {
            self.navigationController?.setNavigationBarHidden(true, animated: animated)
        }

        override func viewWillDisappear(_ animated: Bool) {
            navigationController?.setNavigationBarHidden(true, animated: animated)
        }

    func setupHeaderView(){
            headerView.delegate = self
            headerView.setTitleHeader(title: "app_schedule_pickup")
        }

   
    func calendarViewMethods() {
        calenderView.delegate = self
        calenderView.dataSource = self
    }
    
    
    //MARK:- API Call
    
    func fetchTimeSlot() {
        guard let addressId = addressTypeSlot?.addressId else { return }
        viewModel.fetchPickupTimeSlots(addressId: addressId, pickupBy: pickupBy, apiType: .alreadyDateSeleted, selectedDate: "", selectedSlot: "")
    }
   
    
    //MARK:- Naviagtion UI
    
    private func _setupNavigationUI() {
        navigationItem.title = "app_schedule_pickup".localized
        navigationController?.navigationBar.barTintColor = UIColor.appThemeNavigationColor
        navigationController?.navigationBar.tintColor = UIColor.headerTextColor
        navigationController?.navigationBar.titleTextAttributes = [NSAttributedString.Key.foregroundColor:UIColor.headerTextColor,NSAttributedString.Key.font: UIFont.appFont(.NunitoSansRegular, size: 18)!]
        navigationItem.backBarButtonItem = UIBarButtonItem(title: "", style: .plain, target: nil, action: nil)
        self.navigationController?.navigationBar.setValue(true, forKey: "hidesShadow")
    }
    
    //MARK:- Setup Bottom View
    func setupBottomView() {
        bottomView.btnPayAmount.setTitle("app_submit".localized, for: .normal)
        bottomView.btnPayAmount.addTarget(self, action: #selector(btnSubmitTapped), for: .touchUpInside)
        timeSlotLbl.text = "app_time_slot".localized
        
        
      //  bottomView.autoPinEdgesToSuperviewEdges()
      //  bottomView.layoutIfNeeded()
    }
    
    private func _setupView() {
        self.timeSechdularView.backgroundColor = .white//.appThemeNavigationColor
        self.view.backgroundColor = .calenderBackgroundColor
        calenderView.backgroundColor = .calenderBackgroundColor//.appThemeNavigationColor
        calenderView.appearance.todaySelectionColor = .calenderSelectedDateColor
        //calenderView.appearance.todayColor = .calenderSelectedDateColor
        calenderView.appearance.selectionColor = .calenderSelectedDateColor
        calenderView.appearance.headerDateFormat = "MMM yyyy"
        calenderView.appearance.headerTitleColor = .white
        //calenderView.appearance.color = .calenderSelectedDateColor
        sechdularViewHeightAnchor.constant =  (self.view.frame.height/2)-100
        self.timeSechdularView.layer.cornerRadius = 32.0
        self.collectionView.layer.cornerRadius  = 8.0
        self.timeSechdularView.layer.masksToBounds = true
       // collectionView.frame.size.height = collectionView.contentSize.height
//        let panGesture = UIPanGestureRecognizer(target: self, action: #selector(viewDidDrag(_:)))
//        timeSechdularView.addGestureRecognizer(panGesture)
        
//        guard let addressId = addressTypeSlot?.addressId else { return }
//        seletedDate = Date().toString(dateFormat: DateFormatterType.yearMonthDay.rawValue)
//        seletedSlot = nil
        //viewModel.fetchPickupTimeSlots(addressId: addressId, pickupBy: pickupBy, apiType: .userSeleteDateManually, selectedDate: seletedDate, selectedSlot: "")
        
    }
    
    
    //MARK:- PanGesture Methods
    @objc private func viewDidDrag(_ sender: UIPanGestureRecognizer) {
        //   let translation = sender.translation(in: view)
        if sender.state == .began  {
            trayOriginalCenter = timeSechdularView.center
            startPosition = sender.location(in: self.view)
            originalHeight = sechdularViewHeightAnchor.constant
            if originalHeight < bottomSafeArea {
                sechdularViewHeightAnchor.constant = 250.0
                return
            }
        }
        if sender.state == .changed {
            let endPosition = sender.location(in: self.view)
            let difference = endPosition.y - startPosition.y
            var newHeight = originalHeight - difference
            if view.bounds.height - newHeight < (topSafeArea + bottomSafeArea) {
                newHeight = view.bounds.height - (topSafeArea + bottomSafeArea)
            } else if newHeight < 250.0 {
                sechdularViewHeightAnchor.constant = 250.0
                return
            }
            sechdularViewHeightAnchor.constant = newHeight
        }
        
        if sender.state == .ended || sender.state == .cancelled {
            //Do Something if interested when dragging ended.
        }
        
    }
    
    @objc func btnSubmitTapped(_ sender : UIButton) {
        
        if let seltedAddressVM = productPickupTypeCellVM?.pickupAddress?.enumerated().first(where: {$0.element.isSeletedAddress == true }) {
            productPickupTypeCellVM?.pickupAddress?[seltedAddressVM.offset].isSeletedAddress = false
        }
        
        if let seleteAddress = productPickupTypeCellVM?.pickupAddress?.enumerated().first(where: {$0.element.addressId == addressTypeSlot?.addressId }) {
            let productCellVM  = seleteAddress.element
            
            if seletedSlot?.tslot_from_time == nil {
                self.showToast(withMessage: "app_please_select_time_slot".localized)
                return
            }
            productCellVM.seletdDate = seletedDate
            productCellVM.timeSlot = "\(seletedSlot?.tslot_from_time ?? "") - \(seletedSlot?.tslot_to_time ?? "")"
            productCellVM.timeSlotId = seletedSlot?.tslot_id
            productCellVM.isSeletedAddress = true
            productCellVM.seletdDate = seletedDate.toDate().toString(dateFormat: DateFormatterType.dayNameWithMonthYear.rawValue)
            productCellVM.pickupTime = seletedDate
            productPickupTypeCellVM?.pickupAddress?[seleteAddress.offset] = productCellVM
            
            guard let topVC = Utils.topViewController() else { return }
            guard let currenstNav = topVC.navigationController else { return }
            for controller in currenstNav.viewControllers as Array  {
                if controller.isKind(of: PickAddressVC.self) {
                    self.navigationController?.popToViewController(controller, animated: true)
                    NotificationCenter.default.post(name: .selectPickupSlot, object: nil, userInfo: nil)
                    break
                }
            }
        }
    }
    
    //MARK:- Setup Calendar View
    
    
    
    func setDatesOnCalendarView() {
        guard let daysStringArr = viewModel.timeSlotDetails?.slotDays else { return }
        var createNewarry:[String] = []
        
        for i in daysStringArr {
            if i == "0" {
                createNewarry.append("1")
            } else if ( i == "1") {
                createNewarry.append("2")
            } else if ( i == "2") {
                createNewarry.append("3")
            } else if ( i == "3") {
                createNewarry.append("4")
            } else if ( i == "4") {
                createNewarry.append("5")
            } else if ( i == "5") {
                createNewarry.append("6")
            }else if ( i == "6") {
                createNewarry.append("0")
            }
        }
        calendarView(weekDays: createNewarry)
        
    }
    
    
    func calendarView(weekDays: [String] = []) {
        seletedWeeks = weekDays.compactMap({Int($0)})
        guard let date = viewModel.timeSlotDetails?.selectedDate else { return }
        seletedDate = date
        initialSelectedDate = date
        self.appendDate(for: seletedWeeks, from: date.toDate())
        
        DispatchQueue.main.async {
            self.calenderView.select(date.toDate(), scrollToDate: true)
            self.calenderView.collectionView.reloadData()
        }
        
       
    }
    
    func datesOfCurrentMonth(with weekday : Int, date : Date) -> [Date] {
        let calendar = Calendar.current
        var components = calendar.dateComponents([.year, .month, .weekdayOrdinal], from: date)
        components.weekday = weekday
        var result = [Date]()
        
        for ordinal in 0..<6 { // maximum 5 occurrences
            components.weekdayOrdinal = ordinal
            // let date = calendar.date(from: components)!
            //  if calendar.component(.month, from: date) != components.month! { break } // CODE TO GET THE SELECTED DAY DATE FOR ONE MONTH ONLY
            result.append(calendar.date(from: components)!)
        }
        return result
    }
    
    
    
    
}

//MARK:- CollectionView Delegate Methods

extension PickupSechdularViewController: UICollectionViewDelegate, UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: (collectionView.frame.size.width/3)-15, height: 40)
    }
    
}

//MARK:- CollectionView dataSource Method

extension PickupSechdularViewController: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return viewModel.timeSlotDetails?.timeSlots?.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "TimescheduleCollectionViewCell", for: indexPath) as! TimescheduleCollectionViewCell
        let timeslotsModel = viewModel.timeSlotDetails?.timeSlots?[indexPath.item]
        let timeSlotStr = (timeslotsModel?.tslot_from_time ?? "") + " - " + (timeslotsModel?.tslot_to_time ?? "")
        cell.timeSlotLbl.text = timeSlotStr
        cell.scedularView.layer.borderWidth = 0.0
        cell.scedularView.layer.cornerRadius = 15
        cell.scedularView.ticketView()
        if timeslotsModel?.tslot_id == seletedSlot?.tslot_id {
            cell.scedularView.backgroundColor = .calenderBackgroundColor
            cell.timeSlotLbl.textColor = .white
        } else {
            cell.scedularView.backgroundColor = .white
            cell.timeSlotLbl.textColor = .lightGray
            cell.scedularView.layer.borderWidth = 0.5
            cell.scedularView.layer.borderColor = UIColor.lightGray.cgColor
        }
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        self.seletedSlot =  viewModel.timeSlotDetails?.timeSlots?[indexPath.item]
        collectionView.reloadData()
    }
    
}


//MARK:- CalenderView Delegate DataSource Methods

extension PickupSechdularViewController : FSCalendarDataSource, FSCalendarDelegate, FSCalendarDelegateAppearance {
    
    func calendarCurrentPageDidChange(_ calendar: FSCalendar) {
        let scrollVelocity = calendar.collectionView.panGestureRecognizer.velocity(in: calendar.collectionView.superview)
        if (scrollVelocity.x > 0.0) {
            print("scrolled to right ")
             self.appendDate(for: seletedWeeks, from: calendar.currentPage) // PASS CURRENT DATE TO ADD DAYS OF PREVIOUS MONTH IN ARRAY
            
        } else if (scrollVelocity.x < 0.0) {
            print("scrolled to left")
            self.appendDate(for: seletedWeeks, from:  totalDatesArray.last ?? Date()) // PASS LAST DATE TO ADD DAYS OF NEXT MONTH IN ARRAY
        } else {
            return
        }
        
        calendar.collectionView.reloadData()
    }
    
    func appendDate(for days:[Int], from randomDate: Date) {
        var tempArray = [Date]()
        days.forEach { day in
            tempArray.append(contentsOf: self.datesOfCurrentMonth(with: day, date: randomDate))
        }
        
        tempArray.forEach{ date in
            if !totalDatesArray.contains(date) {
                totalDatesArray.append(date)
            }
        }
        totalDatesArray =  totalDatesArray.sorted { $0 < $1 }
    }
    
    func minimumDate(for calendar: FSCalendar) -> Date {
        return Date()
    }
    
    func calendar(_ calendar: FSCalendar, shouldSelect date: Date, at monthPosition: FSCalendarMonthPosition) -> Bool {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        let dateinitial = formatter.date(from: initialSelectedDate)!
        if dateinitial.startOfDay > date.startOfDay{
            return false
        }
        let value = totalDatesArray.contains(where: { $0.startOfDay == date.startOfDay })
        return value
    }
    
    func calendar(_ calendar: FSCalendar, appearance: FSCalendarAppearance, fillSelectionColorFor date: Date) -> UIColor? {
        
        if date.startOfDay >= Date().startOfDay {
            if self.totalDatesArray.contains(where: {$0.startOfDay == date.startOfDay}) {
                return UIColor.calenderSelectedDateColor
            }
        }
        return appearance.titlePlaceholderColor
    }
    
    func calendar(_ calendar: FSCalendar, didSelect date: Date, at monthPosition: FSCalendarMonthPosition) {
        viewModel.timeSlotDetails?.timeSlots?.removeAll()
        seletedDate = date.toString(dateFormat: DateFormatterType.yearMonthDay.rawValue)
        seletedSlot = nil
        guard let addressId = addressTypeSlot?.addressId else { return }
        viewModel.fetchPickupTimeSlots(addressId: addressId, pickupBy: pickupBy, apiType: .userSeleteDateManually, selectedDate: seletedDate, selectedSlot: "")
        
    }
    
    
   
    func calendar(_ calendar: FSCalendar, appearance: FSCalendarAppearance, titleDefaultColorFor date: Date) -> UIColor? {
//        if date >= Date() {
//            if self.totalDatesArray.contains(date) {
//                return UIColor.white //
//            }
//        }
//        return appearance.titlePlaceholderColor
        
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        let dateinitial = formatter.date(from: initialSelectedDate)!
        if dateinitial.startOfDay > date.startOfDay{
            return appearance.titlePlaceholderColor
        }
        if date.startOfDay >= Date().startOfDay {
            if self.totalDatesArray.contains(where: {$0.startOfDay == date.startOfDay}) {
                return UIColor.white
            }
        }
        return appearance.titlePlaceholderColor
    }
    
    
    
}



extension PickupSechdularViewController: PickupAddressTimeSlotViewModelDelegate {
    func fetchInitialTimeSlots(_viewModel: PickupAddressTimeSlotViewModel, didFetchtimeSlotSuccesfully message: String) {
        Utils.hideLoading()
        setDatesOnCalendarView()
        self.calenderView.reloadData()
//        let formatter = DateFormatter()
//        formatter.dateFormat = "yyyy-MM-dd"
//        let dateinitial = formatter.date(from: initialSelectedDate)!
//        if dateinitial.startOfDay <= Date().startOfDay{
//            calenderView.appearance.titleTodayColor = .white
//        }
        
        DispatchQueue.main.async {
            self.viewModel.timeSlotDetails?.timeSlots?.removeAll()
            self.seletedSlot = nil
            guard let addressId = self.addressTypeSlot?.addressId else { return }
            self.viewModel.fetchPickupTimeSlots(addressId: addressId, pickupBy: self.pickupBy, apiType: .userSeleteDateManually, selectedDate: self.seletedDate, selectedSlot: "")
        }
    }
    
    func fetchIntitalTimeSlots(_viewModel: PickupAddressTimeSlotViewModel, didGetError error: YKApiError) {
        Utils.hideLoading()
    }
    
    func fetchTimeSlots(_viewModel: PickupAddressTimeSlotViewModel, didFetchtimeSlotSuccesfully message: String) {
        Utils.hideLoading()
        //setDatesOnCalendarView()
        //calendarView()
        if (_viewModel.timeSlotDetails?.timeSlots?.count ?? 0) > 0{
            seletedSlot = viewModel.timeSlotDetails?.timeSlots?[0]
        }
        collectionView.reloadData()
    }
    
    func fetchTimeSlots(_viewModel: PickupAddressTimeSlotViewModel, didGetError error: YKApiError) {
        Utils.hideLoading()
    }
    
    
}


extension Date {
    var startOfDay: Date {
        return Calendar.current.startOfDay(for: self)
    }
}

extension String {
    
    func toDate(withFormat format: String = "yyyy-MM-dd")-> Date{
        
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = format
        let date = dateFormatter.date(from: self)
        
        return date ?? Date()
        
    }
}
extension PickupSechdularViewController: NavigationHeaderViewDelegate {
    func didTapOnBackButton() {
        self.navigationController?.popViewController(animated: true)
    }
}
