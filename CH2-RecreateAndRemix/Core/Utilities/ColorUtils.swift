//
//  ColorUtils.swift
//  CH2-RecreateAndRemix
//
//  Created by Muhammad Akbar Reishandy on 21/04/26.
//

import Foundation
import UIKit
import simd

nonisolated func extractRGBVectors(from image: UIImage) -> [simd_float3]? {
	guard let cgImage = image.cgImage,
		  let dataProvider = cgImage.dataProvider,
		  let data = dataProvider.data else {
		return nil
	}
	
	let length = CFDataGetLength(data)
	let rawData = CFDataGetBytePtr(data)!
	
	var vectors = [simd_float3]()
	vectors.reserveCapacity(length / 4)
	
	let bitsPerPixel = cgImage.bitsPerPixel
	let bytesPerPixel = bitsPerPixel / 8
	
	let bitmapInfo = cgImage.bitmapInfo
	let isBGRA = bitmapInfo.contains(.byteOrder32Little)
	
	for i in stride(from: 0, to: length, by: bytesPerPixel) {
		let rIndex = isBGRA ? i + 2 : i
		let gIndex = i + 1
		let bIndex = isBGRA ? i : i + 2
		let aIndex = i + 3
		
		if rawData[aIndex] < 255 { continue }
		
		let r = Float(rawData[rIndex]) / 255.0
		let g = Float(rawData[gIndex]) / 255.0
		let b = Float(rawData[bIndex]) / 255.0
		
		vectors.append(simd_float3(r, g, b))
	}
	
	return vectors
}

nonisolated func rgbToLab(_ rgb: simd_float3) -> simd_float3 {
	func unGamma(_ c: Float) -> Float {
		return c <= 0.04045 ? c / 12.92 : pow((c + 0.055) / 1.055, 2.4)
	}
	
	let linearR = unGamma(rgb.x) * 100.0
	let linearG = unGamma(rgb.y) * 100.0
	let linearB = unGamma(rgb.z) * 100.0
	
	let x = linearR * 0.4124564 + linearG * 0.3575761 + linearB * 0.1804375
	let y = linearR * 0.2126729 + linearG * 0.7151522 + linearB * 0.0721750
	let z = linearR * 0.0193339 + linearG * 0.1191920 + linearB * 0.9503041
	
	let refX: Float = 95.047
	let refY: Float = 100.000
	let refZ: Float = 108.883
	
	func f(_ t: Float) -> Float {
		return t > 0.008856 ? cbrt(t) : (7.787 * t) + (16.0 / 116.0)
	}
	
	let fx = f(x / refX)
	let fy = f(y / refY)
	let fz = f(z / refZ)
	
	let L = (116.0 * fy) - 16.0
	let a = 500.0 * (fx - fy)
	let b = 200.0 * (fy - fz)
	
	return simd_float3(L, a, b)
}

nonisolated func labToRgb(_ lab: simd_float3) -> simd_float3 {
	let L = lab.x
	let A = lab.y
	let B = lab.z
	
	let refX: Float = 95.047
	let refY: Float = 100.000
	let refZ: Float = 108.883
	
	let fy = (L + 16.0) / 116.0
	let fx = A / 500.0 + fy
	let fz = fy - B / 200.0
	
	func invF(_ t: Float) -> Float {
		let t3 = t * t * t
		return t3 > 0.008856 ? t3 : (t - 16.0 / 116.0) / 7.787
	}
	
	let x = invF(fx) * refX
	let y = invF(fy) * refY
	let z = invF(fz) * refZ
	
	let xNorm = x / 100.0
	let yNorm = y / 100.0
	let zNorm = z / 100.0
	
	let linearR = xNorm * 3.2404542 + yNorm * -1.5371385 + zNorm * -0.4985314
	let linearG = xNorm * -0.9692660 + yNorm * 1.8760108 + zNorm * 0.0415560
	let linearB = xNorm * 0.0556434 + yNorm * -0.2040259 + zNorm * 1.0572252
	
	func applyGamma(_ c: Float) -> Float {
		if c <= 0.0031308 {
			return 12.92 * c
		} else {
			return 1.055 * pow(c, 1.0 / 2.4) - 0.055
		}
	}
	
	let r = simd_clamp(applyGamma(linearR), 0.0, 1.0)
	let g = simd_clamp(applyGamma(linearG), 0.0, 1.0)
	let b = simd_clamp(applyGamma(linearB), 0.0, 1.0)
	
	return simd_float3(r, g, b)
}

nonisolated func rgbToHex(_ rgb: simd_float3) -> String {
	let r = Int(simd_clamp(rgb.x, 0.0, 1.0) * 255.0)
	let g = Int(simd_clamp(rgb.y, 0.0, 1.0) * 255.0)
	let b = Int(simd_clamp(rgb.z, 0.0, 1.0) * 255.0)
	
	return String(format: "#%02X%02X%02X", r, g, b)
}

nonisolated func hexToRGB(_ hex: String) -> (r: Int, g: Int, b: Int)? {
	let hexSanitized = hex.trimmingCharacters(in: .whitespacesAndNewlines).replacingOccurrences(of: "#", with: "")
	
	guard let rgb = Int(hexSanitized, radix: 16), hexSanitized.count == 6 else {
		return nil
	}
	
	let r = (rgb >> 16) & 0xFF
	let g = (rgb >> 8) & 0xFF
	let b = rgb & 0xFF
	
	return (r, g, b)
}

nonisolated func hexToCMYK(_ hex: String) -> (c: Int, m: Int, y: Int, k: Int)? {
	guard let (r, g, b) = hexToRGB(hex) else {
		return nil
	}
	
	let rNormalized = Double(r) / 255.0
	let gNormalized = Double(g) / 255.0
	let bNormalized = Double(b) / 255.0
	
	let k = 1.0 - max(rNormalized, gNormalized, bNormalized)
	
	if k == 1.0 {
		return (c: 0, m: 0, y: 0, k: 1)
	}
	
	let c = (1.0 - rNormalized - k) / (1.0 - k)
	let m = (1.0 - gNormalized - k) / (1.0 - k)
	let y = (1.0 - bNormalized - k) / (1.0 - k)
	
	return (
		c: Int(round(c * 100)),
		m: Int(round(m * 100)),
		y: Int(round(y * 100)),
		k: Int(round(k * 100))
	)
}

func shouldUseWhiteText(onHex hex: String) -> Bool? {
	guard let rgb = hexToRGB(hex) else {
		return nil
	}
	
	let brightness = (Double(rgb.r) * 299.0 + Double(rgb.g) * 587.0 + Double(rgb.b) * 114.0) / 1000.0
	
	// Use halfway to determine brightness
	return brightness < 128.0
}
