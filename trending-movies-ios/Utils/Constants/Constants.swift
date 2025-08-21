//
//  Constants.swift
//  trending-movies-ios
//
//  Created by Harvin Shibu on 21/08/25.
//

import Foundation
import SwiftUI

struct Constants{
    static let screenWidth = UIScreen.main.bounds.width
    static let screenHeight = UIScreen.main.bounds.height
    
    static func screenDynamicHeight(percent: Double) -> CGFloat {
        return screenHeight * (percent/100)
    }
    static func screenDynamicWidth(percent: Double) -> CGFloat {
        return screenWidth * (percent/100)
    }
}
