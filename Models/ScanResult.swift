// ScanResult.swift
// SkinSense

import Foundation

struct ScanResult: Identifiable, Hashable {
    let id: String
    let disease: SkinDisease
    let confidence: Double          // 0.0 – 1.0 from Core ML
    let medicines: [Medicine]
    let aiExplanation: String
    let scannedAt: Date
    var selectedHospitalId: String?
    var feedback: UserFeedback?
}

extension ScanResult {
    static let dummy = ScanResult(
        id: "scan-preview",
        disease: .dummy,
        confidence: 0.91,
        medicines: Medicine.medicines(for: "Acne"),
        aiExplanation: "Jerawat (Acne Vulgaris) adalah kondisi kulit yang sangat umum. Ini terjadi ketika folikel rambut tersumbat oleh minyak berlebih dan sel kulit mati.\n\nKabar baiknya — jerawat bisa ditangani sendiri dengan produk yang tepat. Konsisten adalah kuncinya: gunakan obat secara teratur dan hindari memencet jerawat agar tidak meninggalkan bekas.",
        scannedAt: Date(),
        selectedHospitalId: nil,
        feedback: nil
    )

    static let dummyHistory: [ScanResult] = [
        ScanResult(
            id: "scan-001",
            disease: SkinDisease.from(label: "Acne"),
            confidence: 0.91,
            medicines: Medicine.medicines(for: "Acne"),
            aiExplanation: "Jerawat adalah kondisi umum yang bisa ditangani mandiri.",
            scannedAt: Calendar.current.date(byAdding: .day, value: -2, to: Date())!,
            selectedHospitalId: nil,
            feedback: nil
        ),
        ScanResult(
            id: "scan-002",
            disease: SkinDisease.from(label: "Eczema"),
            confidence: 0.84,
            medicines: [],
            aiExplanation: "Eksim memerlukan penanganan dokter untuk diagnosis yang tepat.",
            scannedAt: Calendar.current.date(byAdding: .day, value: -8, to: Date())!,
            selectedHospitalId: "h1",
            feedback: UserFeedback(id: "fb1", scanResultId: "scan-002", rating: 4, comment: "Sangat membantu!", submittedAt: Date(), isHelpful: true)
        ),
        ScanResult(
            id: "scan-003",
            disease: SkinDisease.from(label: "Moles"),
            confidence: 0.78,
            medicines: [],
            aiExplanation: "Tahi lalat umumnya tidak berbahaya. Pantau perubahan bentuk dan warna.",
            scannedAt: Calendar.current.date(byAdding: .day, value: -15, to: Date())!,
            selectedHospitalId: nil,
            feedback: nil
        )
    ]
}
