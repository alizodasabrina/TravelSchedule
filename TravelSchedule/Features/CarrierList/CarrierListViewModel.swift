//
//  CarrierListViewModel.swift
//  TravelSchedule
//

import Foundation
import OpenAPIRuntime
import OpenAPIURLSession

enum CarrierListState {
    case loading
    case success
    case noInternet
    case serverError
}

@Observable
final class CarrierListViewModel {
    let search: RouteSearch

    private(set) var state: CarrierListState = .loading
    private(set) var segments: [Components.Schemas.Segment] = []

    var filterOptions = FilterOptions()

    var filteredSegments: [Components.Schemas.Segment] {
        segments.filter { segment in
            if filterOptions.showTransfers == false, segment.has_transfers == true {
                return false
            }
            guard !filterOptions.selectedTimes.isEmpty else { return true }
            guard let hour = departureHour(segment) else { return true }
            return filterOptions.selectedTimes.contains { $0.matches(hour: hour) }
        }
    }

    init(search: RouteSearch) {
        self.search = search
    }

    @MainActor
    func load() async {
        guard let fromCode = search.from.city.code, let toCode = search.to.city.code else {
            state = .success
            segments = []
            return
        }

        state = .loading

        guard
            let apiKey = Bundle.main.object(forInfoDictionaryKey: "RASP_API_KEY") as? String,
            !apiKey.isEmpty,
            let serverURL = try? Servers.Server1.url()
        else {
            state = .serverError
            return
        }

        let client = Client(serverURL: serverURL, transport: URLSessionTransport())
        let service = SearchService(client: client, apiKey: apiKey)

        do {
            let response = try await service.getSchedualBetweenStations(from: fromCode, to: toCode)
            segments = response.segments ?? []
            state = .success
        } catch let error as URLError {
            state = error.code == .notConnectedToInternet ? .noInternet : .serverError
        } catch {
            state = .serverError
        }
    }

    private func departureHour(_ segment: Components.Schemas.Segment) -> Int? {
        guard let departure = segment.departure else { return nil }
        let timePart = departure.split(separator: " ").last ?? Substring(departure)
        let hourPart = timePart.split(separator: ":").first
        return hourPart.flatMap { Int($0) }
    }
}

private extension DepartureTime {
    func matches(hour: Int) -> Bool {
        switch self {
        case .morning: return (6..<12).contains(hour)
        case .afternoon: return (12..<18).contains(hour)
        case .evening: return (18..<24).contains(hour)
        case .night: return (0..<6).contains(hour)
        }
    }
}
