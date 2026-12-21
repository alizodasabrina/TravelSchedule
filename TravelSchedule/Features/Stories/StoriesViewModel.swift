//
//  StoriesViewModel.swift
//  TravelSchedule
//

import SwiftUI

@MainActor
@Observable
final class StoriesViewModel {
    // MARK: - Properties

    let stories: [Story]
    var currentStoryIndex: Int
    private(set) var progress: CGFloat
    private(set) var timerID = UUID()
    private(set) var shouldDismiss = false

    @ObservationIgnored private let configuration: TimerConfiguration
    @ObservationIgnored private let onStoryViewed: (Int) -> Void

    // MARK: - Init

    init(stories: [Story], startIndex: Int, onStoryViewed: @escaping (Int) -> Void) {
        let configuration = TimerConfiguration(storiesCount: stories.count)
        self.stories = stories
        self.configuration = configuration
        self.onStoryViewed = onStoryViewed
        currentStoryIndex = startIndex
        progress = configuration.progress(for: startIndex)
    }

    // MARK: - Public Methods

    func didAppear() {
        markStoryAsViewed(at: currentStoryIndex)
    }

    func runTimer() async {
        while !Task.isCancelled {
            do {
                try await Task.sleep(for: .seconds(configuration.timerTickInterval))
            } catch {
                return
            }
            timerTick()
        }
    }

    func didTapStory() {
        showNextStory()
        resetTimer()
    }

    func didChangeStory(to index: Int) {
        markStoryAsViewed(at: index)
        guard configuration.storyIndex(for: progress) != index else { return }
        withAnimation {
            progress = configuration.progress(for: index)
        }
        resetTimer()
    }

    // MARK: - Private Methods

    private func timerTick() {
        let nextProgress = progress + configuration.progressPerTick
        guard nextProgress < 1 else {
            shouldDismiss = true
            return
        }
        withAnimation {
            progress = nextProgress
        }
        let index = configuration.storyIndex(for: nextProgress)
        if index != currentStoryIndex {
            withAnimation {
                currentStoryIndex = index
            }
        }
    }

    private func showNextStory() {
        let nextIndex = currentStoryIndex + 1
        guard nextIndex < stories.count else {
            shouldDismiss = true
            return
        }
        withAnimation {
            currentStoryIndex = nextIndex
        }
    }

    private func markStoryAsViewed(at index: Int) {
        guard stories.indices.contains(index) else { return }
        onStoryViewed(stories[index].id)
    }

    private func resetTimer() {
        timerID = UUID()
    }
}
