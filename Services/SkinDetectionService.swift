// SkinDetectionService.swift
// SkinSense
// Uses SkinDisease.mlpackage via SkinClassifier

import UIKit

class SkinDetectionService {
    static let shared = SkinDetectionService()
    private init() {}

    func detect(image: UIImage) async throws -> ScanResult {
        // Run Core ML classification
        let predictions = try await SkinClassifier.shared.classify(image: image)

        guard let top = predictions.first else {
            throw SkinClassifier.ClassifierError.noResults
        }

        let label      = top.label
        let confidence = top.confidence
        let disease    = SkinDisease.from(label: label)
        let medicines  = Medicine.medicines(for: label)
        let explanation = await GenAIService.shared.generateExplanation(
            for: disease.commonName,
            englishName: disease.englishName
        )

        return ScanResult(
            id: UUID().uuidString,
            disease: disease,
            confidence: confidence,
            medicines: medicines,
            aiExplanation: explanation,
            scannedAt: Date(),
            selectedHospitalId: nil,
            feedback: nil
        )
    }
}
