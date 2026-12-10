//
//  StationsListViewModel.swift
//  TravelSchedule
//

import Foundation
import OpenAPIRuntime
import OpenAPIURLSession

enum StationsListState {
    case loading
    case success
    case noInternet
    case serverError
}

@Observable
final class StationsListViewModel {
    private(set) var state: StationsListState = .loading

    private var settlements: [Components.Schemas.Settlement] = []

    private var loadTask: Task<Void, Never>?

    @MainActor
    func loadIfNeeded() {
        guard settlements.isEmpty, loadTask == nil else { return }
        loadTask = Task { [weak self] in
            await self?.load()
            self?.loadTask = nil
        }
    }

    @MainActor
    private func load() async {
        guard
            let apiKey = Bundle.main.object(forInfoDictionaryKey: "RASP_API_KEY") as? String,
            !apiKey.isEmpty,
            let serverURL = try? Servers.Server1.url()
        else {
            state = .serverError
            return
        }

        state = .loading

        let sessionConfiguration = URLSessionConfiguration.default
        sessionConfiguration.timeoutIntervalForRequest = 180
        sessionConfiguration.timeoutIntervalForResource = 180
        let session = URLSession(configuration: sessionConfiguration)

        let client = Client(serverURL: serverURL, transport: URLSessionTransport(configuration: .init(session: session)))
        let service = StationsListService(client: client, apiKey: apiKey)

        do {
            let response = try await service.getAllStations()
            settlements = (response.countries ?? [])
                .flatMap { $0.regions ?? [] }
                .flatMap { $0.settlements ?? [] }
            state = .success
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
