// SkinSenseApp.swift
// SkinSense

import SwiftUI

@main
struct SkinSenseApp: App {
    @StateObject private var appState = AppState()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(appState)
        }
    }
}
