//
//  ListRowContent.swift
//  TravelSchedule
//

import SwiftUI

struct ListRowContent<Trailing: View>: View {
    let title: String
    var titleColor: Color
    let trailing: () -> Trailing

    init(
        title: String,
        titleColor: Color = .primary,
        @ViewBuilder trailing: @escaping () -> Trailing = { EmptyView() }
    ) {
        self.title = title
        self.titleColor = titleColor
        self.trailing = trailing
    }

    var body: some View {
        HStack {
            Text(title)
                .foregroundStyle(titleColor)
            Spacer()
            trailing()
        }
        .frame(height: 60)
        .contentShape(Rectangle())
    }
}
