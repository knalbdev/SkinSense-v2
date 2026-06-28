// SkinDisease.swift
// SkinSense
// Labels from trained SkinDisease.mlpackage:
// Acne | Eczema | Infestations_Bites | Lupus | Moles | Rosacea | Vitiligo

import Foundation

// MARK: - Treatment Level

enum TreatmentLevel: String {
    case none           = "Tidak Perlu Penanganan"
    case selfMedication = "Penanganan Mandiri"
    case doctor         = "Butuh Dokter"
}

// MARK: - SkinDisease Model

struct SkinDisease: Identifiable, Hashable {
    let id: String
    let modelLabel: String        // exact string from mlpackage output
    let commonName: String        // bahasa Indonesia
    let englishName: String
    let treatmentLevel: TreatmentLevel
    let description: String
    let symptoms: [String]
    let recommendations: [String]
}

// MARK: - Disease Database (mapped from 7 mlpackage labels)

extension SkinDisease {

    /// Lookup disease info by the raw label string returned by Core ML
    static func from(label: String) -> SkinDisease {
        return database[label] ?? unknown(label: label)
    }

    private static func unknown(label: String) -> SkinDisease {
        SkinDisease(
            id: label,
            modelLabel: label,
            commonName: label,
            englishName: label,
            treatmentLevel: .doctor,
            description: "Kondisi kulit terdeteksi. Konsultasikan ke dokter untuk diagnosis yang lebih akurat.",
            symptoms: [],
            recommendations: ["Konsultasikan ke dokter spesialis kulit"]
        )
    }

