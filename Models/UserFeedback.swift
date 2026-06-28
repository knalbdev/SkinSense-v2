// UserFeedback.swift
// SkinSense

import Foundation

struct UserFeedback: Identifiable, Hashable {
    let id: String
    let scanResultId: String
    let rating: Int
    let comment: String?
    let submittedAt: Date
    let isHelpful: Bool?
}
