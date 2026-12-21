//
//  MainViewModel.swift
//  TravelSchedule
//

import Foundation

@MainActor
@Observable
final class MainViewModel {
    enum ActiveField: Identifiable {
        case from
        case to

        var id: Self { self }
    }

    // MARK: - Properties

    let stories: [Story]
    let stationsListViewModel: StationsListViewModel

    private(set) var fromEndpoint: RouteEndpoint?
    private(set) var toEndpoint: RouteEndpoint?
    var activeField: ActiveField?
    var selectedStory: Story?
    var viewedStoryIDs: Set<Int> = []

    var routeSearch: RouteSearch? {
        guard let fromEndpoint, let toEndpoint else { return nil }
        return RouteSearch(from: fromEndpoint, to: toEndpoint)
    }

    var selectedStoryIndex: Int {
        stories.firstIndex { $0.id == selectedStory?.id } ?? 0
    }

    // MARK: - Init

    init(stories: [Story] = Story.mocks, stationsListViewModel: StationsListViewModel = StationsListViewModel()) {
        self.stories = stories
        self.stationsListViewModel = stationsListViewModel
    }

    // MARK: - Public Methods

    func loadStations() async {
        await stationsListViewModel.loadIfNeeded()
    }

    func didTapField(_ field: ActiveField) {
        activeField = field
    }

    func didSelect(city: City, station: Station, for field: ActiveField) {
        let endpoint = RouteEndpoint(city: city, station: station)
        switch field {
        case .from: fromEndpoint = endpoint
        case .to: toEndpoint = endpoint
        }
        activeField = nil
    }

    func didTapSwapButton() {
        swap(&fromEndpoint, &toEndpoint)
    }

    func didTapStory(_ story: Story) {
        selectedStory = story
    }
}
