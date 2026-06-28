// ContentView.swift
// SkinSense

import SwiftUI

struct ContentView: View {
    @EnvironmentObject var appState: AppState

    var body: some View {
        TabView(selection: $appState.currentTab) {
            HomeView()
                .tabItem { Label("Beranda", systemImage: "house.fill") }
                .tag(AppState.Tab.home)

            ScanView()
                .tabItem { Label("Scan", systemImage: "camera.viewfinder") }
                .tag(AppState.Tab.scan)

            HistoryView()
                .tabItem { Label("Riwayat", systemImage: "clock.fill") }
                .tag(AppState.Tab.history)

            ProfileView()
                .tabItem { Label("Profil", systemImage: "person.fill") }
                .tag(AppState.Tab.profile)
        }
        .accentColor(.teal)
    }
}

#Preview {
    ContentView().environmentObject(AppState())
}
