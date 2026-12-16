//
//  SettingsView.swift
//  TravelSchedule
//

import SwiftUI

struct SettingsView: View {
    private enum Constants {
        static let darkThemeTitle = "Темная тема"
        static let agreementTitle = "Пользовательское соглашение"
        static let apiInfo = "Приложение использует API «Яндекс.Расписания»"
        static let version = "Версия 1.0 (beta)"
        static let horizontalPadding: CGFloat = 16
        static let topPadding: CGFloat = 24
        static let footerSpacing: CGFloat = 16
        static let footerFontSize: CGFloat = 12
        static let footerBottomPadding: CGFloat = 24
    }

    // MARK: - Properties

    @AppStorage(AppStorageKey.isDarkTheme) private var isDarkTheme = false

    // MARK: - Body

    var body: some View {
        VStack(spacing: 0) {
            themeRow
            agreementRow
            Spacer()
            footer
        }
        .padding(.top, Constants.topPadding)
        .appBackground()
        .toolbar(.hidden, for: .navigationBar)
    }

    // MARK: - Private Views

    private var themeRow: some View {
        ListRowContent(title: Constants.darkThemeTitle) {
            Toggle(Constants.darkThemeTitle, isOn: $isDarkTheme)
                .labelsHidden()
                .tint(Color(.accent))
        }
        .padding(.horizontal, Constants.horizontalPadding)
    }

    private var agreementRow: some View {
        NavigationLink {
            UserAgreementView()
        } label: {
            ListRowContent(title: Constants.agreementTitle) {
                Image(.iconChevron)
                    .foregroundStyle(.primary)
            }
            .padding(.horizontal, Constants.horizontalPadding)
        }
        .buttonStyle(.plain)
    }

    private var footer: some View {
        VStack(spacing: Constants.footerSpacing) {
            Text(Constants.apiInfo)
            Text(Constants.version)
        }
        .font(.system(size: Constants.footerFontSize))
        .padding(.bottom, Constants.footerBottomPadding)
    }
}

#Preview {
    NavigationStack {
        SettingsView()
    }
}
