//
//  CityListView.swift
//  TravelSchedule
//

import SwiftUI

struct CityListView: View {
    let stationsListViewModel: StationsListViewModel
    let onSelect: (City, Station) -> Void

    @State private var searchText = ""

    private var filteredCities: [City] {
        searchText.isEmpty ? City.mock : City.mock.filter { $0.title.localizedCaseInsensitiveContains(searchText) }
    }

    var body: some View {
        Group {
            switch stationsListViewModel.state {
            case .noInternet:
                NoInternetView()
            case .serverError:
                ServerErrorView()
            case .loading, .success:
                content
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .appBackground()
        .navigationTitle("Выбор города")
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                BackButton()
            }
        }
        .navigationDestination(for: City.self) { city in
            StationListView(city: city, stationsListViewModel: stationsListViewModel, onSelect: { station in
                onSelect(city, station)
            })
        }
        .onAppear {
            stationsListViewModel.loadIfNeeded()
        }
    }

    private var content: some View {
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
                ScrollView {
                    LazyVStack(spacing: 0) {
                        ForEach(filteredCities) { city in
                            NavigationLink(value: city) {
                                ListRowContent(title: city.title) {
                                    Image(.iconChevron)
                                        .foregroundStyle(.primary)
                                }
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding(.horizontal, 16)
                }
            }
        }
    }
}

#Preview {
    NavigationStack {
        CityListView(stationsListViewModel: StationsListViewModel(), onSelect: { _, _ in })
    }
}
