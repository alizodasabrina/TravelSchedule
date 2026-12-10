//
//  TravelScheduleApp.swift
//  TravelSchedule
//

import SwiftUI

@main
struct TravelScheduleApp: App {
    @AppStorage(AppStorageKey.isDarkTheme) private var isDarkTheme = false

    var body: some Scene {
        WindowGroup {
            ContentView()
                .preferredColorScheme(isDarkTheme ? .dark : .light)
        }
    }
}
