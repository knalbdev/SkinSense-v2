// FeedbackService.swift
// SkinSense

import Foundation

class FeedbackService {
    static let shared = FeedbackService()
    private init() {}

    func submitFeedback(_ feedback: UserFeedback) async {
        try? await Task.sleep(nanoseconds: 600_000_000)
        print("⭐ Feedback submitted: rating=\(feedback.rating)")
    }
}
