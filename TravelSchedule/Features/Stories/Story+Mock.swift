//
//  Story+Mock.swift
//  TravelSchedule
//

import SwiftUI

extension Story {
    private enum Constants {
        static let previewImages: [ImageResource] = [
            .storyPreview1, .storyPreview2, .storyPreview3,
            .storyPreview4, .storyPreview5, .storyPreview6,
            .storyPreview7, .storyPreview8, .storyPreview9
        ]
        static let images: [ImageResource] = [
            .story1, .story2, .story3,
            .story4, .story5, .story6,
            .story7, .story8, .story9
        ]
        static let title = Array(repeating: "Text", count: 10).joined(separator: " ")
        static let description = Array(repeating: "Text", count: 30).joined(separator: " ")
    }

    static let mocks: [Story] = zip(Constants.previewImages, Constants.images)
        .enumerated()
        .map { index, images in
            let (previewImage, image) = images
            return Story(
                id: index,
                previewImage: previewImage,
                image: image,
                title: Constants.title,
                description: Constants.description
            )
        }
}
