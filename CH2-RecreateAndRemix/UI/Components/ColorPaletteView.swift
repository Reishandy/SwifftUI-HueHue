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
	
	@State private var copiedStatuses: [String: Bool] = [:]
	
	var body: some View {
		VStack {
			if colorPaletteHex.isEmpty {
				EmptyStateView(
					iconName: "swatchpalette",
					title: "No Color Palette",
					description: "No colors to show, please wait for the categorization."
				)
			} else {
				Text("Color Palette")
					.font(.title)
					.bold()
					.padding(.vertical, 12)
				
				ForEach(colorPaletteHex, id: \..self) { colorHex in
					let shouldUseWhite = shouldUseWhiteText(onHex: colorHex)
					let color = UIColor(hex: colorHex) ?? UIColor.gray
					
					ZStack {
						RoundedRectangle(cornerRadius: 20)
							.foregroundStyle(Color(color))
						
						HStack() {
							VStack(alignment: .leading) {
								if isFullScreen {
									Text(color.descriptiveName)
										.foregroundStyle(shouldUseWhite ?? false ? .white : .black)
										.font(.title3)
										.bold()
										.opacity(0.8)
										.padding(.top, 16)
									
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
								HStack {
									Text(copiedStatuses[colorHex] ?? false ? "Copied" : "Copy")
									
									Image(systemName: copiedStatuses[colorHex] ?? false ? "checkmark.circle" : "document.on.document")
										.contentTransition(.symbolEffect(.replace.magic(fallback: .downUp.byLayer), options: .nonRepeating))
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
						copyColorHex(colorHex: colorHex)
					}
					.padding(.top, isFullScreen ? 4 : -8)
				}
			}
		}
		.padding()
	}
	
	private func copyColorHex(colorHex: String) {
		withAnimation {
			UIPasteboard.general.string = colorHex
			copiedStatuses[colorHex] = true
		}
		
		DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
			withAnimation {
				copiedStatuses[colorHex] = false
			}
		}
	}
}

#Preview("Normal") {
	@Previewable @State var isSheetPresented: Bool = true
	@Previewable @State var currentSheetDetent: PresentationDetent = .large
	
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

#Preview("Empty") {
	@Previewable @State var isSheetPresented: Bool = true
	@Previewable @State var currentSheetDetent: PresentationDetent = .large
	
	VStack {
		Button("toggle sheet") {
			isSheetPresented = true
		}
		.buttonStyle(.glassProminent)
	}
	.sheet(isPresented: $isSheetPresented) {
		ColorPaletteView(
			colorPaletteHex: [],
			isFullScreen: currentSheetDetent == .large ? true : false
		)
		.presentationDetents([.medium, .large], selection: $currentSheetDetent)
	}
}
