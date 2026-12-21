//
//  FilterViewModel.swift
//  TravelSchedule
//

import Foundation

@MainActor
@Observable
final class FilterViewModel {
    // MARK: - Properties

    private(set) var options: FilterOptions

    // MARK: - Init

    init(options: FilterOptions) {
        self.options = options
    }

    // MARK: - Public Methods

    func isSelected(_ time: DepartureTime) -> Bool {
        options.selectedTimes.contains(time)
    }

    func didTapTime(_ time: DepartureTime) {
        if options.selectedTimes.contains(time) {
            options.selectedTimes.remove(time)
        } else {
            options.selectedTimes.insert(time)
        }
    }

    func didSelectTransfers(_ showTransfers: Bool) {
        options.showTransfers = showTransfers
    }
}
