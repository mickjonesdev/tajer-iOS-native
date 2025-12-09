import UIKit


enum OrderStatusType {
    case paymentPending
    case orderShipped
    case orderDelivered
    case orderReturnRequest
    case orderCompleted
    case orderCancel
    case orderReturn
    
    var value: String {
        switch self {
            
        case .orderShipped:
            return "4"
        case .orderDelivered:
            return "5"
        case .orderCompleted:
            return "7"
        case .orderCancel:
            return "8"
        case .orderReturn:
            return "9"
        case .orderReturnRequest:
            return "6"
        case .paymentPending:
            return "1"
        }
    }
    
}

class TrackOrderStatusCell: UITableViewCell {
    
    // MARK: - IBOutlet's
    @IBOutlet weak var cardView: MSBView!
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var lblDescription: UILabel!
    @IBOutlet weak var lblDate: UILabel!
    @IBOutlet weak var imgViewOrderStatus: UIImageView!
    @IBOutlet weak var lineView: UIView!
    @IBOutlet weak var imgTopAnchor: NSLayoutConstraint!
    @IBOutlet weak var trackingLabel: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        _setFont()
    }
    
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
    }
    
    func setupUI(trackStatusCellVM: Comments?,index: Int) {
        lblTitle.text = trackStatusCellVM?.orderstatus_name
        lblDate.text = trackStatusCellVM?.oshistory_date_added
        lblDescription.text = trackStatusCellVM?.oshistory_comments
        
        if trackStatusCellVM?.oshistory_tracking_number != "" {
            if trackStatusCellVM?.oshistory_orderstatus_id == OrderStatusType.orderShipped.value {
                 trackingLabel.text =  "app_tracking_no".localized + " " + (trackStatusCellVM?.oshistory_tracking_number ?? "")
            }
        }
    }
    
    
    func setupShippingCheckpoitntUI(model: ShippingCheckpointsCellViewModel?) {
        lblTitle.text = model?.titleTag
        lblDescription.text = model?.message
        trackingLabel.text = model?.location
        lblDate.text = model?.checkpointTime
    }
    
    
    private func _setFont() {
        lblTitle.font = UIFont.appFont(DefaultFont.NunitoSansBold, size: 14.0)
        lblDescription.font = UIFont.appFont(DefaultFont.NunitoSansLight, size: 14.0)
        lblDate.font = UIFont.appFont(DefaultFont.NunitoSansSemiBold, size: 10.0)
        trackingLabel.font = UIFont.appFont(DefaultFont.NunitoSansSemiBold, size: 13.0)
        
        
        
    }
}
