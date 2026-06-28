// Medicine.swift
// SkinSense

import Foundation

struct Medicine: Identifiable, Hashable {
    let id: String
    let name: String
    let type: MedicineType
    let dosage: String
    let howToUse: String
    let warnings: [String]

    enum MedicineType: String {
        case topical    = "Obat Oles"
        case oral       = "Obat Minum"
        case supplement = "Suplemen"
    }
}

// MARK: - Medicine Database per Disease Label

extension Medicine {

    static let byDisease: [String: [Medicine]] = [

        "Acne": [
            Medicine(
                id: "acne-1",
                name: "Benzoyl Peroxide 2.5–5%",
                type: .topical,
                dosage: "1–2x sehari",
                howToUse: "Cuci muka terlebih dahulu. Oleskan tipis-tipis pada area berjerawat. Mulai dengan konsentrasi 2.5% untuk kulit sensitif.",
                warnings: ["Dapat menyebabkan kulit kering dan mengelupas", "Hindari area sekitar mata dan bibir", "Bisa memutihkan kain — hati-hati saat pakai"]
            ),
            Medicine(
                id: "acne-2",
                name: "Salicylic Acid 0.5–2%",
                type: .topical,
                dosage: "1–2x sehari",
                howToUse: "Oleskan pada area berjerawat setelah membersihkan wajah. Bisa dalam bentuk toner atau spot treatment.",
                warnings: ["Hindari penggunaan berlebihan karena dapat mengiritasi", "Jangan digunakan pada kulit yang terluka", "Tidak untuk anak di bawah 2 tahun"]
            ),
            Medicine(
                id: "acne-3",
                name: "Cetirizine 10mg (jika gatal)",
                type: .oral,
                dosage: "1x sehari (malam)",
                howToUse: "Minum 1 tablet setelah makan malam. Hanya jika disertai rasa gatal.",
                warnings: ["Dapat menyebabkan kantuk", "Hindari mengemudi setelah konsumsi"]
            )
        ],

        "Infestations_Bites": [
            Medicine(
                id: "bite-1",
                name: "Hydrocortisone Cream 1%",
                type: .topical,
                dosage: "2–3x sehari",
                howToUse: "Oleskan tipis pada area yang gatal dan kemerahan. Gunakan maksimal 7 hari berturut-turut.",
                warnings: ["Jangan digunakan pada wajah lebih dari 5 hari", "Hindari jika ada infeksi pada kulit", "Tidak untuk anak di bawah 2 tahun tanpa petunjuk dokter"]
            ),
            Medicine(
                id: "bite-2",
                name: "Cetirizine 10mg",
                type: .oral,
                dosage: "1x sehari",
                howToUse: "Minum 1 tablet untuk mengurangi reaksi alergi dan gatal akibat gigitan.",
                warnings: ["Dapat menyebabkan kantuk", "Hindari konsumsi alkohol bersamaan"]
            ),
            Medicine(
                id: "bite-3",
                name: "Calamine Lotion",
                type: .topical,
                dosage: "Sesuai kebutuhan",
                howToUse: "Oleskan langsung pada area gigitan untuk meredakan gatal dan kemerahan. Biarkan mengering.",
                warnings: ["Hanya untuk pemakaian luar", "Jauhkan dari jangkauan anak kecil"]
            )
        ],

        "Moles": []
        // Moles: TreatmentLevel.none — no medicine needed
    ]

    /// Get medicine recommendations for a given disease label
    static func medicines(for label: String) -> [Medicine] {
        return byDisease[label] ?? []
    }
}
