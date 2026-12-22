//
//  UserAgreementViewModel.swift
//  TravelSchedule
//

import WebKit

@MainActor
@Observable
final class UserAgreementViewModel {
    private enum Constants {
        static let agreementURL = URL(string: "https://yandex.ru/legal/practicum_offer")
        static let themeCookieName = "documentation_theme"
        static let darkThemeValue = "dark"
        static let lightThemeValue = "light"
        static let cookiePath = "/"
    }

    // MARK: - Properties

    var state: UserAgreementState = .loading
    private(set) var isPageReady = false

    let url = Constants.agreementURL

    var isLoaded: Bool {
        if case .loaded = state { return true }
        return false
    }

    // MARK: - Public Methods

    func preparePage(isDarkTheme: Bool) async {
        guard !isPageReady else { return }
        if let cookie = themeCookie(isDarkTheme: isDarkTheme) {
            await WKWebsiteDataStore.default().httpCookieStore.setThemeCookie(cookie)
        }
        isPageReady = true
    }

    // MARK: - Private Methods

    private func themeCookie(isDarkTheme: Bool) -> HTTPCookie? {
        guard let host = url?.host() else { return nil }
        return HTTPCookie(properties: [
            .name: Constants.themeCookieName,
            .value: isDarkTheme ? Constants.darkThemeValue : Constants.lightThemeValue,
            .domain: host,
            .path: Constants.cookiePath
        ])
    }
}
