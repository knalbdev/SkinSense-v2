// ScanView.swift
// SkinSense

import SwiftUI

struct ScanView: View {
    @StateObject private var vm = ScanViewModel()

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 20) {

                    // Image preview
                    ZStack {
                        RoundedRectangle(cornerRadius: 20)
                            .fill(Color(.secondarySystemBackground))
                            .frame(height: 280)

                        if let img = vm.selectedImage {
                            Image(uiImage: img)
                                .resizable()
                                .scaledToFill()
                                .frame(height: 280)
                                .clipShape(RoundedRectangle(cornerRadius: 20))

                            if vm.isDetecting {
                                RoundedRectangle(cornerRadius: 20)
                                    .fill(Color.black.opacity(0.45))
                                    .frame(height: 280)
                                VStack(spacing: 10) {
                                    ProgressView().tint(.white).scaleEffect(1.3)
                                    Text("Menganalisis gambar...").font(.subheadline).foregroundColor(.white).bold()
                                }
                            }
                        } else {
                            VStack(spacing: 12) {
                                Image(systemName: "camera.viewfinder")
                                    .font(.system(size: 56)).foregroundColor(.teal)
                                Text("Pilih atau ambil foto kulit")
                                    .font(.subheadline).foregroundColor(.secondary)
                                Text("Pastikan pencahayaan cukup dan fokus pada area yang bermasalah")
                                    .font(.caption).foregroundColor(.secondary)
                                    .multilineTextAlignment(.center).padding(.horizontal, 24)
                            }
                        }
                    }
                    .padding(.horizontal)
                    .animation(.easeInOut, value: vm.isDetecting)

                    // Camera / Gallery
                    HStack(spacing: 12) {
                        Button {
                            if UIImagePickerController.isSourceTypeAvailable(.camera) {
                                vm.showCamera = true
                            } else {
                                vm.showGallery = true
                            }
                        } label: {
                            Label("Kamera", systemImage: "camera.fill")
                                .frame(maxWidth: .infinity).frame(height: 44)
                        }
                        .buttonStyle(.bordered).tint(.teal)

                        Button { vm.showGallery = true } label: {
                            Label("Galeri", systemImage: "photo.on.rectangle")
                                .frame(maxWidth: .infinity).frame(height: 44)
                        }
                        .buttonStyle(.bordered).tint(.teal)
                    }
                    .padding(.horizontal)

                    // Detect button
                    Button {
                        Task { await vm.detect() }
                    } label: {
                        Text(vm.selectedImage == nil ? "Pilih Foto Dulu" : "Deteksi Sekarang")
                            .bold()
                            .frame(maxWidth: .infinity).frame(height: 50)
                    }
                    .buttonStyle(.borderedProminent).tint(.teal)
                    .padding(.horizontal)
                    .disabled(vm.selectedImage == nil || vm.isDetecting)

                    // Tips
                    ScanTipsView()
                        .padding(.horizontal)
                }
                .padding(.top, 16).padding(.bottom, 32)
            }
            .navigationTitle(Constants.Strings.scanTitle)
            .navigationBarTitleDisplayMode(.inline)
            .sheet(isPresented: $vm.showCamera) {
                ImagePickerView(sourceType: .camera, selectedImage: $vm.selectedImage)
            }
            .sheet(isPresented: $vm.showGallery) {
                ImagePickerView(sourceType: .photoLibrary, selectedImage: $vm.selectedImage)
            }
            .sheet(isPresented: $vm.showResult) {
                if let result = vm.scanResult {
                    NavigationView {
                        ResultView(result: result)
                            .navigationBarItems(trailing:
                                Button("Tutup") { vm.showResult = false; vm.selectedImage = nil }
                            )
                    }
                }
            }
            .alert("Gagal Mendeteksi", isPresented: $vm.showError) {
                Button("OK", role: .cancel) {}
            } message: {
                Text(vm.errorMessage ?? "Coba lagi dengan foto yang lebih jelas.")
            }
        }
    }
}

// MARK: - ViewModel

@MainActor
class ScanViewModel: ObservableObject {
    @Published var selectedImage: UIImage? = nil
    @Published var isDetecting = false
    @Published var scanResult: ScanResult? = nil
    @Published var showCamera = false
    @Published var showGallery = false
    @Published var showResult = false
    @Published var showError = false
    @Published var errorMessage: String? = nil

    func detect() async {
        guard let image = selectedImage else { return }
        isDetecting = true
        do {
            let result = try await SkinDetectionService.shared.detect(image: image)
            scanResult = result
            showResult = true
        } catch {
            errorMessage = error.localizedDescription
            showError = true
        }
        isDetecting = false
    }
}

// MARK: - Tips

struct ScanTipsView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Tips Foto yang Baik").font(.subheadline).bold()
            VStack(alignment: .leading, spacing: 6) {
                TipRow(icon: "sun.max.fill", color: .yellow,
                       text: "Gunakan cahaya yang terang dan merata")
                TipRow(icon: "camera.macro", color: .teal,
                       text: "Dekatkan kamera 10–15 cm dari area kulit")
                TipRow(icon: "checkmark.circle.fill", color: .green,
                       text: "Pastikan area yang bermasalah terlihat jelas")
                TipRow(icon: "xmark.circle.fill", color: .red,
                       text: "Hindari bayangan atau flash langsung")
            }
        }
        .padding()
        .background(Color(.secondarySystemBackground))
        .cornerRadius(14)
    }
}

struct TipRow: View {
    let icon: String; let color: Color; let text: String
    var body: some View {
        HStack(spacing: 8) {
            Image(systemName: icon).foregroundColor(color).frame(width: 20)
            Text(text).font(.caption).foregroundColor(.secondary)
        }
    }
}

#Preview { ScanView() }
