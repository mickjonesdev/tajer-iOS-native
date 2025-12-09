//
//  VoiceSearchVC.swift
//  YoKartBuyer
//
//  Created by Mac on 12/2/19.
//  Copyright © 2019 FatBit.com. All rights reserved.
//

import UIKit
import Speech

//MARK:- Protocol Delgate
protocol SearchVoiceTextDelegate: AnyObject {
    func searchVoiceTextData(_ class: VoiceSearchVC ,voiceText : String)
}

private enum MicrophoneState {
    case active
    case inactive
    case disable
}
class VoiceSearchVC: BaseVC {
    @IBOutlet weak var indicator: UIActivityIndicatorView!
    @IBOutlet weak var micrphoneBtn: UIButton!
    @IBOutlet weak var micBtnBagroundView: UIView!
    @IBOutlet weak var voiceSearchResult: UILabel!
    @IBOutlet weak var crossBtn: UIButton!
    
    //MARK:- Public Variables
    var delegate : SearchVoiceTextDelegate?
       
    private lazy var pulseAnimation: CABasicAnimation = {
        let pulseAnimation:CABasicAnimation = CABasicAnimation(keyPath: "transform.scale")
        pulseAnimation.duration = 1.0
        pulseAnimation.fromValue = NSNumber(value: 1.1)
        pulseAnimation.toValue = NSNumber(value: 0.8)
        pulseAnimation.timingFunction = CAMediaTimingFunction(name: CAMediaTimingFunctionName.easeInEaseOut)
        pulseAnimation.autoreverses = true
        pulseAnimation.repeatCount = .greatestFiniteMagnitude
        return pulseAnimation
    }()
    
    private lazy var audioEngine: AVAudioEngine = {
        return AVAudioEngine()
    }()
    
