//
//  SearchField.swift
//  TravelSchedule
//

import SwiftUI

struct SearchField: View {
    @Binding var text: String
    var placeholder: String = "Введите запрос"

    var body: some View {
        HStack(spacing: 8) {
            Image(systemName: SystemImage.magnifyingGlass)
                .foregroundStyle(.secondary)
            TextField(placeholder, text: $text)
                .tint(Color(.accent))
            if !text.isEmpty {
                Button(action: { text = "" }) {
                    Image(systemName: SystemImage.clearText)
                        .foregroundStyle(.secondary)
                }
            }
        }
        .padding(.horizontal, 12)
        .frame(height: 36)
        .background(Color(.tertiarySystemFill))
        .clipShape(RoundedRectangle(cornerRadius: 10))
    }
}
