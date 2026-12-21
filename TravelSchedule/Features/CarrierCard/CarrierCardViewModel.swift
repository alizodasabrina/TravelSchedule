//
//  CarrierCardViewModel.swift
//  TravelSchedule
//

import Foundation

@MainActor
@Observable
final class CarrierCardViewModel {
    // MARK: - Properties

    let logoURL: URL?
    let title: String
    let email: String?
    let phone: String?

    // MARK: - Init

    init(carrier: Components.Schemas.Carrier?) {
        logoURL = carrier?.logo.flatMap(URL.init(string:))
        title = carrier?.title ?? ""
        email = carrier?.email.flatMap { $0.isEmpty ? nil : $0 }
        phone = carrier?.phone.flatMap { $0.isEmpty ? nil : $0 }
    }
}
