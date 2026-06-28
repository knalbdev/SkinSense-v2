// SkinClassifier.swift
// SkinSense
// Wraps SkinDisease.mlpackage using Vision framework

import Vision
import UIKit
import CoreML

class SkinClassifier {
    static let shared = SkinClassifier()
    private var model: VNCoreMLModel?

    private init() {
        setupModel()
    }

    // MARK: - Setup

    private func setupModel() {
        guard let modelURL = Bundle.main.url(
            forResource: "SkinDisease",
            withExtension: "mlpackage"
        ) else {
            print("⚠️ SkinDisease.mlpackage not found in bundle")
            return
        }

        do {
            let config = MLModelConfiguration()
            config.computeUnits = .all  // GPU + Neural Engine
            let mlModel = try MLModel(contentsOf: modelURL, configuration: config)
            model = try VNCoreMLModel(for: mlModel)
            print("✅ SkinDisease.mlpackage loaded successfully")
        } catch {
            print("❌ Failed to load model: \(error)")
        }
    }

    // MARK: - Classification

    /// Returns (label, confidence) sorted by confidence descending
    func classify(image: UIImage) async throws -> [(label: String, confidence: Double)] {
        guard let model = model else {
            throw ClassifierError.modelNotLoaded
        }

        guard let cgImage = image.cgImage else {
            throw ClassifierError.invalidImage
        }

        return try await withCheckedThrowingContinuation { continuation in
            let request = VNCoreMLRequest(model: model) { request, error in
                if let error = error {
                    continuation.resume(throwing: error)
                    return
                }

                guard let results = request.results as? [VNClassificationObservation],
                      !results.isEmpty else {
                    continuation.resume(throwing: ClassifierError.noResults)
                    return
                }

                let sorted = results
                    .sorted { $0.confidence > $1.confidence }
                    .map { (label: $0.identifier, confidence: Double($0.confidence)) }

                continuation.resume(returning: sorted)
            }

            // Crop to center square — important for skin image classification
            request.imageCropAndScaleOption = .centerCrop

            let handler = VNImageRequestHandler(cgImage: cgImage, options: [:])
            do {
                try handler.perform([request])
            } catch {
                continuation.resume(throwing: error)
            }
        }
    }

    // MARK: - Errors

    enum ClassifierError: LocalizedError {
        case modelNotLoaded
        case invalidImage
        case noResults

        var errorDescription: String? {
            switch self {
            case .modelNotLoaded: return "Model belum berhasil dimuat"
            case .invalidImage:   return "Gambar tidak valid"
            case .noResults:      return "Model tidak menghasilkan prediksi"
            }
        }
    }
}
