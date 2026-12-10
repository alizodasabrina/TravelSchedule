//
//  ListRowContent.swift
//  TravelSchedule
//

import SwiftUI

struct ListRowContent<Trailing: View>: View {
    let title: String
    @ViewBuilder let trailing: () -> Trailing

    var body: some View {
        HStack {
            Text(title)
                .foregroundStyle(.primary)
            Spacer()
            trailing()
        }
        .frame(height: 60)
        .contentShape(Rectangle())
    }
}
