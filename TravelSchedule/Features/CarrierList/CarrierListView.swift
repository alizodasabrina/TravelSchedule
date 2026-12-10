//
//  CarrierListView.swift
//  TravelSchedule
//

import SwiftUI

struct CarrierListView: View {
    let search: RouteSearch

    @State private var viewModel: CarrierListViewModel

    init(search: RouteSearch) {
        self.search = search
        _viewModel = State(initialValue: CarrierListViewModel(search: search))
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
        .toolbar(.hidden, for: .tabBar)
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                BackButton()
            }
        }
        .navigationDestination(for: CarrierListDestination.self) { destination in
            switch destination {
            case .filters:
                FilterView(options: $viewModel.filterOptions)
            }
        }
        .task {
            await viewModel.load()
        }
    }

    private var content: some View {
        VStack(spacing: 0) {
            Text("\(search.from.title) → \(search.to.title)")
                .font(.system(size: 24, weight: .bold))
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(16)

            ZStack(alignment: .bottom) {
                if viewModel.filteredSegments.isEmpty {
                    Text("Вариантов нет")
                        .font(.system(size: 24, weight: .bold))
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                } else {
                    ScrollView {
                        VStack(spacing: 10) {
                            ForEach(viewModel.filteredSegments, id: \.self) { segment in
                                NavigationLink {
                                    CarrierCardView(carrier: segment.thread?.carrier)
                                } label: {
                                    routeCard(segment)
                                }
                            }
                        }
                        .padding(.horizontal, 16)
                        .padding(.bottom, 80)
                    }
                }

                NavigationLink(value: CarrierListDestination.filters) {
                    HStack {
                        Text("Уточнить время")
                        if viewModel.filterOptions.isActive {
                            Circle()
                                .fill(Color.red)
                                .frame(width: 8, height: 8)
                        }
                    }
                    .foregroundStyle(.white)
                    .font(.system(size: 17, weight: .bold))
                    .frame(maxWidth: .infinity, maxHeight: 60)
                    .background(Color(.accent))
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                }
                .padding(16)
            }
        }
    }

    private func routeCard(_ segment: Components.Schemas.Segment) -> some View {
        VStack(spacing: 0) {
            HStack(alignment: .top, spacing: 8) {
                AsyncImage(url: segment.thread?.carrier?.logo.flatMap(URL.init(string:))) { image in
                    image
                        .resizable()
                        .scaledToFit()
                } placeholder: {
                    Color.white
                }
                .frame(width: 38, height: 38)
                .background(Color.white)
                .clipShape(RoundedRectangle(cornerRadius: 12))
                VStack(alignment: .leading, spacing: 2) {
                    Text(segment.thread?.carrier?.title ?? "")
                        .font(.system(size: 17))
                    if segment.has_transfers == true {
                        Text("С пересадками")
                            .font(.system(size: 12))
                            .foregroundStyle(Color(.redUniversal))
                    }
                }
                Spacer()
                Text(formatDate(segment.start_date ?? segment.departure))
                    .font(.system(size: 12))
            }
            .padding([.top, .leading], 14)
            .padding(.trailing, 7)

            HStack(spacing: 4) {
                Text(formatTime(segment.departure))
                    .font(.system(size: 17))
                Rectangle().frame(height: 1).foregroundStyle(Color(.grayUniversal))
                if let duration = segment.duration {
                    Text(formatDuration(duration))
                        .font(.system(size: 12))
                }
                Rectangle().frame(height: 1).foregroundStyle(Color(.grayUniversal))
                Text(formatTime(segment.arrival))
                    .font(.system(size: 17))
            }
            .padding(.horizontal, 14)
            .frame(height: 52)
        }
        .foregroundStyle(Color(.cardText))
        .frame(height: 104)
        .background(Color(.cardBackground))
        .clipShape(RoundedRectangle(cornerRadius: 24))
    }

    private func formatDuration(_ seconds: Int) -> String {
        let hours = seconds / 3600
        guard hours > 0 else { return "\(seconds / 60) мин" }
        return "\(hours) \(hoursWord(hours))"
    }

    private func hoursWord(_ hours: Int) -> String {
        let lastTwoDigits = hours % 100
        let lastDigit = hours % 10
        if (11...14).contains(lastTwoDigits) { return "часов" }
        switch lastDigit {
        case 1: return "час"
        case 2...4: return "часа"
        default: return "часов"
        }
    }

    private func formatTime(_ raw: String?) -> String {
        raw?.scheduleTime ?? ""
    }

    private func formatDate(_ raw: String?) -> String {
        guard let date = raw?.scheduleDay else { return "" }
        return Self.dayFormatter.string(from: date)
    }

    private static let dayFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "ru_RU")
        formatter.dateFormat = "d MMMM"
        return formatter
    }()
}

#Preview {
    NavigationStack {
        CarrierListView(search: RouteSearch(
            from: RouteEndpoint(city: City(title: "Москва", code: "c213"), station: Station(title: "Ярославский вокзал")),
            to: RouteEndpoint(city: City(title: "Санкт Петербург", code: "c2"), station: Station(title: "Балтийский вокзал"))
        ))
    }
}
