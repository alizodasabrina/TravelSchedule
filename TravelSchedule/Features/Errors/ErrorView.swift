//
//  ErrorView.swift
//  TravelSchedule
//

import SwiftUI

struct ErrorView: View {
    let imageName: String
    let message: String

    var body: some View {
        VStack(spacing: 16) {
            Image(imageName)
                .resizable()
                .scaledToFit()
                .frame(width: 223, height: 223)
            Text(message)
                .font(.system(size: 24, weight: .bold))
        }
    }
}

struct NoInternetView: View {
    var body: some View {
        ErrorView(imageName: "NoInternet", message: "Нет интернета")
    }
}

struct ServerErrorView: View {
    var body: some View {
        ErrorView(imageName: "ServerError", message: "Ошибка сервера")
    }
}

#Preview("No Internet") {
    NoInternetView()
}

#Preview("Server Error") {
    ServerErrorView()
}