    private var searchText: String? {
        didSet {
            guard !isSearching else { return }
            self.voiceSearchResult.text = searchText
            // throttling
            NSObject.cancelPreviousPerformRequests(withTarget: self, selector: #selector(self._performSearch), object: nil)
            perform(#selector(self._performSearch), with: nil, afterDelay: 1.5)
        }
    }
    
    
    private var failCount: Int = 0
    
    private var recognitionRequest: SFSpeechAudioBufferRecognitionRequest?
    private var recognitionTask: SFSpeechRecognitionTask?
    private var isSearching: Bool = false {
        didSet {
            micrphoneBtn.isHidden = isSearching
            isSearching ? indicator.startAnimating() : indicator.stopAnimating()
        }
    }
    
    // MARK: - Private Functions
       
       private func _setupUI() {
          self.navigationItem.title = "Voice Search".localized
           micBtnBagroundView.backgroundColor = .greemTranstationColor
           micrphoneBtn.tintColor = .white
        crossBtn.tintColor = UIColor.appThemeNavigationColor
        voiceSearchResult.text = "app_voice_search_txt".localized
           micrphoneBtn.setImage(UIImage(named: "mic_enable_icon"), for: .normal)
           _resetText()
       }
       
       private func _resetText() {
          
           
       }
    
    @IBAction func dismissBtn(_ sender: Any) {
        self.dismiss(animated: true, completion: nil)
    }
    @IBAction func micrphoneBtnPress(_ sender: Any) {
        guard !isSearching else {
                   return
               }
               guard !audioEngine.isRunning else {
                   stopAudioEngin()
                   return
               }
               _startRecording()
    }
    
    private var micState: MicrophoneState = .disable {
        didSet {
            switch micState {
            case .active:
                micrphoneBtn.superview?.layer.add(pulseAnimation, forKey: nil)
                micrphoneBtn.tintColor = .white
                micrphoneBtn.setImage(UIImage(named: "mic_enable_icon"), for: .normal)
                micrphoneBtn.isEnabled = true
            case .inactive:
                micrphoneBtn.superview?.layer.removeAllAnimations()
                micrphoneBtn.tintColor = .white
                micrphoneBtn.setImage(UIImage(named: "mic_disable_icon"), for: .normal)
                micrphoneBtn.isEnabled = true
            case .disable:
                micrphoneBtn.superview?.layer.removeAllAnimations()
                micrphoneBtn.tintColor = .gray
                micrphoneBtn.setImage(UIImage(named: "mic_disable_icon"), for: .normal)
                micrphoneBtn.isEnabled = false
            }
        }
    }
    
    private func _enableMicroPhone() {
        micState = .disable
        SFSpeechRecognizer.requestAuthorization { (authStatus) in
            var isButtonEnabled = false
            switch authStatus {
            case .authorized:
                isButtonEnabled = true
            case .denied, .restricted:
                isButtonEnabled = false
                self.openAppSettingAlert(withMessage: "app_restrict_speech_reconisation_alert".localized)
            case .notDetermined:
                isButtonEnabled = false
                print("Speech recognition not yet authorized")
            @unknown default:
                fatalError()
            }
            OperationQueue.main.addOperation() {
                if isButtonEnabled { self.micState = .inactive }
            }
        }
    }
    
    private func _startRecording() {
        let speechRecognizer = SFSpeechRecognizer()
        speechRecognizer?.delegate = self
        
        recognitionTask?.cancel()
        recognitionTask = nil
        
        let audioSession = AVAudioSession.sharedInstance()
        do {
            try audioSession.setCategory(AVAudioSession.Category.record)
            try audioSession.setMode(AVAudioSession.Mode.measurement)
            try audioSession.setActive(true, options: [.notifyOthersOnDeactivation])
            var micPermissionGranted: Bool = true
            audioSession.requestRecordPermission { (isGranted) in
                micPermissionGranted = isGranted
            }
            if !micPermissionGranted {
             self.openAppSettingAlert(withMessage: "App Restrict Microphone Alert".localized)
                return
            }
        } catch let error {
            print("audioSession properties weren't set because of an error: ", error)
            self.showAlert(message: error.localizedDescription)
            return
        }
        
        recognitionRequest = SFSpeechAudioBufferRecognitionRequest()
        let inputNode = audioEngine.inputNode
        guard let recognitionRequest = recognitionRequest else {
            fatalError("Unable to create an SFSpeechAudioBufferRecognitionRequest object")
        }
        
        recognitionRequest.shouldReportPartialResults = true
        micState = .active
        recognitionTask = speechRecognizer?.recognitionTask(with: recognitionRequest, resultHandler: { [weak self] (result, error) in
            guard let `self` = self else { return }
            if let error = error {
                print("Voice Search Error ", error)
                self.audioEngine.stop()
                inputNode.removeTap(onBus: 0)
                self.recognitionRequest?.endAudio()
                self.recognitionRequest = nil
                self.recognitionTask = nil
                self.failCount += 1
                if self.failCount >= 2 {
                    self.navigationController?.popViewController(animated: true)
                }
                
                self.micState = .inactive
            } else if let result = result {
                print("Getting:", result.bestTranscription.formattedString)
                if !self.isSearching && self.micState == .active {
                    let voiceString = result.bestTranscription.formattedString.lowercased()
                    print("Filtering:", voiceString)
                    self.searchText = voiceString
                }
                
            }
        })
        
        let recordingFormat = inputNode.outputFormat(forBus: 0)
        inputNode.installTap(onBus: 0, bufferSize: 1024, format: recordingFormat) { (buffer, when) in
            self.recognitionRequest?.append(buffer)
        }
        
        // Start Audio Engin
        audioEngine.prepare()
        do {
            try audioEngine.start()
        } catch let error {
            print("audioEngine couldn't start because of an error. ", error)
            self.micState = .inactive
        }
        
        voiceSearchResult.text = ""
        voiceSearchResult.text = "app_i_am_listening".localized
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
         _setupUI()
 }
    
    @objc private func _performSearch() {
        _stopRecording()
        self.dismiss(animated: true) {
            self.delegate?.searchVoiceTextData(self, voiceText: self.searchText ?? "")
        }
    }
    
    private func _stopRecording() {
        self.failCount = 0
        self.audioEngine.stop()
        self.recognitionRequest?.endAudio()
        self.micState = .inactive
        self.audioEngine.inputNode.removeTap(onBus: 0)
        self.recognitionTask?.cancel()
    }
    
    private func openAppSettingAlert(withMessage message: String) {
        let openSettingAlert = UIAlertController(title: "app_not_accessible".localized, message: message, preferredStyle: .alert)
        openSettingAlert.addAction(UIAlertAction(title: "app_cancel".localized, style: .default))
        
        let appSettingsURL = URL(string: UIApplication.openSettingsURLString)
        if let appSettingsURL = appSettingsURL, UIApplication.shared.canOpenURL(appSettingsURL) {
            openSettingAlert.addAction(UIAlertAction(title: "app_open_settings".localized, style: .cancel, handler: { _ in
                UIApplication.shared.open(appSettingsURL, options: [:])
            }))
        }
        self.present(openSettingAlert, animated: true)
    }
    
    private func stopAudioEngin() {
        NSObject.cancelPreviousPerformRequests(withTarget: self, selector: #selector(self._performSearch), object: nil)
        _stopRecording()
        _resetText()
    }
    


}


extension VoiceSearchVC: SFSpeechRecognizerDelegate {
    func speechRecognizer(_ speechRecognizer: SFSpeechRecognizer, availabilityDidChange available: Bool) {
        if available {
            micrphoneBtn.isEnabled = true
        } else {
            micrphoneBtn.isEnabled = false
        }
    }
}

extension VoiceSearchVC: UITextViewDelegate {
    func textViewDidBeginEditing(_ textView: UITextView) {
        if audioEngine.isRunning {
            stopAudioEngin()
        }
        DispatchQueue.main.asyncAfter(deadline: .now()+0.1) {
            textView.selectAll(nil)
        }
    }
    
    
}
