//
//  AgreementWebView.swift
//  TravelSchedule
//

import SwiftUI
import WebKit

struct AgreementWebView: UIViewRepresentable {
    private enum Constants {
        static let themeCookieName = "documentation_theme"
        static let darkThemeValue = "dark"
        static let lightThemeValue = "light"
        static let cookiePath = "/"
    }

    // MARK: - Properties

    let url: URL
    let isDarkTheme: Bool
    @Binding var state: UserAgreementState

    // MARK: - UIViewRepresentable

    func makeUIView(context: Context) -> WKWebView {
        let webView = WKWebView()
        webView.navigationDelegate = context.coordinator
        loadPage(in: webView)
        return webView
    }

    func updateUIView(_ webView: WKWebView, context: Context) {
        // do nothing
    }

    func makeCoordinator() -> Coordinator {
        Coordinator(state: $state)
    }

    // MARK: - Private Methods

    private func loadPage(in webView: WKWebView) {
        let request = URLRequest(url: url)
        guard let themeCookie else {
            webView.load(request)
            return
        }
        webView.configuration.websiteDataStore.httpCookieStore.setCookie(themeCookie) {
            webView.load(request)
        }
    }

    private var themeCookie: HTTPCookie? {
        guard let host = url.host() else { return nil }
        return HTTPCookie(properties: [
            .name: Constants.themeCookieName,
            .value: isDarkTheme ? Constants.darkThemeValue : Constants.lightThemeValue,
            .domain: host,
            .path: Constants.cookiePath
        ])
    }
}

// MARK: - Coordinator

extension AgreementWebView {
    final class Coordinator: NSObject {
        @Binding private var state: UserAgreementState

        init(state: Binding<UserAgreementState>) {
            _state = state
        }
    }
}

// MARK: - WKNavigationDelegate

extension AgreementWebView.Coordinator: WKNavigationDelegate {
    func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
        state = .loaded
    }

    func webView(_ webView: WKWebView, didFail navigation: WKNavigation!, withError error: Error) {
        state = .failed(error)
    }

    func webView(
        _ webView: WKWebView,
        didFailProvisionalNavigation navigation: WKNavigation!,
        withError error: Error
    ) {
        state = .failed(error)
    }
}
