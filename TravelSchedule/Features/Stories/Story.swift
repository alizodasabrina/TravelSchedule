//
//  Story.swift
//  TravelSchedule
//

import SwiftUI

struct Story: Identifiable, Sendable {
    let id: Int
    let previewImage: ImageResource
    let image: ImageResource
    let title: String
    let description: String
}
