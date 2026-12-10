//
//  MainView.swift
//  TravelSchedule
//

import SwiftUI

struct MainView: View {
    private enum ActiveField: Identifiable {
        case from
        case to

        var id: Self { self }
    }

    @State private var fromEndpoint: RouteEndpoint?
    @State private var toEndpoint: RouteEndpoint?
    @State private var activeField: ActiveField?
    @State private var stationsListViewModel = StationsListViewModel()
    @State private var selectedStory: Story?
    @State private var viewedStoryIDs: Set<Int> = []

    private let stories = Story.mocks

    private var canSearch: Bool {
        fromEndpoint != nil && toEndpoint != nil
    }

    var body: some View {
        VStack(spacing: 0) {
            storiesBar

            routeCard
                .padding(.horizontal, 16)
                .padding(.top, 20)

            if canSearch {
                findButton
                    .padding(.top, 16)
            }

            Spacer()
        }
        .appBackground()
        .onAppear {
            stationsListViewModel.loadIfNeeded()
        }
        .fullScreenCover(item: $activeField) { field in
            NavigationStack {
                CityListView(stationsListViewModel: stationsListViewModel, onSelect: { city, station in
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

    private var storiesBar: some View {
        StoriesBarView(stories: stories, viewedStoryIDs: viewedStoryIDs) { story in
            selectedStory = story
        }
        .fixedSize(horizontal: false, vertical: true)
        .fullScreenCover(item: $selectedStory) { story in
            StoriesView(
                stories: stories,
                startIndex: stories.firstIndex { $0.id == story.id } ?? 0,
                viewedStoryIDs: $viewedStoryIDs
            )
        }
    }

    private var routeCard: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 20)
                .fill(Color(.accent))

            HStack(spacing: 0) {
                VStack(spacing: 0) {
                    fieldRow(title: "Откуда", text: fromEndpoint?.title) { activeField = .from }
                    fieldRow(title: "Куда", text: toEndpoint?.title) { activeField = .to }
                }
                .background(Color.white)
                .clipShape(RoundedRectangle(cornerRadius: 20))
                .padding(.vertical, 16)
                .padding(.leading, 16)

                Button(action: didTapSwapButton) {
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

    private func didTapSwapButton() {
        swap(&fromEndpoint, &toEndpoint)
    }

    private var findButton: some View {
        Group {
            if let fromEndpoint, let toEndpoint {
                NavigationLink(value: RouteSearch(from: fromEndpoint, to: toEndpoint)) {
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
