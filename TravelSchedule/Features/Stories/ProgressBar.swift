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
        HStack(spacing: Constants.sectionSpacing) {
            ForEach(0..<numberOfSections, id: \.self) { index in
                ProgressSegmentView(fill: fill(for: index))
            }
        }
        .frame(height: Constants.height)
    }

    private func fill(for index: Int) -> CGFloat {
        let sectionProgress = progress * CGFloat(numberOfSections) - CGFloat(index)
        return min(max(sectionProgress, 0), 1)
    }
}

// MARK: - ProgressSegmentView

private struct ProgressSegmentView: View {
    let fill: CGFloat

    var body: some View {
        GeometryReader { geometry in
            ZStack(alignment: .leading) {
                RoundedRectangle(cornerRadius: Constants.cornerRadius)
                    .foregroundStyle(.white)

                RoundedRectangle(cornerRadius: Constants.cornerRadius)
                    .frame(width: fill * geometry.size.width)
                    .foregroundStyle(Color(.accent))
            }
        }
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
