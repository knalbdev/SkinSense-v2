// SectionHeaderView.swift
// SkinSense

import SwiftUI

struct SectionHeaderView: View {
    let title: String
    var actionLabel: String? = nil
    var action: (() -> Void)? = nil

    var body: some View {
        HStack {
            Text(title).font(.headline)
            Spacer()
            if let label = actionLabel, let action = action {
                Button(action: action) {
                    Text(label).font(.caption).bold().foregroundColor(.teal)
                }
            }
        }
    }
}
