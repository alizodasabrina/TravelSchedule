//
//  CarrierCardView.swift
//  TravelSchedule
//

import SwiftUI

struct CarrierCardView: View {

    var body: some View {
        Text("Карточка перевозчика")
            .toolbar(.hidden, for: .tabBar)
            .navigationBarBackButtonHidden(true)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    BackButton()
                }
            }
    }
}

#Preview {
    CarrierCardView()
}
