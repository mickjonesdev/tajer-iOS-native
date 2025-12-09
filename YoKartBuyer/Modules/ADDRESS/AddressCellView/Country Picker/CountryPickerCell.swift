import UIKit

class CountryPickerCell: UITableViewCell {

    @IBOutlet weak var btnSelectedCountry : UIButton!
    @IBOutlet weak var lblCountryName : UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        contentView.backgroundColor = defaultBackgroundColor
        lblCountryName.textColor = appThreamColor
        lblCountryName.font = UIFont.appFont(DefaultFont.NunitoSansRegular, size: 18.0)
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
    }
}
