//
//  PhotoCategory.swift
//  CH2-RecreateAndRemix
//
//  Created by Muhammad Akbar Reishandy on 21/04/26.
//

import Foundation

enum PhotoCategory : String, Codable, CaseIterable {
    case black = "000000"
    case white = "ffffff"
    case gray = "7f7f7f"
    case brown = "996633"
    case red = "ff0000"
    case orange = "ff7f00"
    case yellow = "ffff00"
    case green = "00ff00"
    case blue = "0000ff"
    case purple = "7f007f"
    case uncategorized = "uncategorized"
}
