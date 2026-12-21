//
//  CityListView.swift
//  TravelSchedule
//

import SwiftUI

struct CityListView: View {
    let onSelect: (City, Station) -> Void

    @State private var viewModel: CityListViewModel

    init(stationsListViewModel: StationsListViewModel, onSelect: @escaping (City, Station) -> Void) {
        self.onSelect = onSelect
        _viewModel = State(initialValue: CityListViewModel(stationsListViewModel: stationsListViewModel))
    }

    var body: some View {
        Group {
            switch viewModel.state {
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
        .navigationTitle("Выбор города")
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                BackButton()
            }
        }
        .navigationDestination(for: City.self) { city in
            StationListView(city: city, stationsListViewModel: viewModel.stationsListViewModel, onSelect: { station in
                onSelect(city, station)
            })
        }
    }

    private var content: some View {
        VStack(spacing: 0) {
            SearchField(text: $viewModel.searchText)
                .padding(.horizontal, 16)
                .padding(.top, 8)

            if viewModel.filteredCities.isEmpty {
                Spacer()
                Text("Город не найден")
                    .font(.system(size: 24, weight: .bold))
                Spacer()
            } else {
                ScrollView {
                    LazyVStack(spacing: 0) {
                        ForEach(viewModel.filteredCities) { city in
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
