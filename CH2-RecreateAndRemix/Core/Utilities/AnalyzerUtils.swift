//
//  AnalyzerUtils.swift
//  CH2-RecreateAndRemix
//
//  Created by Muhammad Akbar Reishandy on 22/04/26.
//

import Foundation
import SwiftUI
import ColorKit
import simd

nonisolated func analyzeImage(image: UIImage, k: Int = 8) -> (category: PhotoCategory, colorPaletteHex: [String], density: [(hex: String, percentage: Double)]) {
	guard let rgbVectors = extractRGBVectors(from: image) else {
		return (.uncategorized, [], [])
	}
	
	let labVectors = rgbVectors.map { rgbToLab($0) }
	
	let clusters = runKMeansPlusPlus(pixels: labVectors, k: k)
	
	let sortedClusters = clusters.sorted { $0.count > $1.count }
	
	let totalPixels = Double(rgbVectors.count)
	var density: [(hex: String, percentage: Double)] = []
	var topColors: [String] = []
	
	for cluster in sortedClusters {
		let rgb = labToRgb(cluster.centroid)
		let hex = rgbToHex(rgb)
		let percentage = Double(cluster.count) / totalPixels
		
		density.append((hex: hex, percentage: percentage))
		
		if topColors.count < 5 {
			topColors.append(hex)
		}
	}
	
	let primaryColor = averageColor(from: topColors)
	let imageCategory = categorizeColor(colorHex: primaryColor ?? "")
	
	return (imageCategory, topColors, density)
}

nonisolated func categorizeColor(colorHex: String) -> PhotoCategory {
	guard let color = UIColor(hex: colorHex) else { return .uncategorized }
	
	var hue: CGFloat = 0
	var saturation: CGFloat = 0
	var brightness: CGFloat = 0
	var alpha: CGFloat = 0
	
	color.getHue(&hue, saturation: &saturation, brightness: &brightness, alpha: &alpha)
	
	let h = hue * 360.0
	let s = saturation * 100.0
	let b = brightness * 100.0
	
	if b < 15.0 {
		return .black
	}
	
	if s < 10.0 && b > 90.0 {
		return .white
	}
	
	if s < 15.0 {
		return .gray
	}
	
	switch h {
	case 0..<15:    return .red
	case 15..<45:   return .orange
	case 45..<65:   return .yellow
	case 65..<160:  return .green
	case 160..<200: return .cyan
	case 200..<260: return .blue
	case 260..<300: return .purple
	case 300..<345: return .pink
	case 345...360: return .red
	default:        return .uncategorized
	}
}

nonisolated func runKMeansPlusPlus(pixels: [simd_float3], k: Int, maxIterations: Int = 20) -> [(centroid: simd_float3, count: Int)] {
	guard !pixels.isEmpty, k > 0 else { return [] }
	
	var centroids = [simd_float3]()
	centroids.reserveCapacity(k)
	centroids.append(pixels.randomElement()!)
	
	for _ in 1..<k {
		var distances = [Float](repeating: 0.0, count: pixels.count)
		var totalDist: Double = 0.0
		
		for i in 0..<pixels.count {
			var minSq: Float = .greatestFiniteMagnitude
			for c in centroids {
				let d = simd_distance_squared(pixels[i], c)
				if d < minSq { minSq = d }
			}
			distances[i] = minSq
			totalDist += Double(minSq)
		}
		
		if totalDist <= 0.0 {
			centroids.append(pixels.randomElement()!)
			continue
		}
		
		let target = Double.random(in: 0..<totalDist)
		var cumulative: Double = 0.0
		var selectedIndex = pixels.count - 1
		
		for i in 0..<pixels.count {
			cumulative += Double(distances[i])
			if cumulative >= target {
				selectedIndex = i
				break
			}
		}
		centroids.append(pixels[selectedIndex])
	}
	
	var clusterCounts = [Int](repeating: 0, count: k)
	
	for _ in 0..<maxIterations {
		var newCentroids = [simd_float3](repeating: simd_float3(0,0,0), count: k)
		var newCounts = [Int](repeating: 0, count: k)
		var maxMovement: Float = 0.0
		
		for pixel in pixels {
			var minDist: Float = .greatestFiniteMagnitude
			var bestIdx = 0
			for i in 0..<k {
				let d = simd_distance_squared(pixel, centroids[i])
				if d < minDist {
					minDist = d
					bestIdx = i
				}
			}
			newCentroids[bestIdx] += pixel
			newCounts[bestIdx] += 1
		}
		
		for i in 0..<k {
			if newCounts[i] > 0 {
				let updated = newCentroids[i] / Float(newCounts[i])
				let movement = simd_distance(centroids[i], updated)
				if movement > maxMovement { maxMovement = movement }
				centroids[i] = updated
			}
		}
		
		clusterCounts = newCounts
		if maxMovement < 0.01 { break }
	}
	
	var results: [(centroid: simd_float3, count: Int)] = []
	for i in 0..<k {
		if clusterCounts[i] > 0 {
			results.append((centroid: centroids[i], count: clusterCounts[i]))
		}
	}
	
	return results
}