    static let database: [String: SkinDisease] = [

        "Acne": SkinDisease(
            id: "acne",
            modelLabel: "Acne",
            commonName: "Jerawat",
            englishName: "Acne Vulgaris",
            treatmentLevel: .selfMedication,
            description: "Kondisi kulit akibat penyumbatan folikel rambut oleh minyak berlebih dan sel kulit mati. Sangat umum terjadi, terutama di area wajah, punggung, dan dada.",
            symptoms: [
                "Komedo hitam atau putih",
                "Papul merah yang nyeri",
                "Pustul berisi nanah",
                "Kulit berminyak berlebih"
            ],
            recommendations: [
                "Cuci muka 2x sehari dengan sabun lembut",
                "Hindari memencet atau memecah jerawat",
                "Gunakan produk skincare berlabel non-komedogenik",
                "Ganti sarung bantal secara rutin"
            ]
        ),

        "Eczema": SkinDisease(
            id: "eczema",
            modelLabel: "Eczema",
            commonName: "Eksim",
            englishName: "Eczema (Atopic Dermatitis)",
            treatmentLevel: .doctor,
            description: "Peradangan kulit kronis yang menyebabkan kulit kering, merah, dan sangat gatal. Sering berkaitan dengan alergi dan riwayat keluarga. Memerlukan penanganan dokter untuk pengelolaan jangka panjang.",
            symptoms: [
                "Kulit kering dan bersisik",
                "Gatal parah, terutama malam hari",
                "Bercak merah atau kecokelatan",
                "Kulit menebal atau pecah-pecah di area lipatan"
            ],
            recommendations: [
                "Segera konsultasikan ke dokter spesialis kulit",
                "Gunakan pelembap secara rutin setelah mandi",
                "Hindari sabun keras dan deterjen berbau",
                "Kenakan pakaian berbahan katun yang lembut"
            ]
        ),

        "Infestations_Bites": SkinDisease(
            id: "infestations_bites",
            modelLabel: "Infestations_Bites",
            commonName: "Gigitan / Infestasi Parasit",
            englishName: "Skin Infestations & Insect Bites",
            treatmentLevel: .selfMedication,
            description: "Reaksi kulit akibat gigitan serangga atau infestasi parasit seperti kutu, tungau, atau scabies. Umumnya menyebabkan gatal dan bentol pada area yang terkena.",
            symptoms: [
                "Bentol-bentol kecil yang gatal",
                "Kemerahan di sekitar area gigitan",
                "Rasa gatal yang memburuk malam hari (pada scabies)",
                "Garis halus di bawah kulit (terowongan tungau)"
            ],
            recommendations: [
                "Bersihkan area yang terkena dengan air dan sabun",
                "Oleskan krim antihistamin atau hidrokortison untuk gatal",
                "Cuci pakaian dan linen dengan air panas",
                "Konsultasi ke dokter jika gejala tidak membaik dalam 1 minggu"
            ]
        ),

        "Lupus": SkinDisease(
            id: "lupus",
            modelLabel: "Lupus",
            commonName: "Lupus Kulit",
            englishName: "Cutaneous Lupus",
            treatmentLevel: .doctor,
            description: "Kondisi autoimun yang menyerang kulit, ditandai dengan ruam berbentuk kupu-kupu di wajah. Memerlukan penanganan dokter segera karena bisa berkaitan dengan penyakit sistemik.",
            symptoms: [
                "Ruam merah berbentuk kupu-kupu di pipi dan hidung",
                "Sensitif terhadap sinar matahari",
                "Lesi cakram merah bersisik",
                "Rambut rontok",
                "Sariawan yang berulang"
            ],
            recommendations: [
                "Segera konsultasikan ke dokter spesialis",
                "Hindari paparan sinar matahari langsung",
                "Selalu gunakan tabir surya SPF 50+ saat keluar",
                "Catat perkembangan gejala untuk disampaikan ke dokter"
            ]
        ),

        "Moles": SkinDisease(
            id: "moles",
            modelLabel: "Moles",
            commonName: "Tahi Lalat",
            englishName: "Melanocytic Nevi (Moles)",
            treatmentLevel: .none,
            description: "Pertumbuhan kulit berpigmen yang umum dan biasanya tidak berbahaya. Sebagian besar tahi lalat bersifat jinak, namun perlu diawasi bila ada perubahan bentuk, ukuran, atau warna.",
            symptoms: [
                "Bercak atau tonjolan berpigmen cokelat/hitam",
                "Biasanya berukuran kurang dari 6mm",
                "Tepi yang teratur dan warna yang seragam",
                "Tidak nyeri (pada kondisi normal)"
            ],
            recommendations: [
                "Amati dengan aturan ABCDE: Asymmetry, Border, Color, Diameter, Evolving",
                "Segera periksa ke dokter jika tahi lalat berubah bentuk, warna, atau berdarah",
                "Lindungi dari paparan sinar matahari berlebih",
                "Lakukan pemeriksaan kulit rutin setahun sekali"
            ]
        ),

        "Rosacea": SkinDisease(
            id: "rosacea",
            modelLabel: "Rosacea",
            commonName: "Rosacea",
            englishName: "Rosacea",
            treatmentLevel: .doctor,
            description: "Kondisi kulit kronis yang menyebabkan kemerahan persisten di wajah, terutama di pipi, hidung, dagu, dan dahi. Sering disertai pembuluh darah yang terlihat dan terkadang jerawat.",
            symptoms: [
                "Kemerahan persisten di wajah",
                "Pembuluh darah kecil yang terlihat",
                "Benjolan merah mirip jerawat",
                "Kulit sensitif dan mudah terbakar",
                "Mata merah dan iritasi (pada beberapa kasus)"
            ],
            recommendations: [
                "Konsultasikan ke dokter spesialis kulit untuk penanganan tepat",
                "Identifikasi dan hindari pemicu: makanan pedas, alkohol, paparan panas",
                "Gunakan tabir surya setiap hari",
                "Gunakan produk perawatan kulit yang lembut dan bebas pewangi"
            ]
        ),

        "Vitiligo": SkinDisease(
            id: "vitiligo",
            modelLabel: "Vitiligo",
            commonName: "Vitiligo",
            englishName: "Vitiligo",
            treatmentLevel: .doctor,
            description: "Kondisi autoimun di mana sel pigmen kulit (melanosit) hancur, menyebabkan bercak putih di berbagai bagian tubuh. Tidak menular dan tidak berbahaya, namun penanganan dokter diperlukan untuk pengelolaan.",
            symptoms: [
                "Bercak putih pucat pada kulit",
                "Bercak dapat muncul di tangan, wajah, sekitar mata dan mulut",
                "Rambut di area bercak bisa memutih",
                "Tidak gatal atau nyeri"
            ],
            recommendations: [
                "Konsultasikan ke dokter untuk opsi terapi (fototerapi, krim steroid)",
                "Lindungi area yang terkena dari sinar matahari",
                "Gunakan tabir surya SPF 50+ setiap hari",
                "Bergabung dengan komunitas vitiligo untuk dukungan emosional"
            ]
        )
    ]

    // Preview/dummy
    static let dummy = SkinDisease.from(label: "Acne")
}
