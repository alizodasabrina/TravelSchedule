//
//  AgreementWebView.swift
//  TravelSchedule
//

import SwiftUI
import WebKit

struct AgreementWebView: UIViewRepresentable {
    // MARK: - Properties

    let url: URL
    @Binding var state: UserAgreementState

    // MARK: - UIViewRepresentable

    func makeUIView(context: Context) -> WKWebView {
        let webView = WKWebView()
        webView.navigationDelegate = context.coordinator
        webView.load(URLRequest(url: url))
        return webView
    }

    func updateUIView(_ webView: WKWebView, context: Context) {
        // do nothing
    }

    func makeCoordinator() -> Coordinator {
        Coordinator(state: $state)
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
