//
//  TimerConfiguration.swift
//  TravelSchedule
//

import Foundation

struct TimerConfiguration: Sendable {
    let timerTickInterval: TimeInterval
    let progressPerTick: CGFloat
    private let storiesCount: Int

    init(
        storiesCount: Int,
        secondsPerStory: TimeInterval = 5,
        timerTickInterval: TimeInterval = 0.05
    ) {
        self.storiesCount = storiesCount
        self.timerTickInterval = timerTickInterval
        progressPerTick = 1.0 / CGFloat(storiesCount) / secondsPerStory * timerTickInterval
    }

    func progress(for storyIndex: Int) -> CGFloat {
        CGFloat(storyIndex) / CGFloat(storiesCount)
    }

    func storyIndex(for progress: CGFloat) -> Int {
        min(Int(progress * CGFloat(storiesCount)), storiesCount - 1)
    }
}
