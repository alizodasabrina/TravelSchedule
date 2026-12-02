//
//  Station.swift
//  TravelSchedule
//

import Foundation

struct Station: Identifiable, Hashable {
    let id = UUID()
    let title: String

    static let mock: [Station] = [
        Station(title: "Киевский вокзал"),
        Station(title: "Курский вокзал"),
        Station(title: "Ярославский вокзал"),
        Station(title: "Белорусский вокзал"),
        Station(title: "Савеловский вокзал"),
        Station(title: "Ленинградский вокзал"),
    ]
}
