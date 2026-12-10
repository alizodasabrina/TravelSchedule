//
//  ContentView.swift
//  TravelSchedule
//

import SwiftUI

struct ContentView: View {
    @State private var isSplashShown = true

    var body: some View {
        if isSplashShown {
            SplashView()
                .task {
                    try? await Task.sleep(for: .seconds(2))
                    isSplashShown = false
                }
        } else {
            RootTabView()
        }
    }
}

#Preview {
    ContentView()
}
