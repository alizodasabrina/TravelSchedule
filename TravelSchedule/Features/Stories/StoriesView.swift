//
//  StoriesView.swift
//  TravelSchedule
//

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

    @Environment(\.dismiss) private var dismiss
    @State private var viewModel: StoriesViewModel

    // MARK: - Lifecycle

    init(
        stories: [Story],
        startIndex: Int,
        viewedStoryIDs: Binding<Set<Int>>
    ) {
        _viewModel = State(initialValue: StoriesViewModel(
            stories: stories,
            startIndex: startIndex,
            onStoryViewed: { viewedStoryIDs.wrappedValue.insert($0) }
        ))
    }

    // MARK: - Body

    var body: some View {
        ZStack(alignment: .topTrailing) {
            Color(.blackUniversal)
                .ignoresSafeArea()

            storiesTabView

            ProgressBar(numberOfSections: viewModel.stories.count, progress: viewModel.progress)
                .padding(.top, Constants.progressBarTopPadding)
                .padding(.horizontal, Constants.progressBarHorizontalPadding)

            CloseButton(action: didTapCloseButton)
                .padding(.top, Constants.closeButtonTopPadding)
                .padding(.trailing, Constants.closeButtonTrailingPadding)
        }
        .preferredColorScheme(.dark)
        .onAppear {
            viewModel.didAppear()
        }
        .task(id: viewModel.timerID) {
            await viewModel.runTimer()
        }
        .onChange(of: viewModel.currentStoryIndex) { _, newIndex in
            viewModel.didChangeStory(to: newIndex)
        }
        .onChange(of: viewModel.shouldDismiss) { _, shouldDismiss in
            if shouldDismiss {
                dismiss()
            }
        }
    }

    // MARK: - Private Views

    private var storiesTabView: some View {
        TabView(selection: $viewModel.currentStoryIndex) {
            ForEach(viewModel.stories.indices, id: \.self) { index in
                StoryView(story: viewModel.stories[index])
                    .tag(index)
            }
        }
        .tabViewStyle(.page(indexDisplayMode: .never))
        .clipShape(RoundedRectangle(cornerRadius: Constants.contentCornerRadius))
        .padding(.top, Constants.contentTopPadding)
        .padding(.bottom, Constants.contentBottomPadding)
        .onTapGesture {
            viewModel.didTapStory()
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
}

#Preview {
    StoriesView(
        stories: Story.mocks,
        startIndex: 0,
        viewedStoryIDs: .constant([])
    )
}
