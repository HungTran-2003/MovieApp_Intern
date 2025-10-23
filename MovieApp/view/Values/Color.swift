//
//  Color.swift
//  MovieApp
//
//  Created by admin on 9/10/25.
//

import UIKit

class HexColor {
    let ORANGE = UIColor(hex: "#FF8700")
    let BACKGROUND = UIColor(hex: "#242A32")
    let darkNavyTransparent = UIColor(red: 32/255, green: 40/255, blue: 54/255, alpha: 0.32)
}

extension UIColor {
    convenience init(hex: String) {
        var cString = hex.trimmingCharacters(in: .whitespacesAndNewlines).uppercased()
        if cString.hasPrefix("#") { cString.removeFirst() }
        
        var rgbValue: UInt64 = 0
        Scanner(string: cString).scanHexInt64(&rgbValue)
        
        self.init(
            red: CGFloat((rgbValue & 0xFF0000) >> 16) / 255.0,
            green: CGFloat((rgbValue & 0x00FF00) >> 8) / 255.0,
            blue: CGFloat(rgbValue & 0x0000FF) / 255.0,
            alpha: 1.0
        )
    }
}

