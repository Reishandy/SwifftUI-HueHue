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
					ColorCardView(
						colorHex: colorHex,
						isFullScreen: isFullScreen,
						isCopied: copiedStatuses[colorHex] ?? false
					)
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
