// HospitalListView.swift
// SkinSense

import SwiftUI

struct HospitalListView: View {
    let scanResultId: String
    @StateObject private var vm = HospitalViewModel()

    var body: some View {
        Group {
            if vm.isLoading {
                VStack(spacing: 16) {
                    ProgressView()
                    Text("Mencari fasilitas terdekat...").font(.subheadline).foregroundColor(.secondary)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else {
                List {
                    Section {
                        HStack {
                            Image(systemName: "location.fill").foregroundColor(.teal)
                            Text("Dalam radius \(Int(Constants.App.hospitalSearchRadiusKm)) km dari lokasi Anda")
                                .font(.caption).foregroundColor(.secondary)
                        }
                    }
                    ForEach(vm.hospitals) { hospital in
                        HospitalRowView(hospital: hospital, isSelected: vm.selectedId == hospital.id) {
                            Task { await vm.select(hospital, scanResultId: scanResultId) }
                        }
                    }
                }
                .listStyle(.insetGrouped)
            }
        }
        .navigationTitle(Constants.Strings.hospitalTitle)
        .navigationBarTitleDisplayMode(.inline)
        .task { await vm.load() }
        .overlay(alignment: .bottom) {
            if vm.showToast {
                ToastView(message: "Rumah sakit berhasil dipilih ✓")
                    .transition(.move(edge: .bottom).combined(with: .opacity))
                    .animation(.spring(), value: vm.showToast)
            }
        }
    }
}

@MainActor
class HospitalViewModel: ObservableObject {
    @Published var hospitals: [Hospital] = []
    @Published var isLoading = false
    @Published var selectedId: String? = nil
    @Published var showToast = false

    func load() async {
        isLoading = true
        hospitals = await HospitalService.shared.fetchNearbyHospitals()
        isLoading = false
    }

    func select(_ hospital: Hospital, scanResultId: String) async {
        selectedId = hospital.id
        await HospitalService.shared.logSelectedHospital(scanResultId: scanResultId, hospitalId: hospital.id)
        withAnimation { showToast = true }
        try? await Task.sleep(nanoseconds: 2_000_000_000)
        withAnimation { showToast = false }
    }
}

struct HospitalRowView: View {
    let hospital: Hospital; let isSelected: Bool; let onSelect: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 3) {
                    HStack(spacing: 6) {
                        Text(hospital.name).font(.subheadline).bold()
                        if isSelected {
                            Image(systemName: "checkmark.circle.fill").foregroundColor(.teal).font(.caption)
                        }
                    }
                    Text(hospital.type.rawValue)
                        .font(.caption2).foregroundColor(.white)
                        .padding(.horizontal, 6).padding(.vertical, 2)
                        .background(typeColor(hospital.type)).cornerRadius(4)
                    Text(hospital.address).font(.caption).foregroundColor(.secondary).lineLimit(2)
                }
                Spacer()
                VStack(alignment: .trailing, spacing: 4) {
                    Text(String(format: "%.1f km", hospital.distanceKm)).font(.caption).bold().foregroundColor(.teal)
                    Text(hospital.operationalHours).font(.caption2).foregroundColor(.secondary)
                }
            }

            if !hospital.doctors.isEmpty {
                Divider()
                ForEach(hospital.doctors) { doctor in
                    HStack(spacing: 8) {
                        Image(systemName: "person.fill").font(.caption).foregroundColor(.teal)
                        VStack(alignment: .leading, spacing: 1) {
                            Text(doctor.name).font(.caption).bold()
                            Text(doctor.schedule).font(.caption2).foregroundColor(.secondary)
                        }
                    }
                }
            }

            Button {
                onSelect()
            } label: {
                Text(isSelected ? "✓ Dipilih" : "Pilih Fasilitas Ini")
                    .font(.caption).bold()
                    .frame(maxWidth: .infinity).frame(height: 32)
            }
            .buttonStyle(.borderedProminent).tint(isSelected ? .green : .teal)
        }
        .padding(.vertical, 4)
    }

    private func typeColor(_ type: Hospital.HospitalType) -> Color {
        switch type {
        case .hospital: return .red
        case .clinic: return .orange
        case .puskesmas: return .green
        }
    }
}

struct ToastView: View {
    let message: String
    var body: some View {
        Text(message).font(.subheadline).bold().foregroundColor(.white)
            .padding(.horizontal, 20).padding(.vertical, 12)
            .background(Color.teal).cornerRadius(20).shadow(radius: 8)
            .padding(.bottom, 32)
    }
}

#Preview { NavigationView { HospitalListView(scanResultId: "scan-001") } }
