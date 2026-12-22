//
//  FilterOptions.swift
//  TravelSchedule
//

import Foundation

struct FilterOptions: Equatable, Sendable {
    var selectedTimes: Set<DepartureTime> = []
    var showTransfers: Bool?

    var isActive: Bool {
        !selectedTimes.isEmpty || showTransfers != nil
    }
}
