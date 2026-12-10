//
//  Station.swift
//  TravelSchedule
//

import Foundation

struct Station: Identifiable, Hashable {
    let id = UUID()
    let title: String
    let code: String?

    init(title: String, code: String? = nil) {
        self.title = title
        self.code = code
    }
}
