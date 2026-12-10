//
//  BackButton.swift
//  TravelSchedule
//

import SwiftUI

struct BackButton: View {
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        Button(action: { dismiss() }) {
            Image(systemName: SystemImage.chevronLeft)
                .font(.system(size: 17, weight: .semibold))
        }
        .tint(.primary)
    }
}
