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

    private var hasLoaded = false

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
        guard !hasLoaded else { return }

        guard
            let fromCode = search.from.station.code ?? search.from.city.code,
            let toCode = search.to.station.code ?? search.to.city.code
        else {
            segments = []
            state = .success
            return
        }

        guard
            let apiKey = Bundle.main.object(forInfoDictionaryKey: "RASP_API_KEY") as? String,
            !apiKey.isEmpty,
            let serverURL = try? Servers.Server1.url()
        else {
            state = .serverError
            return
        }

        state = .loading

        let client = Client(serverURL: serverURL, transport: URLSessionTransport())
        let service = SearchService(client: client, apiKey: apiKey)

        do {
            let response = try await service.getScheduleBetweenStations(from: fromCode, to: toCode, date: Self.requestDateFormatter.string(from: Date()))
            segments = response.segments ?? []
            state = .success
            hasLoaded = true
        } catch where error.isCancellation {
            return
        } catch {
            state = error.isNoInternet ? .noInternet : .serverError
        }
    }

    private static let requestDateFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.dateFormat = "yyyy-MM-dd"
        return formatter
    }()

    private func departureHour(_ segment: Components.Schemas.Segment) -> Int? {
        segment.departure?.scheduleHour
    }
}
