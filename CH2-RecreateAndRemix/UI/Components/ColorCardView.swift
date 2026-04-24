//
//  ColorCardView.swift
//  CH2-RecreateAndRemix
//
//  Created by Muhammad Akbar Reishandy on 24/04/26.
//

import SwiftUI

struct ColorCardView: View {
	let colorHex: String
	let isFullScreen: Bool
	let isCopied: Bool
	
	private var shouldUseWhite: Bool {
		shouldUseWhiteText(onHex: colorHex) ?? false
	}
	private var color: UIColor {
		UIColor(hex: colorHex) ?? UIColor.gray
	}
	
    var body: some View {
		ZStack {
			RoundedRectangle(cornerRadius: 20)
				.foregroundStyle(Color(color))
			
			HStack() {
				VStack(alignment: .leading) {
					if isFullScreen {
						Text(color.descriptiveName)
							.foregroundStyle(shouldUseWhite ? .white : .black)
							.font(.title3)
							.bold()
							.opacity(0.8)
							.padding(.top, 16)
						
						Spacer()
					}
					
					Text(colorHex.uppercased())
						.font(.title3)
						.bold()
						.foregroundStyle(shouldUseWhite ? .white : .black)
				}
				.padding(.leading, 20)
				.padding(.bottom, isFullScreen ? 14 : 0)
				
				Spacer()
				
				VStack(alignment: .trailing) {
					HStack {
						Text(isCopied ? "Copied" : "Copy")
						
						Image(systemName: isCopied ? "checkmark.circle" : "document.on.document")
							.contentTransition(.symbolEffect(.replace.magic(fallback: .downUp.byLayer), options: .nonRepeating))
					}
					.foregroundStyle(shouldUseWhite ? .white : .black)
					.padding(.top, isFullScreen ? 16 : 0)
					
					if isFullScreen {
						Spacer()
					}
					
					if isFullScreen, let rgb = hexToRGB(colorHex) {
						Text("RGB(\(rgb.r), \(rgb.g), \(rgb.b))")
							.font(.caption)
							.foregroundStyle(shouldUseWhite ? .white : .black)
							.opacity(0.8)
					}
					
					if isFullScreen, let cmyk = hexToCMYK(colorHex) {
						Text("CMYK(\(cmyk.c), \(cmyk.m), \(cmyk.y), \(cmyk.k))")
							.font(.caption)
							.foregroundStyle(shouldUseWhite ? .white : .black)
							.opacity(0.8)
					}
				}
				.padding(.trailing, 20)
				.padding(.bottom, isFullScreen ? 14 : 0)
			}
		}
    }
}

#Preview("Small") {
    ColorCardView(
		colorHex: "FF69B4", isFullScreen: false, isCopied: false
	)
	.frame(maxHeight: 80)
}

#Preview("Large") {
	ColorCardView(
		colorHex: "FF69B4", isFullScreen: true, isCopied: false
	)
	.frame(maxHeight: 150)
}

#Preview("LargeCopied") {
	ColorCardView(
		colorHex: "FF69B4", isFullScreen: true, isCopied: true
	)
	.frame(maxHeight: 150)
}
