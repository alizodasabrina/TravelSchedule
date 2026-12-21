//
//  RouteEndpoint.swift
//  TravelSchedule
//

struct RouteEndpoint: Hashable, Sendable {
    let city: City
    let station: Station

    var title: String {
        station.title.hasPrefix(city.title) ? station.title : "\(city.title) (\(station.title))"
    }
}
