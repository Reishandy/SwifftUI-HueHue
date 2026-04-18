//
//  PhotoSource.swift
//  CH2-RecreateAndRemix
//
//  Created by Muhammad Akbar Reishandy on 18/04/26.
//

import Foundation
import SwiftUI
import Photos

enum PhotoSource: Identifiable, Equatable, Hashable {
    var id: String {
        switch self {
        case .real(let asset):
            return asset.localIdentifier
        case .dummy(_, let id):
            return id
        }
    }
    
    case real(PHAsset)
    case dummy(UIImage, String)
}
