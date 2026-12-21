//
//  ContentViewModel.swift
//  TravelSchedule
//

import Foundation

@MainActor
@Observable
final class ContentViewModel {
    private enum Constants {
        static let splashDuration: Duration = .seconds(2)
    }

    // MARK: - Properties

    private(set) var isSplashShown = true

    // MARK: - Public Methods

    func showSplash() async {
        do {
            try await Task.sleep(for: Constants.splashDuration)
        } catch {
            return
        }
        isSplashShown = false
    }
}
