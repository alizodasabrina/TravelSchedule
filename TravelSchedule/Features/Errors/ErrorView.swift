//
//  ErrorView.swift
//  TravelSchedule
//

import SwiftUI

struct ErrorView: View {
    let image: ImageResource
    let message: String

    var body: some View {
        VStack(spacing: 16) {
            Image(image)
                .resizable()
                .scaledToFit()
                .frame(width: 223, height: 223)
            Text(message)
                .font(.system(size: 24, weight: .bold))
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .appBackground()
    }
}

struct NoInternetView: View {
    var body: some View {
        ErrorView(image: .noInternet, message: "Нет интернета")
    }
}

struct ServerErrorView: View {
    var body: some View {
        ErrorView(image: .serverError, message: "Ошибка сервера")
    }
}

#Preview("No Internet") {
    NoInternetView()
}

#Preview("Server Error") {
    ServerErrorView()
}
