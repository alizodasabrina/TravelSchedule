//
//  SearchServiceProtocol.swift
//  TravelSchedule
//

typealias RouteSegments = Components.Schemas.Segments

protocol SearchServiceProtocol {
    func getScheduleBetweenStations(from: String, to: String, date: String?) async throws -> RouteSegments
}
