import Foundation
import Foundation
import UIKit

class PickerController: NSObject {
    
    // MARK: - Variable's
    var picker = UIImagePickerController();
    var strTitle : String? // Use this variable for dynamic change Title of action sheet
    var alert =  UIAlertController()
    var viewController: UIViewController?
    var pickImageCallback : ((UIImage) -> ())?;
    var applyFilter : Bool = false
    
    // MARK: - General Method's
    func selectImage(_ viewController: UIViewController, _ callback: @escaping ((UIImage) -> ())) {
        pickImageCallback = callback;
        self.viewController = viewController;
        
        let cameraAction = UIAlertAction(title: "app_camera".localized, style: .default){
            UIAlertAction in
            self.openCamera()
        }
        let gallaryAction = UIAlertAction(title: "app_gallery".localized, style: .default){
            UIAlertAction in
            self.openGallery()
        }
        
        let removeImageActionButton = UIAlertAction(title: "app_remove_image".localized, style: .default) { _ in
            guard UserDeafultData.loginToken != nil else {
                return
            }
            if let viewController = Utils.topViewController() as? UserEditProfileViewController {
                Utils.showLoading(forTargetVC: viewController)
                viewController.viewModel.removeProfileImage()
            }
        }
        
        let cancelAction = UIAlertAction(title: "app_cancel".localized, style: .cancel){
            UIAlertAction in
        }
        
        picker.delegate = self
        
        alert = UIAlertController(title: "app_choose_image".localized, message: nil, preferredStyle: .actionSheet)
        alert.addAction(cameraAction)
        alert.addAction(gallaryAction)
        alert.addAction(removeImageActionButton)
        alert.addAction(cancelAction)
        alert.popoverPresentationController?.sourceView = self.viewController!.view
        viewController.present(alert, animated: true, completion: nil)
    }
    
    func openCamera(){
        alert.dismiss(animated: true, completion: nil)
        if(UIImagePickerController .isSourceTypeAvailable(.camera)){
            picker.sourceType = .camera
            self.viewController!.present(picker, animated: true, completion: nil)
        }
    }
    
    func openGallery(){
        picker.sourceType = .photoLibrary
        picker.allowsEditing = false
        self.viewController!.present(picker, animated: true, completion: nil)
    }
}


//MARK:- UIImagePickerControllerDelegate, UINavigationControllerDelegate

extension PickerController: UIImagePickerControllerDelegate, UINavigationControllerDelegate {
    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
        picker.dismiss(animated: true, completion: nil)
    }
    
    
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        picker.dismiss(animated: true, completion: nil)
        guard let image = info[.originalImage] as? UIImage else { return }
        pickImageCallback?(image)
    }
}
