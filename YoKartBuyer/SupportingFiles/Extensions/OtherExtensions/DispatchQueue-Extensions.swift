//
//  DispatchQueue-Extensions.swift
//  YoKart
//
//  Created by User on 26/04/18.
//  Copyright © 2018 User. All rights reserved.
//

import Foundation

public extension DispatchQueue {
	private static var onceTracker = [String]()

	///	Execute the given `block` only once during app's lifecycle
	class func once(token: String, block: () -> Void) {
		objc_sync_enter(self);
		defer {
			objc_sync_exit(self)
		}

		if onceTracker.contains(token) { return }
		onceTracker.append(token)
		block()
	}
}
