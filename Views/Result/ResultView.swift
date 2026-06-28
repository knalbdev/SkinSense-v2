// ResultView.swift
// SkinSense

import SwiftUI

struct ResultView: View {
    let result: ScanResult
    @State private var showHospital = false
    @State private var showFeedback = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {

                // Detection header
                DetectionHeaderCard(result: result)

                // AI Explanation
                AIExplanationCard(text: result.aiExplanation)

                // Symptoms
                if !result.disease.symptoms.isEmpty {
                    SymptomsCard(symptoms: result.disease.symptoms)
                }

                // Recommendations
                if !result.disease.recommendations.isEmpty {
                    RecommendationsCard(recommendations: result.disease.recommendations)
                }

                // Treatment section
                switch result.disease.treatmentLevel {
                case .none:
                    NoTreatmentCard()

                case .selfMedication:
                    if !result.medicines.isEmpty {
                        VStack(alignment: .leading, spacing: 10) {
                            Text("💊 Rekomendasi Obat")
                                .font(.headline).padding(.horizontal)
                            ForEach(result.medicines) { med in
                                MedicineCard(medicine: med).padding(.horizontal)
                            }
                        }
                    }

                case .doctor:
                    DoctorReferralCard()
                    Button { showHospital = true } label: {
                        Label("Cari RS / Dokter Terdekat", systemImage: "map.fill")
                            .frame(maxWidth: .infinity).frame(height: 48)
                    }
                    .buttonStyle(.borderedProminent).tint(.teal)
                    .padding(.horizontal)
                }

                Divider().padding(.horizontal)

                Button { showFeedback = true } label: {
                    Label("Beri Ulasan Setelah Penanganan", systemImage: "star.fill")
                        .frame(maxWidth: .infinity).frame(height: 48)
                }
                .buttonStyle(.bordered).tint(.orange)
                .padding(.horizontal).padding(.bottom, 24)
            }
            .padding(.vertical)
        }
        .navigationTitle(Constants.Strings.resultTitle)
        .navigationBarTitleDisplayMode(.inline)
        .sheet(isPresented: $showHospital) {
            NavigationView {
                HospitalListView(scanResultId: result.id)
                    .navigationBarItems(trailing: Button("Tutup") { showHospital = false })
            }
        }
        .sheet(isPresented: $showFeedback) {
            NavigationView {
                FeedbackView(scanResultId: result.id)
                    .navigationBarItems(trailing: Button("Tutup") { showFeedback = false })
            }
        }
    }
}

// MARK: - Subviews

struct DetectionHeaderCard: View {
    let result: ScanResult

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 4) {
                    Text(result.disease.commonName).font(.title2).bold()
                    Text(result.disease.englishName).font(.subheadline).foregroundColor(.secondary)
                }
                Spacer()
                VStack(alignment: .trailing, spacing: 6) {
                    TreatmentBadgeView(level: result.disease.treatmentLevel)
                }
            }

            // Confidence bar
            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text("Tingkat Keyakinan").font(.caption).foregroundColor(.secondary)
                    Spacer()
                    Text("\(Int(result.confidence * 100))%")
                        .font(.caption).bold()
                        .foregroundColor(confidenceColor)
                }
                GeometryReader { geo in
                    ZStack(alignment: .leading) {
                        RoundedRectangle(cornerRadius: 4)
                            .fill(Color(.systemGray5)).frame(height: 6)
                        RoundedRectangle(cornerRadius: 4)
                            .fill(confidenceColor)
                            .frame(width: geo.size.width * result.confidence, height: 6)
                    }
                }
                .frame(height: 6)
            }
        }
        .padding()
        .background(Color(.secondarySystemBackground))
        .cornerRadius(16)
        .padding(.horizontal)
    }

    private var confidenceColor: Color {
        switch result.confidence {
        case 0.8...: return .green
        case 0.6..<0.8: return .orange
        default: return .red
        }
    }
}

struct AIExplanationCard: View {
    let text: String
    @State private var expanded = false

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Label("Penjelasan ✨", systemImage: "sparkles")
                .font(.headline).foregroundColor(.teal)
            Text(text)
                .font(.subheadline)
                .lineLimit(expanded ? nil : 4)
                .animation(.easeInOut, value: expanded)
            Button(expanded ? "Lihat Lebih Sedikit ▲" : "Baca Selengkapnya ▼") {
                withAnimation { expanded.toggle() }
            }
            .font(.caption).bold().foregroundColor(.teal)
        }
        .padding()
        .background(Color.teal.opacity(0.07))
        .cornerRadius(16)
        .padding(.horizontal)
    }
}

struct SymptomsCard: View {
    let symptoms: [String]
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Label("Gejala Umum", systemImage: "list.bullet.clipboard").font(.headline)
            ForEach(symptoms, id: \.self) { s in
                HStack(spacing: 8) {
                    Circle().fill(Color.teal).frame(width: 6, height: 6)
                    Text(s).font(.subheadline)
                }
            }
        }
        .padding()
        .background(Color(.secondarySystemBackground))
        .cornerRadius(16)
        .padding(.horizontal)
    }
}

struct RecommendationsCard: View {
    let recommendations: [String]
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Label("Yang Bisa Kamu Lakukan", systemImage: "checklist").font(.headline)
            ForEach(recommendations, id: \.self) { r in
                HStack(alignment: .top, spacing: 8) {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundColor(.green).font(.caption).padding(.top, 2)
                    Text(r).font(.subheadline)
                }
            }
        }
        .padding()
        .background(Color(.secondarySystemBackground))
        .cornerRadius(16)
        .padding(.horizontal)
    }
}

struct NoTreatmentCard: View {
    var body: some View {
        HStack(spacing: 14) {
            Image(systemName: "checkmark.seal.fill").font(.largeTitle).foregroundColor(.green)
            VStack(alignment: .leading, spacing: 4) {
                Text("Tidak Perlu Penanganan Khusus").font(.headline)
                Text("Kondisi ini umumnya tidak berbahaya. Pantau perkembangan dan segera konsultasi jika ada perubahan.")
                    .font(.caption).foregroundColor(.secondary)
            }
        }
        .padding()
        .background(Color.green.opacity(0.1))
        .cornerRadius(16)
        .padding(.horizontal)
    }
}

struct DoctorReferralCard: View {
    var body: some View {
        HStack(spacing: 14) {
            Image(systemName: "stethoscope").font(.largeTitle).foregroundColor(.red)
            VStack(alignment: .leading, spacing: 4) {
                Text("Segera Konsultasi ke Dokter").font(.headline)
                Text("Kondisi ini memerlukan diagnosis dan penanganan dari dokter spesialis kulit & kelamin.")
                    .font(.caption).foregroundColor(.secondary)
            }
        }
        .padding()
        .background(Color.red.opacity(0.1))
        .cornerRadius(16)
        .padding(.horizontal)
    }
}

#Preview {
    NavigationView { ResultView(result: .dummy) }
}
