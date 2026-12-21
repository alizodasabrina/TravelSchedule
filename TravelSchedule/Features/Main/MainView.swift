//
//  MainView.swift
//  TravelSchedule
//

import SwiftUI

struct MainView: View {
    @State private var viewModel = MainViewModel()

    var body: some View {
        VStack(spacing: 0) {
            storiesBar

            routeCard
                .padding(.horizontal, 16)
                .padding(.top, 20)

            if viewModel.routeSearch != nil {
                findButton
                    .padding(.top, 16)
            }

            Spacer()
        }
        .appBackground()
        .task {
            await viewModel.loadStations()
        }
        .fullScreenCover(item: $viewModel.activeField) { field in
            NavigationStack {
                CityListView(stationsListViewModel: viewModel.stationsListViewModel, onSelect: { city, station in
                    viewModel.didSelect(city: city, station: station, for: field)
                })
            }
            .task {
                await viewModel.loadStations()
            }
        }
        .navigationDestination(for: RouteSearch.self) { search in
            CarrierListView(search: search)
        }
    }

    private var storiesBar: some View {
        StoriesBarView(stories: viewModel.stories, viewedStoryIDs: viewModel.viewedStoryIDs) { story in
            viewModel.didTapStory(story)
        }
        .fixedSize(horizontal: false, vertical: true)
        .fullScreenCover(item: $viewModel.selectedStory) { _ in
            StoriesView(
                stories: viewModel.stories,
                startIndex: viewModel.selectedStoryIndex,
                viewedStoryIDs: $viewModel.viewedStoryIDs
            )
        }
    }

    private var routeCard: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 20)
                .fill(Color(.accent))

            HStack(spacing: 0) {
                VStack(spacing: 0) {
                    fieldRow(title: "Откуда", text: viewModel.fromEndpoint?.title) { viewModel.didTapField(.from) }
                    fieldRow(title: "Куда", text: viewModel.toEndpoint?.title) { viewModel.didTapField(.to) }
                }
                .background(Color.white)
                .clipShape(RoundedRectangle(cornerRadius: 20))
                .padding(.vertical, 16)
                .padding(.leading, 16)

                Button(action: viewModel.didTapSwapButton) {
                    Image(.iconChange)
                        .foregroundStyle(Color(.accent))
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
                    .font(.system(size: 17, weight: .regular))
                    .tracking(-0.41)
                    .lineLimit(1)
                    .truncationMode(.tail)
                    .foregroundStyle(text == nil ? Color(.grayUniversal) : Color(.cardText))
                Spacer()
            }
            .padding(.horizontal, 13)
            .frame(height: 48)
        }
    }

    private var findButton: some View {
        Group {
            if let routeSearch = viewModel.routeSearch {
                NavigationLink(value: routeSearch) {
                    Text("Найти")
                        .font(.system(size: 17, weight: .bold))
                        .foregroundStyle(.white)
                        .frame(width: 150, height: 60)
                        .background(Color(.accent))
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                }
            }
        }
    }
}

#Preview {
    MainView()
}
