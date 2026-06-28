// FeedbackView.swift
// SkinSense

import SwiftUI

struct FeedbackView: View {
    let scanResultId: String
    @StateObject private var vm: FeedbackViewModel
    @Environment(\.dismiss) private var dismiss

    init(scanResultId: String) {
        self.scanResultId = scanResultId
        _vm = StateObject(wrappedValue: FeedbackViewModel(scanResultId: scanResultId))
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 28) {

                VStack(alignment: .leading, spacing: 6) {
                    Text("Bagaimana hasilnya? 🌟").font(.title3).bold()
                    Text("Ulasanmu membantu kami meningkatkan akurasi rekomendasi.")
                        .font(.subheadline).foregroundColor(.secondary)
                }

                VStack(alignment: .leading, spacing: 12) {
                    Text("Rating Keseluruhan").font(.headline)
                    HStack(spacing: 12) {
                        ForEach(1...5, id: \.self) { star in
                            Image(systemName: star <= vm.rating ? "star.fill" : "star")
                                .font(.system(size: 38)).foregroundColor(.orange)
                                .onTapGesture { vm.rating = star }
                        }
                    }
                    if vm.rating > 0 {
                        Text(ratingLabel(vm.rating)).font(.caption).foregroundColor(.orange)
                    }
                }

                VStack(alignment: .leading, spacing: 12) {
                    Text("Apakah rekomendasi membantu?").font(.headline)
                    HStack(spacing: 10) {
                        HelpfulButton(label: "Ya, sangat membantu", icon: "hand.thumbsup.fill",
                                      color: .green, isSelected: vm.isHelpful == true) { vm.isHelpful = true }
                        HelpfulButton(label: "Belum membantu", icon: "hand.thumbsdown.fill",
                                      color: .red, isSelected: vm.isHelpful == false) { vm.isHelpful = false }
                    }
                }

                VStack(alignment: .leading, spacing: 8) {
                    Text("Komentar (Opsional)").font(.headline)
                    ZStack(alignment: .topLeading) {
                        TextEditor(text: $vm.comment)
                            .frame(height: 110).padding(6)
                            .background(Color(.secondarySystemBackground)).cornerRadius(10)
                            .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.gray.opacity(0.25)))
                        if vm.comment.isEmpty {
                            Text("Ceritakan pengalamanmu setelah mengikuti rekomendasi ini...")
                                .font(.caption).foregroundColor(.secondary)
                                .padding(.horizontal, 10).padding(.vertical, 14)
                                .allowsHitTesting(false)
                        }
                    }
                }

                Button {
                    Task { await vm.submit(); dismiss() }
                } label: {
                    Group {
                        if vm.isSubmitting { ProgressView().tint(.white) }
                        else { Text("Kirim Ulasan").bold() }
                    }
                    .frame(maxWidth: .infinity).frame(height: 50)
                }
                .buttonStyle(.borderedProminent).tint(.orange)
                .disabled(vm.rating == 0 || vm.isSubmitting)

                Spacer(minLength: 24)
            }
            .padding()
        }
        .navigationTitle(Constants.Strings.feedbackTitle)
        .navigationBarTitleDisplayMode(.inline)
    }

    private func ratingLabel(_ r: Int) -> String {
        ["", "😞 Sangat tidak puas", "😕 Kurang memuaskan", "😐 Cukup", "😊 Memuaskan", "🤩 Sangat memuaskan!"][r]
    }
}

@MainActor
class FeedbackViewModel: ObservableObject {
    let scanResultId: String
    @Published var rating = 0
    @Published var comment = ""
    @Published var isHelpful: Bool? = nil
    @Published var isSubmitting = false

    init(scanResultId: String) { self.scanResultId = scanResultId }

    func submit() async {
        guard rating > 0 else { return }
        isSubmitting = true
        let fb = UserFeedback(
            id: UUID().uuidString, scanResultId: scanResultId,
            rating: rating, comment: comment.isEmpty ? nil : comment,
            submittedAt: Date(), isHelpful: isHelpful
        )
        await FeedbackService.shared.submitFeedback(fb)
        isSubmitting = false
    }
}

struct HelpfulButton: View {
    let label: String; let icon: String; let color: Color; let isSelected: Bool; let action: () -> Void
    var body: some View {
        Button(action: action) {
            VStack(spacing: 6) {
                Image(systemName: icon).font(.title2).foregroundColor(isSelected ? color : .secondary)
                Text(label).font(.caption).bold().foregroundColor(isSelected ? color : .secondary)
                    .multilineTextAlignment(.center)
            }
            .frame(maxWidth: .infinity).padding(.vertical, 12)
            .background(isSelected ? color.opacity(0.12) : Color(.secondarySystemBackground))
            .cornerRadius(12)
            .overlay(RoundedRectangle(cornerRadius: 12).stroke(isSelected ? color : Color.clear, lineWidth: 1.5))
        }
    }
}

#Preview { NavigationView { FeedbackView(scanResultId: "scan-001") } }
