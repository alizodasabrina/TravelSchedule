//
//  RootTabView.swift
//  TravelSchedule
//

import SwiftUI

struct RootTabView: View {
    var body: some View {
        TabView {
            NavigationStack {
                MainView()
            }
            .toolbarBackground(Color(.background), for: .tabBar)
            .toolbarBackground(.visible, for: .tabBar)
            .tabItem {
                Image(.tabSchedule)
            }

            NavigationStack {
                SettingsView()
            }
            .toolbarBackground(Color(.background), for: .tabBar)
            .toolbarBackground(.visible, for: .tabBar)
            .tabItem {
                Image(.tabSettings)
            }
        }
        .tint(.primary)
    }
}

#Preview {
    RootTabView()
}
