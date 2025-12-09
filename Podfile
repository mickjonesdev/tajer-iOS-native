# Uncomment the next line to define a global platform for your project
 platform :ios, '13.0'

target 'YoKartBuyer' do
  # Comment the next line if you're not using Swift and don't want to use dynamic frameworks
  use_frameworks!
  
  #UI
    pod 'DKImagePickerController' # For Multiple image selection
    pod 'FittedSheets'
    pod 'JXPageControl'
    pod 'IQKeyboardManagerSwift'
    pod 'RangeSeekSlider'
    pod 'TagListView'
    pod 'SKCountryPicker'
    pod 'CarbonKit'
    pod 'Cosmos'
    pod 'FSCalendar'
    pod 'PureLayout'
    pod 'MaterialComponents/TextControls+FilledTextFields'
    pod 'MaterialComponents/Snackbar'
    pod 'MDFInternationalization'
    
    #USE SDK
    pod 'FBSDKLoginKit'
    pod 'Firebase/Core'
    pod 'GoogleSignIn'
    pod 'Firebase/Messaging'
    pod 'Firebase/Analytics'
    pod 'InstagramLogin'
    pod 'GoogleMaps'
    pod 'GooglePlaces'
    pod 'DropDown'
    
    #NETWORK LAYER
    pod 'Alamofire'
    pod 'SDWebImage'
    pod 'SwiftyJSON'
    pod 'Moya'

    #PAYMENT MODULE
    pod "CreditCardForm"
    pod 'Stripe'
    
    pod 'CHIPageControl/Jalapeno'
    
    
#    post_install do |installer|
#      installer.pods_project.targets.each do |target|
#        target.build_configurations.each do |config|
#          config.build_settings['IPHONEOS_DEPLOYMENT_TARGET'] = '12.0'
#        end
#      end
#    end
post_install do |installer|
  installer.pods_project.targets.each do |target|
    if target.respond_to?(:product_type) and target.product_type == "com.apple.product-type.bundle"
      target.build_configurations.each do |config|
          config.build_settings['CODE_SIGNING_ALLOWED'] = 'NO'
          config.build_settings['IPHONEOS_DEPLOYMENT_TARGET'] = '12.0'
          config.build_settings["EXCLUDED_ARCHS[sdk=iphonesimulator*]"] = "arm64" 
      end
    end
  end
end
# Pods for YoKartBuyer

  target 'YoKartBuyerTests' do
    inherit! :search_paths
    # Pods for testing
  end

  target 'YoKartBuyerUITests' do
    inherit! :search_paths
    # Pods for testing
  end
 
end
