//
//  StationListViewModel.swift
//  TravelSchedule
//

import Foundation

@MainActor
@Observable
final class StationListViewModel {
    // MARK: - Properties

    let city: City
    var searchText = ""

    var filteredStations: [Station] {
        guard !searchText.isEmpty else { return stations }
        return stations.filter { $0.title.localizedCaseInsensitiveContains(searchText) }
    }

    private var stations: [Station] = []

    // MARK: - Init

    init(city: City) {
        self.city = city
    }

    // MARK: - Public Methods

    func updateStations(from stationsListViewModel: StationsListViewModel) {
        stations = stationsListViewModel.stations(for: city)
    }
}
