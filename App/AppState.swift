// AppState.swift
// SkinSense

import SwiftUI

class AppState: ObservableObject {
    @Published var currentTab: Tab = .home

    enum Tab: Int {
        case home, scan, history, profile
    }
}
