// HomeView.swift
// SkinSense

import SwiftUI

struct HomeView: View {
    @EnvironmentObject var appState: AppState

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    WelcomeBannerView()
                    QuickScanCard()

                    SectionHeaderView(title: "Scan Terakhir", actionLabel: "Lihat Semua") {
                        appState.currentTab = .history
                    }

                    if let latest = ScanResult.dummyHistory.first {
                        NavigationLink(destination: ResultView(result: latest)) {
                            HistoryRowView(result: latest)
                                .padding()
                                .background(Color(.secondarySystemBackground))
                                .cornerRadius(14)
                        }
                        .buttonStyle(.plain)
                    }

                    SkinTipsBannerView()
                    Spacer(minLength: 24)
                }
                .padding(.horizontal)
                .padding(.top, 8)
            }
            .navigationTitle(Constants.App.name)
            .navigationBarTitleDisplayMode(.large)
        }
    }
}

struct WelcomeBannerView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("Selamat Datang 👋").font(.title3).bold()
            Text("Deteksi penyakit kulit dengan AI. Scan foto kulitmu sekarang.")
                .font(.subheadline).foregroundColor(.secondary)
        }
    }
}

struct QuickScanCard: View {
    @EnvironmentObject var appState: AppState
    var body: some View {
        Button { appState.currentTab = .scan } label: {
            HStack {
                VStack(alignment: .leading, spacing: 6) {
                    Text("Mulai Scan Sekarang").font(.headline).foregroundColor(.white)
                    Text("Ambil atau pilih foto kulit kamu").font(.caption).foregroundColor(.white.opacity(0.85))
                }
                Spacer()
                Image(systemName: "camera.viewfinder").font(.system(size: 44)).foregroundColor(.white.opacity(0.9))
            }
            .padding()
            .background(LinearGradient(colors: [.teal, .cyan.opacity(0.8)], startPoint: .topLeading, endPoint: .bottomTrailing))
            .cornerRadius(18)
        }
    }
}

struct SkinTipsBannerView: View {
    let tips = [
        ("sun.max.fill", "Gunakan tabir surya SPF 30+ setiap hari", Color.yellow),
        ("drop.fill", "Minum 8 gelas air sehari untuk kulit sehat", Color.blue),
        ("leaf.fill", "Konsumsi sayuran hijau untuk antioksidan alami", Color.green)
    ]

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Tips Kesehatan Kulit").font(.headline)
            ForEach(tips, id: \.1) { tip in
                HStack(spacing: 12) {
                    Image(systemName: tip.0).font(.title3).foregroundColor(tip.2).frame(width: 32)
                    Text(tip.1).font(.caption).foregroundColor(.primary)
                }
                .padding(12)
                .background(Color(.secondarySystemBackground))
                .cornerRadius(10)
            }
        }
    }
}

#Preview { HomeView().environmentObject(AppState()) }
