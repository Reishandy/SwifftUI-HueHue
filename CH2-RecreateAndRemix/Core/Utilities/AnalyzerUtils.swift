//
//  AnalyzerUtils.swift
//  CH2-RecreateAndRemix
//
//  Created by Muhammad Akbar Reishandy on 22/04/26.
//

import Foundation
import SwiftUI
import simd

nonisolated func analyzeImage(image: UIImage, clusters: Int = 5, chromaDifferenceTreshold: Float = 5.0, minCoveragePercentage: Float = 0.08) -> (category: PhotoCategory, colorPaletteHex: [String]) {
	guard let rgbVectors = extractRGBVectors(from: image) else {
		return (.uncategorized, [])
	}
	
	let labVectors = rgbVectors.map { rgbToLab($0) }
	
	let clusters = runKMeansPlusPlus(pixels: labVectors, k: clusters)
	
	let totalPixels = Float(clusters.reduce(0) { $0 + $1.count })
	
	let sortedClusters = clusters.sorted { clusterA, clusterB in
		let percentageA = Float(clusterA.count) / totalPixels
		let percentageB = Float(clusterB.count) / totalPixels
		
		let isAValid = percentageA >= minCoveragePercentage
		let isBValid = percentageB >= minCoveragePercentage
		
		if isAValid && !isBValid { return true }
		if !isAValid && isBValid { return false }
		
		let a1 = clusterA.centroid.y
		let b1 = clusterA.centroid.z
		let chroma1 = sqrt((a1 * a1) + (b1 * b1))
		
		let a2 = clusterB.centroid.y
		let b2 = clusterB.centroid.z
		let chroma2 = sqrt((a2 * a2) + (b2 * b2))
		
		let chromaDiff = abs(chroma1 - chroma2)
		
		if chromaDiff < chromaDifferenceTreshold {
			return clusterA.count > clusterB.count
		}
		
		return chroma1 > chroma2
	}
	
	var colors: [String] = []
	
	for cluster in sortedClusters {
		let rgb = labToRgb(cluster.centroid)
		let hex = rgbToHex(rgb)
		
		colors.append(hex)
	}
	
	let imageCategory = categorizeColor(colorHex: colors.first ?? "")
	
	return (imageCategory, colors)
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
	
	if b < 20.0 {
		return .black
	}
	
	if s < 8 && b > 93 {
		return .white
	}
	
	if s < 15.0 {
		return .gray
	}
	
	if (h >= 325 || h <= 2) && s < 50 && b >= 50 {
		return .pink
	}
	
	if h >= 8 && h <= 47 {
		if h <= 36 && b < 66 && s >= 25 && s < 75 {
			return .brown
		}
		if h <= 45 && s < 35 && b < 96 {
			return .brown
		}
		if h > 36 && h <= 55 && b < 47 {
			return .brown
		}
	}
	
	if h < 22 && b < 83 && s >= 15 && s <= 55 {
		return .brown
	}
	
	if h > 45 && h < 65 && b < 20 {
		return .green
	}
	
	switch h {
	case 0..<15:    return .red
	case 15..<38:   return .orange
	case 38..<55:   return .yellow
	case 55..<170:  return .green
	case 170..<260: return .blue
	case 260..<330: return .purple
	case 330...360: return .red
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
