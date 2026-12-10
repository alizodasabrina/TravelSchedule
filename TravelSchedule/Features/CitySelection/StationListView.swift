//
//  StationListView.swift
//  TravelSchedule
//

import SwiftUI

struct StationListView: View {
    let city: City
    let stationsListViewModel: StationsListViewModel
    let onSelect: (Station) -> Void

    @State private var searchText = ""

    @State private var stations: [Station] = []

    private var filteredStations: [Station] {
        searchText.isEmpty ? stations : stations.filter { $0.title.localizedCaseInsensitiveContains(searchText) }
    }

    var body: some View {
        Group {
            switch stationsListViewModel.state {
            case .loading:
                ProgressView()
            case .success:
                content
            case .noInternet:
                NoInternetView()
            case .serverError:
                ServerErrorView()
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .appBackground()
        .navigationTitle("Выбор станции")
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                BackButton()
            }
        }
        .onAppear {
            stationsListViewModel.loadIfNeeded()
        }
        .task(id: stationsListViewModel.state) {
            stations = stationsListViewModel.stations(for: city)
        }
    }

    private var content: some View {
        VStack(spacing: 0) {
            SearchField(text: $searchText)
                .padding(.horizontal, 16)
                .padding(.top, 8)

            if filteredStations.isEmpty {
                Spacer()
                Text("Станция не найдена")
                    .font(.system(size: 24, weight: .bold))
                Spacer()
            } else {
                ScrollView {
                    LazyVStack(spacing: 0) {
                        ForEach(filteredStations) { station in
                            Button(action: { onSelect(station) }) {
                                ListRowContent(title: station.title) {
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
        StationListView(city: City(title: "Москва", code: "c213"), stationsListViewModel: StationsListViewModel(), onSelect: { _ in })
    }
}
