//
//  SearchService.swift
//  TravelSchedule
//

final class SearchService: BaseService, SearchServiceProtocol {
    func getScheduleBetweenStations(from: String, to: String, date: String? = nil) async throws -> RouteSegments {
        let response = try await client.getSchedualBetweenStations(query: .init(
            apikey: apiKey,
            from: from,
            to: to,
            date: date
        ))
        return try response.ok.body.json
    }
}
