//
//  StationsListViewModel.swift
//  TravelSchedule
//

import Foundation

enum StationsListState {
    case loading
    case success
    case noInternet
    case serverError
}

@MainActor
@Observable
final class StationsListViewModel {
    private enum Constants {
        static let countryTitle = "Россия"
    }

    // MARK: - Properties

    private(set) var state: StationsListState = .loading
    private(set) var cities: [City] = []

    @ObservationIgnored private var settlements: [Components.Schemas.Settlement] = []
    @ObservationIgnored private var isLoading = false
    @ObservationIgnored private let networkClient: NetworkClient

    // MARK: - Init

    init(networkClient: NetworkClient = .shared) {
        self.networkClient = networkClient
    }

    // MARK: - Public Methods

    func loadIfNeeded() async {
        guard state != .success, !isLoading else { return }
        isLoading = true
        defer { isLoading = false }

        state = .loading

        do {
            let response = try await networkClient.getAllStations()
            settlements = (response.countries ?? [])
                .filter { $0.title == Constants.countryTitle }
                .flatMap { $0.regions ?? [] }
                .flatMap { $0.settlements ?? [] }
            cities = makeCities(from: settlements)
            state = .success
        } catch where error.isCancellation {
            return
        } catch {
            state = error.isNoInternet ? .noInternet : .serverError
        }
    }

    func stations(for city: City) -> [Station] {
        guard let settlement = settlements.first(where: { matches($0, city) }) else {
            return []
        }
        return (settlement.stations ?? []).compactMap { station in
            station.title.map { Station(title: $0, code: station.codes?.yandex_code) }
        }
    }

    // MARK: - Private Methods

    private func makeCities(from settlements: [Components.Schemas.Settlement]) -> [City] {
        settlements.compactMap { settlement in
            guard
                let title = settlement.title,
                !title.isEmpty,
                settlement.stations?.isEmpty == false
            else { return nil }
            return City(title: title, code: settlement.codes?.yandex_code)
        }
    }

    private func matches(_ settlement: Components.Schemas.Settlement, _ city: City) -> Bool {
        if let code = city.code, let settlementCode = settlement.codes?.yandex_code {
            return code == settlementCode
        }
        return normalize(settlement.title) == normalize(city.title)
    }

    private func normalize(_ title: String?) -> String {
        (title ?? "").lowercased().replacingOccurrences(of: "-", with: " ")
    }
}
