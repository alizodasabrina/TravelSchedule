//
//  StationListView.swift
//  TravelSchedule
//

import SwiftUI

struct StationListView: View {
    let stationsListViewModel: StationsListViewModel
    let onSelect: (Station) -> Void

    @State private var viewModel: StationListViewModel

    init(city: City, stationsListViewModel: StationsListViewModel, onSelect: @escaping (Station) -> Void) {
        self.stationsListViewModel = stationsListViewModel
        self.onSelect = onSelect
        _viewModel = State(initialValue: StationListViewModel(city: city))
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
        .task(id: stationsListViewModel.state) {
            viewModel.updateStations(from: stationsListViewModel)
        }
    }

    private var content: some View {
        VStack(spacing: 0) {
            SearchField(text: $viewModel.searchText)
                .padding(.horizontal, 16)
                .padding(.top, 8)

            if viewModel.filteredStations.isEmpty {
                Spacer()
                Text("Станция не найдена")
                    .font(.system(size: 24, weight: .bold))
                Spacer()
            } else {
                ScrollView {
                    LazyVStack(spacing: 0) {
                        ForEach(viewModel.filteredStations) { station in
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
