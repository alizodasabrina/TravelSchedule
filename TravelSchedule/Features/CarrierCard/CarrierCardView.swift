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
        static let padding: CGFloat = 16
        static let logoHeight: CGFloat = 104
        static let logoCornerRadius: CGFloat = 24
        static let titleFontSize: CGFloat = 24
        static let rowHeight: CGFloat = 60
        static let rowTitleFontSize: CGFloat = 17
        static let rowValueFontSize: CGFloat = 12
    }

    // MARK: - Properties

    @State private var viewModel: CarrierCardViewModel

    // MARK: - Init

    init(carrier: Components.Schemas.Carrier?) {
        _viewModel = State(initialValue: CarrierCardViewModel(carrier: carrier))
    }

    // MARK: - Body

    var body: some View {
        VStack(alignment: .leading, spacing: Constants.spacing) {
            logo
            title
            contacts
            Spacer()
        }
        .padding([.horizontal, .top], Constants.padding)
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
        AsyncImage(url: viewModel.logoURL) { image in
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
        Text(viewModel.title)
            .font(.system(size: Constants.titleFontSize, weight: .bold))
    }

    private var contacts: some View {
        VStack(spacing: 0) {
            if let email = viewModel.email {
                contactRow(title: Constants.emailTitle, value: email)
            }

            if let phone = viewModel.phone {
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
