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
            .tabItem {
                Image(systemName: "arrow.up.message.fill")
            }

            NavigationStack {
                SettingsView()
            }
            .tabItem {
                Image(systemName: "gearshape.fill")
            }
        }
    }
}

#Preview {
    RootTabView()
}
