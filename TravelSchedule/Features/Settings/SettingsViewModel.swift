//
//  SettingsViewModel.swift
//  TravelSchedule
//

import Foundation

@MainActor
@Observable
final class SettingsViewModel {
    // MARK: - Properties

    var isDarkTheme: Bool {
        didSet {
            userDefaults.set(isDarkTheme, forKey: AppStorageKey.isDarkTheme)
        }
    }

    @ObservationIgnored private let userDefaults: UserDefaults

    // MARK: - Init

    init(userDefaults: UserDefaults = .standard) {
        self.userDefaults = userDefaults
        isDarkTheme = userDefaults.bool(forKey: AppStorageKey.isDarkTheme)
    }
}
