//
//  ProgressBar.swift
//  TravelSchedule
//

import SwiftUI

private enum Constants {
    static let cornerRadius: CGFloat = 3
    static let height: CGFloat = 6
    static let sectionSpacing: CGFloat = 6
}

struct ProgressBar: View {
    let numberOfSections: Int
    let progress: CGFloat

    var body: some View {
        GeometryReader { geometry in
            ZStack(alignment: .leading) {
                RoundedRectangle(cornerRadius: Constants.cornerRadius)
                    .frame(width: geometry.size.width, height: Constants.height)
                    .foregroundStyle(.white)

                RoundedRectangle(cornerRadius: Constants.cornerRadius)
                    .frame(
                        width: min(progress * geometry.size.width, geometry.size.width),
                        height: Constants.height
                    )
                    .foregroundStyle(Color(.accent))
            }
            .mask {
                MaskView(numberOfSections: numberOfSections)
            }
        }
        .frame(height: Constants.height)
    }
}

// MARK: - MaskView

private struct MaskView: View {
    let numberOfSections: Int

    var body: some View {
        HStack(spacing: Constants.sectionSpacing) {
            ForEach(0..<numberOfSections, id: \.self) { _ in
                MaskFragmentView()
            }
        }
    }
}

// MARK: - MaskFragmentView

private struct MaskFragmentView: View {
    var body: some View {
        RoundedRectangle(cornerRadius: Constants.cornerRadius)
            .fixedSize(horizontal: false, vertical: true)
            .frame(height: Constants.height)
            .foregroundStyle(.white)
    }
}

#Preview {
    Color(.blackUniversal)
        .ignoresSafeArea()
        .overlay(
            ProgressBar(numberOfSections: 3, progress: 0.5)
                .padding()
        )
}
