//
//  CityListView.swift
//  TravelSchedule
//

import SwiftUI

struct CityListView: View {
    let onSelect: (City, Station) -> Void

    @Environment(\.dismiss) private var dismiss
    @State private var searchText = ""

    private var filteredCities: [City] {
        guard !searchText.isEmpty else { return City.mock }
        return City.mock.filter { $0.title.localizedCaseInsensitiveContains(searchText) }
    }

    var body: some View {
        VStack(spacing: 0) {
            SearchField(text: $searchText)
                .padding(.horizontal, 16)
                .padding(.top, 8)

            if filteredCities.isEmpty {
                Spacer()
                Text("Город не найден")
                    .font(.system(size: 24, weight: .bold))
                Spacer()
            } else {
                List(filteredCities) { city in
                    NavigationLink(value: city) {
                        Text(city.title)
                            .foregroundColor(.primary)
                    }
                }
                .listStyle(.plain)
            }
        }
        .navigationTitle("Выбор города")
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                Button(action: { dismiss() }) {
                    Image(systemName: "chevron.left")
                        .foregroundColor(.primary)
                }
            }
        }
        .navigationDestination(for: City.self) { city in
            StationListView(city: city, onSelect: { station in
                onSelect(city, station)
            })
        }
    }
}

#Preview {
    NavigationStack {
        CityListView(onSelect: { _, _ in })
    }
}
