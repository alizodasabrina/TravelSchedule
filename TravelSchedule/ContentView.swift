//
//  ContentView.swift
//  TravelSchedule
//

import SwiftUI

struct ContentView: View {
    @State private var viewModel = ContentViewModel()

    var body: some View {
        if viewModel.isSplashShown {
            SplashView()
                .task {
                    await viewModel.showSplash()
                }
        } else {
            RootTabView()
        }
    }
}

#Preview {
    ContentView()
}
