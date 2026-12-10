//
//  StoryPreviewCell.swift
//  TravelSchedule
//

import SwiftUI

struct StoryPreviewCell: View {
    private enum Constants {
        static let width: CGFloat = 92
        static let height: CGFloat = 140
        static let cornerRadius: CGFloat = 16
        static let borderWidth: CGFloat = 4
        static let viewedOpacity: CGFloat = 0.5
        static let titleFontSize: CGFloat = 12
        static let titleLineLimit = 3
        static let titleHorizontalPadding: CGFloat = 8
        static let titleBottomPadding: CGFloat = 12
    }

    // MARK: - Properties

    let story: Story
    let isViewed: Bool

    // MARK: - Body

    var body: some View {
        Image(story.previewImage)
            .resizable()
            .scaledToFill()
            .frame(width: Constants.width, height: Constants.height)
            .overlay(alignment: .bottomLeading) {
                title
            }
            .clipShape(RoundedRectangle(cornerRadius: Constants.cornerRadius))
            .overlay {
                if !isViewed {
                    RoundedRectangle(cornerRadius: Constants.cornerRadius)
                        .strokeBorder(Color(.accent), lineWidth: Constants.borderWidth)
                }
            }
            .opacity(isViewed ? Constants.viewedOpacity : 1)
    }

    // MARK: - Private Views

    private var title: some View {
        Text(story.title)
            .font(.system(size: Constants.titleFontSize))
            .foregroundStyle(.white)
            .lineLimit(Constants.titleLineLimit)
            .padding(.horizontal, Constants.titleHorizontalPadding)
            .padding(.bottom, Constants.titleBottomPadding)
    }
}

#Preview {
    HStack {
        StoryPreviewCell(story: Story.mocks[0], isViewed: false)
        StoryPreviewCell(story: Story.mocks[1], isViewed: true)
    }
}
