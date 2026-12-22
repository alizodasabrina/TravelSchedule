//
//  FilterView.swift
//  TravelSchedule
//

import SwiftUI

struct FilterView: View {
    @Binding var options: FilterOptions

    @Environment(\.dismiss) private var dismiss
    @State private var viewModel: FilterViewModel

    init(options: Binding<FilterOptions>) {
        _options = options
        _viewModel = State(initialValue: FilterViewModel(options: options.wrappedValue))
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            VStack(alignment: .leading, spacing: 0) {
                Text("Время отправления")
                    .font(.system(size: 24, weight: .bold))
                    .padding(.bottom, 16)

                ForEach(DepartureTime.allCases, id: \.self) { time in
                    row(
                        title: time.rawValue,
                        icon: viewModel.isSelected(time) ? .iconCheckboxOn : .iconCheckboxOff,
                        action: { viewModel.didTapTime(time) }
                    )
                }
            }

            VStack(alignment: .leading, spacing: 0) {
                Text("Показывать варианты с пересадками")
                    .font(.system(size: 24, weight: .bold))
                    .fixedSize(horizontal: false, vertical: true)
                    .padding(.bottom, 16)

                row(title: "Да", icon: viewModel.options.showTransfers == true ? .iconRadioOn : .iconRadioOff, action: { viewModel.didSelectTransfers(true) })
                row(title: "Нет", icon: viewModel.options.showTransfers == false ? .iconRadioOn : .iconRadioOff, action: { viewModel.didSelectTransfers(false) })
            }

            Spacer()

            if viewModel.options.isActive {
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
        .onChange(of: viewModel.options) { _, newOptions in
            options = newOptions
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
