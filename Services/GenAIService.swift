// GenAIService.swift
// SkinSense

import Foundation

class GenAIService {
    static let shared = GenAIService()
    private init() {}

    func generateExplanation(for commonName: String, englishName: String) async -> String {
        // TODO: Replace with real Gemini API call
        // POST https://generativelanguage.googleapis.com/v1beta/models/gemini-pro:generateContent
        return explanations[englishName]
            ?? "Kondisi \(commonName) terdeteksi. Ikuti rekomendasi yang tertera dan konsultasikan ke dokter jika kondisi tidak membaik."
    }

    private let explanations: [String: String] = [

        "Acne Vulgaris": """
        Jerawat adalah kondisi kulit yang sangat umum dan bisa ditangani sendiri. \
        Ini terjadi ketika folikel rambut tersumbat minyak berlebih dan sel kulit mati — \
        bukan karena kurang mandi ya! Faktor hormon, stres, dan jenis kulit juga berperan.

        Konsisten adalah kuncinya: gunakan produk yang tepat secara rutin, \
        jangan memencet jerawat agar tidak meninggalkan bekas, dan bersabar karena \
        perbaikan biasanya terlihat setelah 4–8 minggu pemakaian.
        """,

        "Eczema (Atopic Dermatitis)": """
        Eksim adalah peradangan kulit kronis yang membuat kulit sangat kering dan gatal. \
        Kondisi ini sering berkaitan dengan sistem imun dan riwayat alergi keluarga — \
        bukan karena infeksi dan tidak menular sama sekali.

        Kunci pengelolaannya adalah menjaga kelembapan kulit dengan pelembap setiap hari, \
        menghindari pemicu seperti sabun keras dan kain sintetis, serta berkonsultasi \
        dengan dokter untuk mendapatkan terapi yang tepat.
        """,

        "Skin Infestations & Insect Bites": """
        Reaksi kulit akibat gigitan serangga atau parasit ini sangat umum terjadi. \
        Gatal yang muncul adalah reaksi normal tubuh terhadap zat yang disuntikkan \
        saat serangga menggigit.

        Kebanyakan gigitan serangga bisa ditangani sendiri di rumah. \
        Bersihkan area gigitan, kompres dingin untuk mengurangi bengkak, \
        dan gunakan krim antihistamin untuk gatal. Pergi ke dokter jika \
        muncul gejala infeksi seperti nanah atau demam.
        """,

        "Cutaneous Lupus": """
        Lupus kulit adalah kondisi autoimun di mana sistem imun tubuh menyerang \
        sel-sel kulit sendiri. Tanda khasnya adalah ruam merah berbentuk kupu-kupu \
        di pipi dan hidung yang sering memburuk saat terpapar sinar matahari.

        Kondisi ini memerlukan penanganan dokter spesialis. Jangan tunda \
        konsultasi — diagnosis dan pengobatan dini sangat penting untuk \
        mencegah komplikasi lebih lanjut.
        """,

        "Melanocytic Nevi (Moles)": """
        Tahi lalat adalah pertumbuhan kulit yang sangat umum dan hampir selalu \
        tidak berbahaya. Terbentuk dari sel-sel pigmen yang mengelompok, \
        tahi lalat biasanya muncul di masa kecil dan remaja.

        Yang perlu diperhatikan adalah perubahan pada tahi lalat yang sudah ada. \
        Ingat aturan ABCDE: Asymmetry (tidak simetris), Border (tepi tidak rata), \
        Color (warna tidak merata), Diameter (>6mm), Evolving (berubah). \
        Jika ada salah satu tanda ini, segera periksa ke dokter.
        """,

        "Rosacea": """
        Rosacea adalah kondisi kulit kronis yang menyebabkan kemerahan \
        di wajah — sering disalahartikan sebagai pipi merona alami. \
        Penyebab pastinya belum diketahui, tapi dipicu oleh sinar matahari, \
        makanan pedas, alkohol, dan stres.

        Walaupun belum ada obat permanen, rosacea bisa dikelola dengan baik. \
        Dokter akan meresepkan krim atau antibiotik topikal. Di rumah, \
        identifikasi dan hindari pemicumu, serta selalu pakai tabir surya.
        """,

        "Vitiligo": """
        Vitiligo terjadi ketika sel penghasil pigmen kulit (melanosit) \
        dihancurkan oleh sistem imun tubuh sendiri, meninggalkan bercak \
        putih pada kulit. Kondisi ini tidak menular, tidak sakit, \
        dan tidak berbahaya secara fisik.

        Meski tidak ada obat yang bisa menyembuhkan vitiligo sepenuhnya, \
        beberapa terapi seperti fototerapi dan krim khusus bisa membantu \
        mengembalikan warna kulit di sebagian area. Yang terpenting adalah \
        menjaga kepercayaan diri dan melindungi kulit dari paparan matahari.
        """
    ]
}
