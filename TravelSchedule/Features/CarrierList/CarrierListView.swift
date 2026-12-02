//
//  CarrierListView.swift
//  TravelSchedule
//

import SwiftUI

struct CarrierListView: View {
    let search: RouteSearch

    @Environment(\.dismiss) private var dismiss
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
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                Button(action: { dismiss() }) {
                    Image(systemName: "chevron.left")
                        .foregroundColor(.primary)
                }
            }
        }
        .navigationDestination(for: String.self) { _ in
            FilterView(options: $viewModel.filterOptions)
        }
        .task {
            await viewModel.load()
        }
    }

    private var content: some View {
        VStack(spacing: 0) {
            Text("\(search.from.title) → \(search.to.title)")
                .font(.system(size: 24, weight: .bold))
                .padding(16)

            ZStack(alignment: .bottom) {
                if viewModel.filteredSegments.isEmpty {
                    Text("Вариантов нет")
                        .font(.system(size: 24, weight: .bold))
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                } else {
                    ScrollView {
                        VStack(spacing: 8) {
                            ForEach(viewModel.filteredSegments, id: \.self) { segment in
                                NavigationLink {
                                    CarrierCardView()
                                } label: {
                                    routeCard(segment)
                                }
                            }
                        }
                        .padding(.horizontal, 16)
                        .padding(.bottom, 80)
                    }
                }

                NavigationLink(value: "filters") {
                    HStack {
                        Text("Уточнить время")
                        if viewModel.filterOptions.isActive {
                            Circle()
                                .fill(Color.red)
                                .frame(width: 8, height: 8)
                        }
                    }
                    .foregroundColor(.white)
                    .font(.system(size: 17, weight: .bold))
                    .frame(maxWidth: .infinity, maxHeight: 60)
                    .background(Color.accentColor)
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                }
                .padding(16)
            }
        }
    }

    private func routeCard(_ segment: Components.Schemas.Segment) -> some View {
        VStack(alignment: .leading, spacing: 18) {
            HStack(alignment: .top) {
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color(.systemGray4))
                    .frame(width: 38, height: 38)
                VStack(alignment: .leading) {
                    Text(segment.thread?.carrier?.title ?? "")
                        .foregroundColor(.primary)
                    if segment.has_transfers == true {
                        Text("С пересадками")
                            .font(.system(size: 12))
                            .foregroundColor(.red)
                    }
                }
                Spacer()
            }
            HStack {
                Text(formatTime(segment.departure))
                Rectangle().frame(height: 1).foregroundColor(.secondary)
                if let duration = segment.duration {
                    Text(formatDuration(duration))
                        .font(.system(size: 12))
                }
                Rectangle().frame(height: 1).foregroundColor(.secondary)
                Text(formatTime(segment.arrival))
            }
            .foregroundColor(.primary)
        }
        .padding()
        .background(Color(.systemGray6))
        .clipShape(RoundedRectangle(cornerRadius: 24))
    }

    private func formatDuration(_ seconds: Int) -> String {
        let hours = seconds / 3600
        return "\(hours) часов"
    }

    private func formatTime(_ raw: String?) -> String {
        guard let raw else { return "" }
        let timePart = raw.split(separator: " ").last.map(String.init) ?? raw
        let components = timePart.split(separator: ":")
        guard components.count >= 2 else { return timePart }
        return "\(components[0]):\(components[1])"
    }
}

#Preview {
    NavigationStack {
        CarrierListView(search: RouteSearch(
            from: RouteEndpoint(city: City(title: "Москва", code: "c146"), station: Station(title: "Ярославский вокзал")),
            to: RouteEndpoint(city: City(title: "Санкт Петербург", code: "c213"), station: Station(title: "Балтийский вокзал"))
        ))
    }
}
