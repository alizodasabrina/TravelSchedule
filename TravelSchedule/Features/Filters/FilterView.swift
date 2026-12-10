//
//  FilterView.swift
//  TravelSchedule
//

import SwiftUI

struct FilterView: View {
    @Binding var options: FilterOptions
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            VStack(alignment: .leading, spacing: 0) {
                Text("Время отправления")
                    .font(.system(size: 24, weight: .bold))
                    .padding(.bottom, 16)

                ForEach(DepartureTime.allCases, id: \.self) { time in
                    row(
                        title: time.rawValue,
                        icon: options.selectedTimes.contains(time) ? .iconCheckboxOn : .iconCheckboxOff,
                        action: { toggle(time) }
                    )
                }
            }

            VStack(alignment: .leading, spacing: 0) {
                Text("Показывать варианты с пересадками")
                    .font(.system(size: 24, weight: .bold))
                    .fixedSize(horizontal: false, vertical: true)
                    .padding(.bottom, 16)

                row(title: "Да", icon: options.showTransfers == true ? .iconRadioOn : .iconRadioOff, action: { options.showTransfers = true })
                row(title: "Нет", icon: options.showTransfers == false ? .iconRadioOn : .iconRadioOff, action: { options.showTransfers = false })
            }

            Spacer()

            if options.isActive {
                Button(action: { dismiss() }) {
                    Text("Применить")
                        .foregroundStyle(.white)
                        .font(.system(size: 17, weight: .bold))
                        .frame(maxWidth: .infinity, maxHeight: 60)
                        .background(Color(.accent))
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                }
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
        .appBackground()
        .toolbar(.hidden, for: .tabBar)
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                BackButton()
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

    private func row(title: String, icon: ImageResource, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            ListRowContent(title: title) {
                Image(icon)
                    .foregroundStyle(.primary)
                    .frame(width: 24, height: 24)
            }
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    NavigationStack {
        FilterView(options: .constant(FilterOptions()))
    }
}
