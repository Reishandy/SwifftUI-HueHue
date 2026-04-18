//
//  PhotoItemView.swift
//  CH2-RecreateAndRemix
//
//  Created by Muhammad Akbar Reishandy on 17/04/26.
//

import SwiftUI
import Photos

struct PhotoItemView: View {
    let photoSource: PhotoSource
    var frameHeight: CGFloat = 130
    var assetDeliveryMode: PHImageRequestOptionsDeliveryMode = .highQualityFormat
    var assetTargetSize: CGSize = PHImageManagerMaximumSize
    
    @State private var imageToShow: UIImage?
    
    var body: some View {
        Color.gray.opacity(0.6)
            .aspectRatio(contentMode: .fill)
            .overlay {
                if let imageToShow {
                    Image(uiImage: imageToShow)
                        .resizable()
                        .scaledToFill()
                } else {
                    ProgressView()
                }
            }
            .frame(height: frameHeight)
            .clipShape(RoundedRectangle(cornerRadius: 4))
            .task {
                await populateImageToShow()
            }
    }
    
    private func populateImageToShow() async {
        switch photoSource {
        case .real(let asset):
            self.imageToShow = await fetchImage(
                asset: asset,
                deliveryMode: assetDeliveryMode,
                targetSize: assetTargetSize
            )
        case .dummy(let uiImage, _):
            self.imageToShow = uiImage
        }
    }
    
    
}

#Preview {
    PhotoItemView(photoSource: PhotoSource.dummy(UIImage(named: "placeholder")!, "id"))
}
