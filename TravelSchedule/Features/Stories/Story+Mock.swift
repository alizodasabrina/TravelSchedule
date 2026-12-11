//
//  Story+Mock.swift
//  TravelSchedule
//

import SwiftUI

extension Story {
    private enum Constants {
        static let storiesCount = 9
        static let previewImagePrefix = "StoryPreview"
        static let imagePrefix = "Story"
        static let title = Array(repeating: "Text", count: 10).joined(separator: " ")
        static let description = Array(repeating: "Text", count: 30).joined(separator: " ")
    }

    static let mocks: [Story] = (1...Constants.storiesCount).map { index in
        Story(
            id: index,
            previewImage: ImageResource(name: "\(Constants.previewImagePrefix)\(index)", bundle: .main),
            image: ImageResource(name: "\(Constants.imagePrefix)\(index)", bundle: .main),
            title: Constants.title,
            description: Constants.description
        )
    }
}
