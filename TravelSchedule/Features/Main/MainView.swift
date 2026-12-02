//
//  MainView.swift
//  TravelSchedule
//

import SwiftUI

struct RouteEndpoint: Hashable {
    let city: City
    let station: Station

    var title: String { "\(city.title) (\(station.title))" }
}

struct RouteSearch: Hashable {
    let from: RouteEndpoint
    let to: RouteEndpoint
}

struct MainView: View {
    private enum ActiveField: Identifiable {
        case from
        case to

        var id: Self { self }
    }

    @State private var fromEndpoint: RouteEndpoint?
    @State private var toEndpoint: RouteEndpoint?
    @State private var activeField: ActiveField?

    private var canSearch: Bool {
        fromEndpoint != nil && toEndpoint != nil
    }

    var body: some View {
        VStack(spacing: 0) {
            routeCard
                .padding(.horizontal, 16)
                .padding(.top, 20)

            if canSearch {
                findButton
                    .padding(.top, 16)
            }

            Spacer()
        }
        .fullScreenCover(item: $activeField) { field in
            NavigationStack {
                CityListView(onSelect: { city, station in
                    let endpoint = RouteEndpoint(city: city, station: station)
                    switch field {
                    case .from: fromEndpoint = endpoint
                    case .to: toEndpoint = endpoint
                    }
                    activeField = nil
                })
            }
        }
        .navigationDestination(for: RouteSearch.self) { search in
            CarrierListView(search: search)
        }
    }

    private var routeCard: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 20)
                .fill(Color.accentColor)

            HStack(spacing: 0) {
                VStack(spacing: 0) {
                    fieldRow(title: "Откуда", text: fromEndpoint?.title) { activeField = .from }
                    Divider()
                        .padding(.leading, 16)
                    fieldRow(title: "Куда", text: toEndpoint?.title) { activeField = .to }
                }
                .background(Color.white)
                .clipShape(RoundedRectangle(cornerRadius: 16))
                .padding(.vertical, 16)
                .padding(.leading, 16)

                Button(action: swapCities) {
                    Image(systemName: "arrow.2.squarepath")
                        .foregroundColor(.accentColor)
                        .frame(width: 36, height: 36)
                        .background(Color.white)
                        .clipShape(Circle())
                }
                .padding(.horizontal, 16)
            }
        }
        .frame(height: 128)
    }

    private func fieldRow(title: String, text: String?, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            HStack {
                Text(text ?? title)
                    .foregroundColor(text == nil ? .secondary : .primary)
                Spacer()
            }
            .padding(.horizontal, 16)
            .frame(height: 48)
        }
    }

    private func swapCities() {
        swap(&fromEndpoint, &toEndpoint)
    }

    private var findButton: some View {
        Group {
            if let fromEndpoint, let toEndpoint {
                NavigationLink(value: RouteSearch(from: fromEndpoint, to: toEndpoint)) {
                    Text("Найти")
                        .font(.system(size: 17, weight: .bold))
                        .foregroundColor(.white)
                        .padding(.horizontal, 32)
                        .padding(.vertical, 12)
                        .background(Color.accentColor)
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                }
            }
        }
    }
}

#Preview {
    MainView()
}
