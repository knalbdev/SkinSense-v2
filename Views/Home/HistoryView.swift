// HistoryView.swift
// SkinSense

import SwiftUI

struct HistoryView: View {
    let history = ScanResult.dummyHistory

    var body: some View {
        NavigationView {
            Group {
                if history.isEmpty {
                    VStack(spacing: 16) {
                        Image(systemName: "clock.badge.xmark").font(.system(size: 60)).foregroundColor(.secondary)
                        Text("Belum Ada Riwayat").font(.headline)
                        Text("Mulai scan kulit pertamamu!").font(.subheadline).foregroundColor(.secondary)
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                } else {
                    List {
                        ForEach(history) { result in
                            NavigationLink(destination: ResultView(result: result)) {
                                HistoryRowView(result: result)
                            }
                        }
                    }
                    .listStyle(.plain)
                }
            }
            .navigationTitle("Riwayat Scan")
        }
    }
}

struct HistoryRowView: View {
    let result: ScanResult

    var body: some View {
        HStack(spacing: 12) {
            ZStack {
                RoundedRectangle(cornerRadius: 10)
                    .fill(Color(.tertiarySystemBackground)).frame(width: 56, height: 56)
                Image(systemName: "photo").foregroundColor(.secondary)
            }
            VStack(alignment: .leading, spacing: 4) {
                Text(result.disease.commonName).font(.subheadline).bold()
                Text(result.scannedAt.formatted(date: .abbreviated, time: .shortened))
                    .font(.caption).foregroundColor(.secondary)
                HStack(spacing: 6) {
                    TreatmentBadgeView(level: result.disease.treatmentLevel)
                    Text("\(Int(result.confidence * 100))%")
                        .font(.caption2).foregroundColor(.secondary)
                }
            }
            Spacer()
            if result.feedback != nil {
                Image(systemName: "star.fill").font(.caption).foregroundColor(.orange)
            }
        }
        .padding(.vertical, 4)
    }
}

#Preview { HistoryView() }
