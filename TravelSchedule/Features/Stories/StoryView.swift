//
//  StoryView.swift
//  TravelSchedule
//

import SwiftUI

struct StoryView: View {
    private enum Constants {
        static let spacing: CGFloat = 16
        static let titleFontSize: CGFloat = 34
        static let titleLineLimit = 2
        static let descriptionFontSize: CGFloat = 20
        static let descriptionLineLimit = 3
        static let horizontalPadding: CGFloat = 16
        static let bottomPadding: CGFloat = 40
    }

    // MARK: - Properties

    let story: Story

    // MARK: - Body

    var body: some View {
        Color.clear
            .overlay {
                Image(story.image)
                    .resizable()
                    .scaledToFill()
            }
            .clipped()
            .overlay(alignment: .bottomLeading) {
                texts
            }
    }

    // MARK: - Private Views

    private var texts: some View {
        VStack(alignment: .leading, spacing: Constants.spacing) {
            Text(story.title)
                .font(.system(size: Constants.titleFontSize, weight: .bold))
                .lineLimit(Constants.titleLineLimit)

            Text(story.description)
                .font(.system(size: Constants.descriptionFontSize))
                .lineLimit(Constants.descriptionLineLimit)
        }
        .foregroundStyle(.white)
        .padding(.horizontal, Constants.horizontalPadding)
        .padding(.bottom, Constants.bottomPadding)
    }
}

#Preview {
    StoryView(story: Story.mocks[0])
}
