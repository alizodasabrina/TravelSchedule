//
//  NetworkClient.swift
//  TravelSchedule
//

import Foundation
import OpenAPIRuntime
import OpenAPIURLSession

actor NetworkClient {
    private enum Constants {
        static let apiKeyInfoKey = "RASP_API_KEY"
        static let requestTimeout: TimeInterval = 180
    }

    // MARK: - Properties

    static let shared = NetworkClient()

    private let client: Client?
    private let apiKey: String?

    // MARK: - Init

    init(bundle: Bundle = .main) {
        let configuration = URLSessionConfiguration.default
        configuration.timeoutIntervalForRequest = Constants.requestTimeout
        configuration.timeoutIntervalForResource = Constants.requestTimeout
        let session = URLSession(configuration: configuration)

        client = (try? Servers.Server1.url()).map {
            Client(serverURL: $0, transport: URLSessionTransport(configuration: .init(session: session)))
        }

        let apiKey = bundle.object(forInfoDictionaryKey: Constants.apiKeyInfoKey) as? String
        self.apiKey = apiKey?.isEmpty == false ? apiKey : nil
    }

    // MARK: - Public Methods

    func getScheduleBetweenStations(from: String, to: String, date: String?) async throws -> RouteSegments {
        let (client, apiKey) = try configuration()
        return try await SearchService(client: client, apiKey: apiKey)
            .getScheduleBetweenStations(from: from, to: to, date: date)
    }

    func getAllStations() async throws -> AllStations {
        let (client, apiKey) = try configuration()
        return try await StationsListService(client: client, apiKey: apiKey).getAllStations()
    }

    func getCarrierInfo(code: String, system: String?) async throws -> CarrierInfo {
        let (client, apiKey) = try configuration()
        return try await CarrierService(client: client, apiKey: apiKey).getCarrierInfo(code: code, system: system)
    }

    func getCopyright() async throws -> CopyrightInfo {
        let (client, apiKey) = try configuration()
        return try await CopyrightService(client: client, apiKey: apiKey).getCopyright()
    }

    func getNearestCity(lat: Double, lng: Double) async throws -> NearestCity {
        let (client, apiKey) = try configuration()
        return try await NearestSettlementService(client: client, apiKey: apiKey).getNearestCity(lat: lat, lng: lng)
    }

    func getNearestStations(lat: Double, lng: Double, distance: Int) async throws -> NearestStations {
        let (client, apiKey) = try configuration()
        return try await NearestStationsService(client: client, apiKey: apiKey)
            .getNearestStations(lat: lat, lng: lng, distance: distance)
    }

    func getStationSchedule(station: String) async throws -> StationSchedule {
        let (client, apiKey) = try configuration()
        return try await ScheduleService(client: client, apiKey: apiKey).getStationSchedule(station: station)
    }

    func getRouteStations(uid: String) async throws -> RouteStations {
        let (client, apiKey) = try configuration()
        return try await ThreadService(client: client, apiKey: apiKey).getRouteStations(uid: uid)
    }

    // MARK: - Private Methods

    private func configuration() throws -> (Client, String) {
        guard let client, let apiKey else {
            throw NetworkClientError.notConfigured
        }
        return (client, apiKey)
    }
}
