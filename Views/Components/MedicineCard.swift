// MedicineCard.swift
// SkinSense

import SwiftUI

struct MedicineCard: View {
    let medicine: Medicine
    @State private var expanded = false

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 3) {
                    Text(medicine.name).font(.subheadline).bold()
                    Text(medicine.type.rawValue).font(.caption).foregroundColor(.secondary)
                }
                Spacer()
                Text(medicine.dosage)
                    .font(.caption).bold().foregroundColor(.orange)
                    .padding(.horizontal, 8).padding(.vertical, 4)
                    .background(Color.orange.opacity(0.12)).cornerRadius(8)
            }

            if expanded {
                Divider()
                HStack(alignment: .top, spacing: 6) {
                    Image(systemName: "info.circle.fill").foregroundColor(.teal).font(.caption)
                    Text(medicine.howToUse).font(.caption)
                }
                if !medicine.warnings.isEmpty {
                    HStack(alignment: .top, spacing: 6) {
                        Image(systemName: "exclamationmark.triangle.fill").foregroundColor(.red).font(.caption)
                        VStack(alignment: .leading, spacing: 2) {
                            ForEach(medicine.warnings, id: \.self) {
                                Text("• \($0)").font(.caption).foregroundColor(.secondary)
                            }
                        }
                    }
                }
            }

            Button(expanded ? "Sembunyikan ▲" : "Lihat Detail ▼") {
                withAnimation(.easeInOut(duration: 0.2)) { expanded.toggle() }
            }
            .font(.caption).bold().foregroundColor(.teal)
        }
        .padding()
        .background(Color(.secondarySystemBackground))
        .cornerRadius(14)
    }
}
