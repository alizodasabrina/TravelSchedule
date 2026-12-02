//
//  FilterView.swift
//  TravelSchedule
//

import SwiftUI

struct FilterView: View {
    @Binding var options: FilterOptions
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        VStack(alignment: .leading, spacing: 32) {
            VStack(alignment: .leading, spacing: 24) {
                Text("Время отправления")
                    .font(.system(size: 24, weight: .bold))

                ForEach(DepartureTime.allCases, id: \.self) { time in
                    Button(action: { toggle(time) }) {
                        HStack {
                            Text(time.rawValue)
                            Spacer()
                            Image(systemName: options.selectedTimes.contains(time) ? "checkmark.square.fill" : "square")
                        }
                        .foregroundColor(.primary)
                    }
                }
            }

            VStack(alignment: .leading, spacing: 24) {
                Text("Показывать варианты с пересадками")
                    .font(.system(size: 24, weight: .bold))

                radioRow(title: "Да", value: true)
                radioRow(title: "Нет", value: false)
            }

            Spacer()

            if options.isActive {
                Button(action: { dismiss() }) {
                    Text("Применить")
                        .foregroundColor(.white)
                        .font(.system(size: 17, weight: .bold))
                        .frame(maxWidth: .infinity, maxHeight: 60)
                        .background(Color.accentColor)
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                }
            }
        }
        .padding(16)
        .navigationTitle("Фильтрация")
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
    }

    private func toggle(_ time: DepartureTime) {
        if options.selectedTimes.contains(time) {
            options.selectedTimes.remove(time)
        } else {
            options.selectedTimes.insert(time)
        }
    }

    private func radioRow(title: String, value: Bool) -> some View {
        Button(action: { options.showTransfers = value }) {
            HStack {
                Text(title)
                Spacer()
                Image(systemName: options.showTransfers == value ? "record.circle.fill" : "circle")
            }
            .foregroundColor(.primary)
        }
    }
}

#Preview {
    NavigationStack {
        FilterView(options: .constant(FilterOptions()))
    }
}
