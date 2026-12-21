//
//  CarrierListViewModel.swift
//  TravelSchedule
//

import Foundation

enum CarrierListState {
    case loading
    case success
    case noInternet
    case serverError
}

@MainActor
@Observable
final class CarrierListViewModel {
    // MARK: - Properties

    let search: RouteSearch

    private(set) var state: CarrierListState = .loading
    private(set) var segments: [Components.Schemas.Segment] = []

    var filterOptions = FilterOptions()

    var title: String {
        "\(search.from.title) → \(search.to.title)"
    }

    var filteredSegments: [Components.Schemas.Segment] {
        segments.filter { segment in
            if filterOptions.showTransfers == false, segment.has_transfers == true {
                return false
            }
            guard !filterOptions.selectedTimes.isEmpty,
                  let hour = segment.departure?.scheduleHour else { return true }
            return filterOptions.selectedTimes.contains { $0.matches(hour: hour) }
        }
    }

    @ObservationIgnored private var hasLoaded = false
    @ObservationIgnored private let networkClient: NetworkClient

    // MARK: - Init

    init(search: RouteSearch, networkClient: NetworkClient = .shared) {
        self.search = search
        self.networkClient = networkClient
    }

    // MARK: - Public Methods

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

        state = .loading

        do {
            let response = try await networkClient.getScheduleBetweenStations(
                from: fromCode,
                to: toCode,
                date: Self.requestDateFormatter.string(from: Date())
            )
            segments = response.segments ?? []
            state = .success
            hasLoaded = true
        } catch where error.isCancellation {
            return
        } catch {
            state = error.isNoInternet ? .noInternet : .serverError
        }
    }

    func date(for segment: Components.Schemas.Segment) -> String {
        guard let date = (segment.start_date ?? segment.departure)?.scheduleDay else { return "" }
        return Self.dayFormatter.string(from: date)
    }

    func departureTime(for segment: Components.Schemas.Segment) -> String {
        segment.departure?.scheduleTime ?? ""
    }

    func arrivalTime(for segment: Components.Schemas.Segment) -> String {
        segment.arrival?.scheduleTime ?? ""
    }

    func duration(for segment: Components.Schemas.Segment) -> String? {
        guard let seconds = segment.duration else { return nil }
        let hours = seconds / 3600
        guard hours > 0 else { return "\(seconds / 60) мин" }
        return "\(hours) \(hoursWord(hours))"
    }

    // MARK: - Private Methods

    private func hoursWord(_ hours: Int) -> String {
        let lastTwoDigits = hours % 100
        let lastDigit = hours % 10
        if (11...14).contains(lastTwoDigits) { return "часов" }
        switch lastDigit {
        case 1: return "час"
        case 2...4: return "часа"
        default: return "часов"
        }
    }

    private static let requestDateFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.dateFormat = "yyyy-MM-dd"
        return formatter
    }()

    private static let dayFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "ru_RU")
        formatter.dateFormat = "d MMMM"
        return formatter
    }()
}
