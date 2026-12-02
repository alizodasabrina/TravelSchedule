//
//  CarrierCardView.swift
//  TravelSchedule
//

import SwiftUI

struct CarrierCardView: View {
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        Text("Карточка перевозчика")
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
}

#Preview {
    CarrierCardView()
}
