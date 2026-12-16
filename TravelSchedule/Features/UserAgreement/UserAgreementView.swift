//
//  UserAgreementView.swift
//  TravelSchedule
//

import SwiftUI

struct UserAgreementView: View {
    private enum Constants {
        static let title = "Пользовательское соглашение"
        static let agreementURL = URL(string: "https://yandex.ru/legal/practicum_offer")
    }

    // MARK: - Properties

    @Environment(\.colorScheme) private var colorScheme
    @State private var state: UserAgreementState = .loading

    // MARK: - Body

    var body: some View {
        content
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .appBackground()
            .navigationTitle(Constants.title)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar(.hidden, for: .tabBar)
            .navigationBarBackButtonHidden(true)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    BackButton()
                }
            }
    }

    // MARK: - Private Views

    @ViewBuilder
    private var content: some View {
        if let url = Constants.agreementURL {
            ZStack {
                AgreementWebView(
                    url: url,
                    isDarkTheme: colorScheme == .dark,
                    state: $state
                )
                .opacity(isLoaded ? 1 : 0)

                stateView
            }
        } else {
            ServerErrorView()
        }
    }

    @ViewBuilder
    private var stateView: some View {
        switch state {
        case .loading:
            ProgressView()
        case .loaded:
            EmptyView()
        case .failed(let error):
            if error.isNoInternet {
                NoInternetView()
            } else {
                ServerErrorView()
            }
        }
    }

    // MARK: - Private Properties

    private var isLoaded: Bool {
        if case .loaded = state { return true }
        return false
    }
}

#Preview {
    NavigationStack {
        UserAgreementView()
    }
}
