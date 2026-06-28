// ProfileView.swift
// SkinSense

import SwiftUI

struct ProfileView: View {
    var body: some View {
        NavigationView {
            List {
                Section {
                    HStack(spacing: 14) {
                        ZStack {
                            Circle()
                                .fill(LinearGradient(colors: [.teal, .cyan], startPoint: .topLeading, endPoint: .bottomTrailing))
                                .frame(width: 60, height: 60)
                            Text("👤").font(.title)
                        }
                        VStack(alignment: .leading, spacing: 3) {
                            Text("Pengguna SkinSense").font(.headline)
                            Text("user@email.com").font(.caption).foregroundColor(.secondary)
                        }
                    }
                    .padding(.vertical, 6)
                }

                Section("Statistik") {
                    HStack {
                        StatBox(value: "\(ScanResult.dummyHistory.count)", label: "Total Scan", icon: "camera.viewfinder", color: .teal)
                        StatBox(value: "1", label: "Ulasan", icon: "star.fill", color: .orange)
                        StatBox(value: "7", label: "Kelas Model", icon: "brain", color: .purple)
                    }
                    .padding(.vertical, 4)
                }

                Section("Model AI") {
                    HStack {
                        Label("SkinDisease.mlpackage", systemImage: "cpu")
                        Spacer()
                        Text("v1.0").foregroundColor(.secondary).font(.caption)
                    }
                    HStack {
                        Label("Kelas Terlatih", systemImage: "list.number")
                        Spacer()
                        Text("7 kelas").foregroundColor(.secondary).font(.caption)
                    }
                    HStack {
                        Label("Framework", systemImage: "gear")
                        Spacer()
                        Text("Core ML + Vision").foregroundColor(.secondary).font(.caption)
                    }
                }

                Section("Tentang") {
                    HStack {
                        Label("Versi", systemImage: "info.circle")
                        Spacer()
                        Text(Constants.App.version).foregroundColor(.secondary)
                    }
                    Label("Kebijakan Privasi", systemImage: "lock.shield")
                    Label("Hubungi Kami", systemImage: "envelope")
                }
            }
            .listStyle(.insetGrouped)
            .navigationTitle("Profil")
        }
    }
}

struct StatBox: View {
    let value: String; let label: String; let icon: String; let color: Color
    var body: some View {
        VStack(spacing: 6) {
            Image(systemName: icon).foregroundColor(color)
            Text(value).font(.headline).bold()
            Text(label).font(.caption2).foregroundColor(.secondary).multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity).padding(.vertical, 8)
        .background(color.opacity(0.08)).cornerRadius(10)
    }
}

#Preview { ProfileView() }
