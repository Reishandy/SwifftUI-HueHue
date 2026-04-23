//
//  ColorPaletteView.swift
//  CH2-RecreateAndRemix
//
//  Created by Muhammad Akbar Reishandy on 23/04/26.
//

import SwiftUI

struct ColorPaletteView: View {
	let colorPaletteHex: [String]
	let isFullScreen: Bool
	
	var body: some View {
		VStack {
			Text("Color Palette")
				.font(.title)
				.bold()
				.padding(.vertical, 12)
			
			ForEach(colorPaletteHex, id: \..self) { colorHex in
				let shouldUseWhite = shouldUseWhiteText(onHex: colorHex)
				@State var copied = false
				// TODO: Animation on copied
				
				ZStack {
					RoundedRectangle(cornerRadius: 20)
						.foregroundStyle(Color(UIColor(hex: colorHex) ?? UIColor.gray))
					
					HStack() {
						VStack(alignment: .leading) {
							if isFullScreen {
								Spacer()
							}
							
							Text(colorHex.uppercased())
								.font(.title3)
								.bold()
								.foregroundStyle(shouldUseWhite ?? false ? .white : .black)
						}
						.padding(.leading, 20)
						.padding(.bottom, isFullScreen ? 14 : 0)
						
						Spacer()
						
						VStack(alignment: .trailing) {
							Button("Copy", systemImage: "document.on.document") {
								UIPasteboard.general.string = colorHex
								copied = true
							}
							.foregroundStyle(shouldUseWhite ?? false ? .white : .black)
							.padding(.top, isFullScreen ? 16 : 0)
							
							if isFullScreen {
								Spacer()
							}
							
							if isFullScreen, let rgb = hexToRGB(colorHex) {
								Text("RGB(\(rgb.r), \(rgb.g), \(rgb.b))")
									.font(.caption)
									.foregroundStyle(shouldUseWhite ?? false ? .white : .black)
									.opacity(0.8)
							}
							
							if isFullScreen, let cmyk = hexToCMYK(colorHex) {
								Text("CMYK(\(cmyk.c), \(cmyk.m), \(cmyk.y), \(cmyk.k))")
									.font(.caption)
									.foregroundStyle(shouldUseWhite ?? false ? .white : .black)
									.opacity(0.8)
							}
						}
						.padding(.trailing, 20)
						.padding(.bottom, isFullScreen ? 14 : 0)
					}
				}
				.onTapGesture {
					// For accessability
					UIPasteboard.general.string = colorHex
					copied = true
				}
				.padding(.top, isFullScreen ? 4 : -8)
			}
		}
		.padding()
	}
}

#Preview {
	@Previewable @State var isSheetPresented: Bool = true
	@Previewable @State var currentSheetDetent: PresentationDetent = .medium
	
	VStack {
		Button("toggle sheet") {
			isSheetPresented = true
		}
		.buttonStyle(.glassProminent)
	}
	.sheet(isPresented: $isSheetPresented) {
		ColorPaletteView(
			colorPaletteHex: [
				UIColor.red.hex,
				UIColor.blue.hex,
				UIColor.green.hex,
				UIColor.yellow.hex,
				"#F1B5CB"
			],
			isFullScreen: currentSheetDetent == .large ? true : false
		)
		.presentationDetents([.medium, .large], selection: $currentSheetDetent)
	}
}
