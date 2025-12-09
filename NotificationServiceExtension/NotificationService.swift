//
//  NotificationService.swift
//  NotificationServiceExtension
//
//  Created by SUMIT on 08/10/25.
//  Copyright © 2025 FatBit.com. All rights reserved.
//

import UserNotifications

class NotificationService: UNNotificationServiceExtension {

    var contentHandler: ((UNNotificationContent) -> Void)?
    var bestAttemptContent: UNMutableNotificationContent?

    override func didReceive(_ request: UNNotificationRequest, withContentHandler contentHandler: @escaping (UNNotificationContent) -> Void) {
        self.contentHandler = contentHandler
        bestAttemptContent = (request.content.mutableCopy() as? UNMutableNotificationContent)
        
        if let bestAttemptContent = bestAttemptContent {
            // Modify the notification content here...
            bestAttemptContent.title = "\(bestAttemptContent.title)"
            
            var title = "\(bestAttemptContent.title)"
            title = title.replacingOccurrences(of: "<br>", with: "\n")
            title = title.replacingOccurrences(of: "<br/>", with: "\n")
            title = title.replacingOccurrences(of: "<br />", with: "\n")
            
            var subtitle = "\(bestAttemptContent.subtitle)"
            subtitle = subtitle.replacingOccurrences(of: "<br>", with: "\n")
            subtitle = subtitle.replacingOccurrences(of: "<br/>", with: "\n")
            subtitle = subtitle.replacingOccurrences(of: "<br />", with: "\n")
            bestAttemptContent.subtitle = subtitle
            
            bestAttemptContent.title = "\(title)"
            var body = bestAttemptContent.body

            // Convert <br> tags to new lines
            body = body.replacingOccurrences(of: "<br>", with: "\n")
            body = body.replacingOccurrences(of: "<br/>", with: "\n")
            body = body.replacingOccurrences(of: "<br />", with: "\n")

            // Optionally remove other HTML tags if any
            body = body.replacingOccurrences(of: "<[^>]+>", with: "", options: .regularExpression)

            bestAttemptContent.body = body
            print("--------------------------")
            print(bestAttemptContent.userInfo)
            print("--------------------------")
            contentHandler(bestAttemptContent)
        }
    }
    
    override func serviceExtensionTimeWillExpire() {
        // Called just before the extension will be terminated by the system.
        // Use this as an opportunity to deliver your "best attempt" at modified content, otherwise the original push payload will be used.
        if let contentHandler = contentHandler, let bestAttemptContent =  bestAttemptContent {
            contentHandler(bestAttemptContent)
        }
    }

}
