//
//  UserAgreementView.swift
//  TravelSchedule
//

import SwiftUI

struct UserAgreementView: View {
    private enum Constants {
        static let title = "Пользовательское соглашение"
    }

    // MARK: - Properties

    @Environment(\.colorScheme) private var colorScheme
    @State private var viewModel = UserAgreementViewModel()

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
            .task {
                await viewModel.preparePage(isDarkTheme: colorScheme == .dark)
            }
    }

    // MARK: - Private Views

    @ViewBuilder
    private var content: some View {
        if let url = viewModel.url {
            ZStack {
                if viewModel.isPageReady {
                    AgreementWebView(url: url, state: $viewModel.state)
                        .opacity(viewModel.isLoaded ? 1 : 0)
                }

                stateView
            }
        } else {
            ServerErrorView()
        }
    }

    @ViewBuilder
    private var stateView: some View {
        switch viewModel.state {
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
}

#Preview {
    NavigationStack {
        UserAgreementView()
    }
}
