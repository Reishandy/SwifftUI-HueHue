	//
	//  AppStateManager.swift
	//  CH2-RecreateAndRemix
	//
	//  Created by Muhammad Akbar Reishandy on 20/04/26.
	//

import Foundation
import SwiftData
import Photos

@MainActor
@Observable
class AppStateManager: NSObject, PHPhotoLibraryChangeObserver {
	let modelContainer: ModelContainer
	let modelContext: ModelContext
	
	private let metadataSyncWorker: MetadataSyncWorker
	
	var authStatus: PHAuthorizationStatus = .notDetermined
	var photoSources: [PhotoSource] = []
	var isCategorizing: Bool =  false
	
	private var needsAnotherCategorizingPass: Bool = false
	
	init(photoSourcesOverride: [PhotoSource]? = nil) {
		do {
			self.modelContainer = try ModelContainer(for: PhotoMetadata.self)
			self.modelContext = modelContainer.mainContext
		} catch {
			fatalError("Failed to initialize SwiftData: \(error)")
		}
		
		self.metadataSyncWorker = MetadataSyncWorker(modelContainer: modelContainer)
		
		super.init()
		
		if let photoSourcesOverride {
			self.authStatus = .authorized
			self.photoSources = photoSourcesOverride
			return
		}
		
		Task {
			// Check every app load
			await self.checkAndRequestAccess()
			
			if self.authStatus == .authorized || self.authStatus == .limited {
				await self.fetchSycnAndCategorizePhotos()
				PHPhotoLibrary.shared().register(self)
			}
		}
	}
	
	deinit {
		PHPhotoLibrary.shared().unregisterChangeObserver(self)
	}
	
	/*
	 So,I made this function (override?) nonisoated since the deinit unregister
	 complains that I am handing of the self main actor to a non main actor environment.
	 
	 The warning:1
	 Main actor-isolated conformance of 'PhotoLibraryManager' to 'PHPhotoLibraryChangeObserver'
	 cannot be used in nonisolated context; this is an error in the Swift 6 language mode
	 
	 by making this function (from PHPhotoLibraryChangeObserver) nonisolated, I am telling that
	 this function can be accessed outside the main thread (cause it will be accceessed in bg).
	 nonisolated means that it can be run on any thread, and after getting called I will run
	 a task in main actor / thread to fetch the photos which in turns update the list of photos.
	 
	 This is for thread safety.
	 You can read more with the keyword "Swift Concurrency", or just "Swift nonisolated and Tasks"
	 
	 P.S. this is the first time I encountered nonisolated so hence why the explanation is here :3
	 
	 ^ Rei
	 */
	nonisolated func photoLibraryDidChange(_ changeInstance: PHChange) {
		print("> photoLibraryDidChange triggered")
		
		Task { @MainActor in
			await self.fetchSycnAndCategorizePhotos()
		}
	}
	
	private func fetchSycnAndCategorizePhotos() async {
		print("> fetchSycnAndCategorizePhotos triggered")
		
		self.photoSources = await self.fetchPhotos()
		
		do {
			try await self.metadataSyncWorker.syncMetadata(photoSources: self.photoSources)
			
			try await self.categorizePhotos()
		} catch {
			print("> Something went wrong while triggering worker: \(error)")
		}
	}
	
	private func checkAndRequestAccess() async {
		self.authStatus = PHPhotoLibrary.authorizationStatus(for: .readWrite)
		
		if self.authStatus == .notDetermined {
			self.authStatus = await PHPhotoLibrary.requestAuthorization(for: .readWrite)
		}
	}
	
	private func fetchPhotos() async -> [PhotoSource] {
		let taskResult = await Task.detached(priority: .userInitiated) {
			let fetchOptions = PHFetchOptions()
			fetchOptions.sortDescriptors = [NSSortDescriptor(key: "creationDate", ascending: false)]
			
			let fetchResult = PHAsset.fetchAssets(with: .image, options: fetchOptions)
			
			var fetchedPhotos: [PhotoSource] = []
			fetchResult.enumerateObjects { asset, _, _ in
				fetchedPhotos.append(.real(asset))
			}
			return fetchedPhotos
		}.value
		
		self.photoSources = taskResult
		
		return taskResult
	}
	
	private func categorizePhotos() async throws {
		if self.isCategorizing {
			self.needsAnotherCategorizingPass = true
			return
		}
		
		self.isCategorizing = true
		
		repeat {
			self.needsAnotherCategorizingPass = false
			
			// TODO: Trigger the categorizer
			try await Task.sleep(for: .seconds(15))
			
		} while self.needsAnotherCategorizingPass
		
		self.isCategorizing = false
	}
}
