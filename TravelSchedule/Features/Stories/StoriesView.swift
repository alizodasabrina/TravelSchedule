//
//  StoriesView.swift
//  TravelSchedule
//

import Combine
import SwiftUI

struct StoriesView: View {
    private enum Constants {
        static let contentCornerRadius: CGFloat = 40
        static let contentTopPadding: CGFloat = 7
        static let contentBottomPadding: CGFloat = 17
        static let progressBarTopPadding: CGFloat = 35
        static let progressBarHorizontalPadding: CGFloat = 12
        static let closeButtonTopPadding: CGFloat = 57
        static let closeButtonTrailingPadding: CGFloat = 12
        static let swipeDownDistance: CGFloat = 100
    }

    // MARK: - Properties

    let stories: [Story]
    @Binding var viewedStoryIDs: Set<Int>

    @Environment(\.dismiss) private var dismiss
    @State private var currentStoryIndex: Int
    @State private var progress: CGFloat
    @State private var timer: Timer.TimerPublisher
    @State private var cancellable: Cancellable?
    private let configuration: TimerConfiguration

    // MARK: - Lifecycle

    init(
        stories: [Story],
        startIndex: Int,
        viewedStoryIDs: Binding<Set<Int>>
    ) {
        self.stories = stories
        _viewedStoryIDs = viewedStoryIDs
        let configuration = TimerConfiguration(storiesCount: stories.count)
        self.configuration = configuration
        _currentStoryIndex = State(initialValue: startIndex)
        _progress = State(initialValue: configuration.progress(for: startIndex))
        _timer = State(initialValue: Self.makeTimer(configuration: configuration))
    }

    // MARK: - Body

    var body: some View {
        ZStack(alignment: .topTrailing) {
            Color(.blackUniversal)
                .ignoresSafeArea()

            storiesTabView

            ProgressBar(numberOfSections: stories.count, progress: progress)
                .padding(.top, Constants.progressBarTopPadding)
                .padding(.horizontal, Constants.progressBarHorizontalPadding)

            CloseButton(action: didTapCloseButton)
                .padding(.top, Constants.closeButtonTopPadding)
                .padding(.trailing, Constants.closeButtonTrailingPadding)
        }
        .preferredColorScheme(.dark)
        .onAppear {
            markStoryAsViewed(at: currentStoryIndex)
            resetTimer()
        }
        .onDisappear {
            cancellable?.cancel()
        }
        .onReceive(timer) { _ in
            timerTick()
        }
        .onChange(of: currentStoryIndex) { _, newIndex in
            didChangeStory(to: newIndex)
        }
    }

    // MARK: - Private Views

    private var storiesTabView: some View {
        TabView(selection: $currentStoryIndex) {
            ForEach(stories.indices, id: \.self) { index in
                StoryView(story: stories[index])
                    .tag(index)
            }
        }
        .tabViewStyle(.page(indexDisplayMode: .never))
        .clipShape(RoundedRectangle(cornerRadius: Constants.contentCornerRadius))
        .padding(.top, Constants.contentTopPadding)
        .padding(.bottom, Constants.contentBottomPadding)
        .onTapGesture {
            didTapStory()
        }
        .simultaneousGesture(swipeDownGesture)
    }

    // MARK: - Private Gestures

    private var swipeDownGesture: some Gesture {
        DragGesture()
            .onEnded { value in
                if value.translation.height > Constants.swipeDownDistance {
                    dismiss()
                }
            }
    }

    // MARK: - Private Methods

    private func didTapCloseButton() {
        dismiss()
    }

    private func didTapStory() {
        showNextStory()
        resetTimer()
    }

    private func timerTick() {
        let nextProgress = progress + configuration.progressPerTick
        guard nextProgress < 1 else {
            dismiss()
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
            dismiss()
            return
        }
        withAnimation {
            currentStoryIndex = nextIndex
        }
    }

    private func didChangeStory(to index: Int) {
        markStoryAsViewed(at: index)
        guard configuration.storyIndex(for: progress) != index else { return }
        withAnimation {
            progress = configuration.progress(for: index)
        }
        resetTimer()
    }

    private func markStoryAsViewed(at index: Int) {
        guard stories.indices.contains(index) else { return }
        viewedStoryIDs.insert(stories[index].id)
    }

    private func resetTimer() {
        cancellable?.cancel()
        timer = Self.makeTimer(configuration: configuration)
        cancellable = timer.connect()
    }

    private static func makeTimer(configuration: TimerConfiguration) -> Timer.TimerPublisher {
        Timer.publish(
            every: configuration.timerTickInterval,
            on: .main,
            in: .common
        )
    }
}

#Preview {
    StoriesView(
        stories: Story.mocks,
        startIndex: 0,
        viewedStoryIDs: .constant([])
    )
}
