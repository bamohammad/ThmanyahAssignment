//
//  HomeView.swift
//  ThmanyahAssignment
//
//  Created by Ali Bamohammad on 14/08/2025.
//

import SwiftUI

// MARK: - HomeView
struct HomeView: View {
    @StateObject private var viewModel: HomeViewModel
    @Environment(\.theme) private var theme
    @State private var selectedTab: String = "لك"
    @State private var isSearchPresented = false

    init(viewModel: HomeViewModel) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                TopNavigationTabs(selectedTab: $selectedTab)

                LoadableView(
                    state: viewModel.state,
                    isLoadingMore: viewModel.isLoadingMore,
                    retryAction: viewModel.loadData
                ) { sections in
                    HomeContent(sections: sections, viewModel: viewModel)
                }
            }
            .background(theme.colors.background)
        }
        .preferredColorScheme(theme.colorScheme)
        .task {
            viewModel.loadData()
        }
    }
}

// MARK: - TopNavigationTabs
private struct TopNavigationTabs: View {
    @Binding var selectedTab: String
    @Environment(\.theme) private var theme

    private let tabs = ["لك", "البودكاست", "المقالات الصوتية", "الكتب"]

    var body: some View {
        VStack(spacing: 0) {
            // Top Header Section
            TopHeaderSection()
            
            // Navigation Tabs
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: UIConstants.Spacing.medium) {
                    ForEach(tabs, id: \.self) { tab in
                        TabButton(
                            title: tab,
                            isSelected: selectedTab == tab
                        ) {
                            selectedTab = tab
                        }
                    }
                }
                .padding(.horizontal, UIConstants.Spacing.large)
            }
            .padding(.vertical, UIConstants.Spacing.medium)
            .accessibilityIdentifier("main_content_scrollView")
        }
    }
}

// MARK: - TopHeaderSection
private struct TopHeaderSection: View {
    @Environment(\.theme) private var theme
    
    var body: some View {
        HStack {
            // Profile/Avatar placeholder
            Circle()
                .fill(theme.colors.cardBackground)
                .frame(width: 40, height: 40)
                .overlay(
                    Image(systemName: "person.fill")
                        .font(.system(size: 20))
                        .foregroundColor(theme.colors.secondaryText)
                )
                .accessibilityIdentifier("profile_avatar")
            
            Spacer()
            
            // App title or logo
            Text("ثمانية")
                .font(theme.typography.title.swiftUI)
                .foregroundColor(theme.colors.text)
                .accessibilityIdentifier("app_title")
            
            Spacer()
            
            // Search navigation
            NavigationLink(destination: SearchScreenView(
                viewModel: SearchViewModel(
                    useCase: DIContainer.shared.resolve(SearchUseCase.self)
                )
            )) {
                Image(systemName: "magnifyingglass")
                    .font(.system(size: 20, weight: .medium))
                    .foregroundColor(theme.colors.text)
                    .frame(width: 40, height: 40)
                    .background(theme.colors.cardBackground)
                    .clipShape(Circle())
            }
            .accessibilityIdentifier("search_button")
            .accessibilityLabel("Search")
        }
        .padding(.horizontal, UIConstants.Spacing.large)
        .padding(.vertical, UIConstants.Spacing.medium)
        .background(theme.colors.background)
    }
}

// MARK: - TabButton
private struct TabButton: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void
    @Environment(\.theme) private var theme

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(theme.typography.subheadline.swiftUI)
                .foregroundColor(theme.colors.text)
                .padding(.horizontal, UIConstants.Spacing.large)
                .padding(.vertical, UIConstants.Spacing.small)
                .background(backgroundColor)
                .clipShape(RoundedRectangle(cornerRadius: UIConstants.CornerRadius.extraLarge, style: .continuous))
        }
        .buttonStyle(PlainButtonStyle())
        .animation(UIConstants.Animations.quick, value: isSelected)
        .accessibilityIdentifier("tab_\(title)")
        .accessibilityLabel(title)
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
    
    
    private var backgroundColor: Color {
        isSelected ? theme.colors.redAccent : theme.colors.cardBackground
    }
}

// MARK: - HomeContent
private struct HomeContent: View {
    let sections: [HomeSection]
    let viewModel: HomeViewModel
    @Environment(\.theme) private var theme

    var body: some View {
        ScrollView(.vertical, showsIndicators: false) {
            LazyVStack(spacing: UIConstants.Spacing.huge) {
                ForEach(sections) { section in
                    HomeSectionView(section: section)
                        .onAppear {
                            viewModel.loadNextPageIfNeeded(currentItem: section)
                        }
                }
            }
            .padding(.vertical, UIConstants.Spacing.large)
        }
        .background(theme.colors.background)
        .refreshable {
            await viewModel.refresh()
        }
    }
}

// MARK: - HomeSectionView
private struct HomeSectionView: View {
    let section: HomeSection
    @Environment(\.theme) private var theme

    var body: some View {
        VStack(alignment: .leading, spacing: UIConstants.Spacing.large) {
            SectionHeader(section: section)
                .accessibilityIdentifier("section_header_\(section.id)")
            SectionContent(section: section)
        }
    }
}

// MARK: - SectionHeader
private struct SectionHeader: View {
    let section: HomeSection
    @Environment(\.theme) private var theme

    var body: some View {
        HStack {
            HStack(spacing: UIConstants.Spacing.extraSmall) {
                Text(section.name)
                    .font(theme.typography.title.swiftUI)
                    .foregroundColor(section.isFeatured ? theme.colors.warmOrange : theme.colors.text)
                    .accessibilityIdentifier("header_title_\(section.id)")
                
                if section.isFeatured {
                    
                    Image(systemName: "staroflife.circle.fill")
                        .font(theme.typography.title.swiftUI)
                        .foregroundColor(theme.colors.warmOrange)
                }
            }

            Spacer()

            Button(action: {
                // Navigate to see all
            }) {
                Image(systemName: "chevron.right")
                    .font(theme.typography.caption.swiftUI)
                    .foregroundColor(theme.colors.secondaryText)
                    .accessibilityIdentifier("header_more_\(section.id)")
            }
            .accessibilityIdentifier("header_see_all_\(section.id)")
        }
        .padding(.horizontal, UIConstants.Spacing.large)
    }
}

// MARK: - SectionContent
private struct SectionContent: View {
    let section: HomeSection

    var body: some View {
        switch section.type {
        case .queue:
            QueueSectionView(content: section.content)
        case .square:
            SquareSectionView(content: section.content)
        case .twoLinesGrid:
            TwoLinesGridSectionView(content: section.content)
        case .bigSquare:
            BigSquareSectionView(content: section.content)
        }
    }
}


