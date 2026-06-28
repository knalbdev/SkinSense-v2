// TreatmentBadgeView.swift
// SkinSense

import SwiftUI

struct TreatmentBadgeView: View {
    let level: TreatmentLevel

    var body: some View {
        HStack(spacing: 4) {
            Image(systemName: icon).font(.caption2)
            Text(level.rawValue).font(.caption2).bold()
        }
        .foregroundColor(color)
        .padding(.horizontal, 8)
        .padding(.vertical, 4)
        .background(color.opacity(0.12))
        .cornerRadius(8)
    }

    private var icon: String {
        switch level {
        case .none:           return "checkmark.seal.fill"
        case .selfMedication: return "cross.case.fill"
        case .doctor:         return "stethoscope"
        }
    }

    private var color: Color {
        switch level {
        case .none:           return .green
        case .selfMedication: return .orange
        case .doctor:         return .red
        }
    }
}
