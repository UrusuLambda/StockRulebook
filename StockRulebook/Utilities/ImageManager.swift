//
//  ImageManager.swift
//  StockRulebook
//
//  Created by ThothChildren on 2025/10/26.
//

import UIKit
import CoreData

class ImageManager {
    static let shared = ImageManager()

    private init() {
        // Create images directory if it doesn't exist
        let imagesURL = getImagesDirectory()
        if !FileManager.default.fileExists(atPath: imagesURL.path) {
            try? FileManager.default.createDirectory(at: imagesURL, withIntermediateDirectories: true)
        }
    }

    private func getImagesDirectory() -> URL {
        let documentsURL = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
        return documentsURL.appendingPathComponent("TradeImages", isDirectory: true)
    }

    func saveImage(_ image: UIImage) -> String? {
        guard let imageData = image.jpegData(compressionQuality: 0.8) else { return nil }

        let fileName = "\(UUID().uuidString).jpg"
        let fileURL = getImagesDirectory().appendingPathComponent(fileName)

        do {
            try imageData.write(to: fileURL)
            return fileName
        } catch {
            print("Error saving image: \(error)")
            return nil
        }
    }

    func loadImage(fileName: String) -> UIImage? {
        let fileURL = getImagesDirectory().appendingPathComponent(fileName)

        guard FileManager.default.fileExists(atPath: fileURL.path) else {
            return nil
        }

        return UIImage(contentsOfFile: fileURL.path)
    }

    func deleteImage(fileName: String) {
        let fileURL = getImagesDirectory().appendingPathComponent(fileName)
        try? FileManager.default.removeItem(at: fileURL)
    }

    func createTradeImage(image: UIImage, orderIndex: Int32, trade: Trade, context: NSManagedObjectContext) -> TradeImage? {
        guard let fileName = saveImage(image) else { return nil }

        let tradeImage = TradeImage(context: context)
        tradeImage.id = UUID()
        tradeImage.fileName = fileName
        tradeImage.orderIndex = orderIndex
        tradeImage.createdAt = Date()
        tradeImage.trade = trade

        return tradeImage
    }

    func deleteTradeImage(_ tradeImage: TradeImage, context: NSManagedObjectContext) {
        if let fileName = tradeImage.fileName {
            deleteImage(fileName: fileName)
        }
        context.delete(tradeImage)
    }
}
