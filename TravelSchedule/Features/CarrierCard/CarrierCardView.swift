//
//  CarrierCardView.swift
//  TravelSchedule
//

import SwiftUI

struct CarrierCardView: View {
    private enum Constants {
        static let navigationTitle = "Информация о перевозчике"
        static let emailTitle = "E-mail"
        static let phoneTitle = "Телефон"
        static let spacing: CGFloat = 16
        static let horizontalPadding: CGFloat = 16
        static let topPadding: CGFloat = 16
        static let logoHeight: CGFloat = 104
        static let logoCornerRadius: CGFloat = 24
        static let titleFontSize: CGFloat = 24
        static let rowHeight: CGFloat = 60
        static let rowTitleFontSize: CGFloat = 17
        static let rowValueFontSize: CGFloat = 12
    }

    // MARK: - Properties

    let carrier: Components.Schemas.Carrier?

    // MARK: - Body

    var body: some View {
        VStack(alignment: .leading, spacing: Constants.spacing) {
            logo
            title
            contacts
            Spacer()
        }
        .padding(.horizontal, Constants.horizontalPadding)
        .padding(.top, Constants.topPadding)
        .appBackground()
        .navigationTitle(Constants.navigationTitle)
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

    private var logo: some View {
        AsyncImage(url: carrier?.logo.flatMap(URL.init(string:))) { image in
            image
                .resizable()
                .scaledToFit()
        } placeholder: {
            Color.white
        }
        .frame(maxWidth: .infinity)
        .frame(height: Constants.logoHeight)
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: Constants.logoCornerRadius))
    }

    private var title: some View {
        Text(carrier?.title ?? "")
            .font(.system(size: Constants.titleFontSize, weight: .bold))
    }

    private var contacts: some View {
        VStack(spacing: 0) {
            if let email = carrier?.email, !email.isEmpty {
                contactRow(title: Constants.emailTitle, value: email)
            }
            if let phone = carrier?.phone, !phone.isEmpty {
                contactRow(title: Constants.phoneTitle, value: phone)
            }
        }
    }

    private func contactRow(title: String, value: String) -> some View {
        VStack(alignment: .leading, spacing: 0) {
            Text(title)
                .font(.system(size: Constants.rowTitleFontSize))
            Text(value)
                .font(.system(size: Constants.rowValueFontSize))
                .foregroundStyle(Color(.accent))
        }
        .frame(
            maxWidth: .infinity,
            minHeight: Constants.rowHeight,
            alignment: .leading
        )
    }
}

#Preview {
    NavigationStack {
        CarrierCardView(carrier: Components.Schemas.Carrier(
            title: "ОАО «РЖД»",
            phone: "+7 (904) 329-27-71",
            email: "i.lozgkina@yandex.ru"
        ))
    }
}
