//
//  CityListViewModel.swift
//  TravelSchedule
//

import Foundation

@MainActor
@Observable
final class CityListViewModel {
    // MARK: - Properties

    let stationsListViewModel: StationsListViewModel
    var searchText = ""

    var state: StationsListState {
        stationsListViewModel.state
    }

    var filteredCities: [City] {
        let cities = stationsListViewModel.cities
        guard !searchText.isEmpty else { return cities }
        return cities.filter { $0.title.localizedCaseInsensitiveContains(searchText) }
    }

    // MARK: - Init

    init(stationsListViewModel: StationsListViewModel) {
        self.stationsListViewModel = stationsListViewModel
    }
}
