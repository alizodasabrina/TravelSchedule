//
//  StoriesBarView.swift
//  TravelSchedule
//

import SwiftUI

struct StoriesBarView: View {
    private enum Constants {
        static let spacing: CGFloat = 12
        static let horizontalPadding: CGFloat = 16
        static let verticalPadding: CGFloat = 24
    }

    // MARK: - Properties

    let stories: [Story]
    let viewedStoryIDs: Set<Int>
    let onSelect: (Story) -> Void

    // MARK: - Body

    var body: some View {
        ScrollView(.horizontal) {
            LazyHStack(spacing: Constants.spacing) {
                ForEach(stories) { story in
                    Button {
                        onSelect(story)
                    } label: {
                        StoryPreviewCell(story: story, isViewed: viewedStoryIDs.contains(story.id))
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.horizontal, Constants.horizontalPadding)
            .padding(.vertical, Constants.verticalPadding)
        }
        .scrollIndicators(.hidden)
    }
}

#Preview {
    StoriesBarView(
        stories: Story.mocks,
        viewedStoryIDs: [3, 4],
        onSelect: { _ in }
    )
}
