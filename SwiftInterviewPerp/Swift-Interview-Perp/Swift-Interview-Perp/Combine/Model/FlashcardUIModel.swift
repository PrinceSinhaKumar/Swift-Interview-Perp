import Foundation
import SwiftUI

// MARK: - Question UI Model

@MainActor
struct QuestionUIModel {
    let page: [FlashcardUIModel]
    var headerInfo: HeaderInfoUIModel
}

// MARK: - Header

struct HeaderInfoUIModel {
    let totalItems: Int
    let totalPages: Int
    let pageSize: Int
    let topic: String
    var categories: [CategoryChipModel]
    let difficulties: [String]

    init(headerInfo: Metadata) {
        totalItems = headerInfo.totalItems
        totalPages = headerInfo.totalPages
        pageSize = headerInfo.pageSize
        topic = headerInfo.topic
        categories = headerInfo.categories.map {
            CategoryChipModel(name: $0, isSelected: false)
        }
        difficulties = headerInfo.difficulties
    }
}

// MARK: - Flashcard

struct FlashcardUIModel: Identifiable, Equatable, Hashable {

    let id: Int
    let title: String
    let detail: String
    let category: CategoryUIModel
    let difficulty: DifficultyUIModel
    let tint: Color

    init(_ flashcard: Flashcard) {
        id = flashcard.id
        title = flashcard.question
        detail = flashcard.answer
        category = CategoryUIModel(flashcard.category)
        difficulty = DifficultyUIModel(flashcard.difficulty)
        tint = Color(hex: flashcard.color)
    }
}

// MARK: - Category

enum CategoryUIModel: String, CaseIterable, Identifiable, Codable, Equatable, Hashable {

    // Shared
    case fundamentals

    // Combine
    case publishers
    case operators
    case threading
    case memoryManagement
    case advanced

    // SwiftUI
    case stateManagement
    case navigation
    case animation
    case concurrency
    case uikitInterop
    case architecture
    case performance
    case accessibility
    
    // Concurrency
    case gcdFundamentals
    case gcdAdvanced
    case operationQueue
    case swiftConcurrency
    case actors
    case trickyQuestions

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .fundamentals:
            return "Fundamentals"

        case .publishers:
            return "Publishers"

        case .operators:
            return "Operators"

        case .threading:
            return "Threading"

        case .memoryManagement:
            return "Memory Management"

        case .advanced:
            return "Advanced"

        case .stateManagement:
            return "State Management"

        case .navigation:
            return "Navigation"

        case .animation:
            return "Animation"

        case .concurrency:
            return "Concurrency"

        case .uikitInterop:
            return "UIKit Interop"

        case .architecture:
            return "Architecture"

        case .performance:
            return "Performance"

        case .accessibility:
            return "Accessibility"

        case .gcdFundamentals:
            return "GCD Fundamentals"

        case .gcdAdvanced:
            return "GCD Advanced"

        case .operationQueue:
            return "Operation Queue"

        case .swiftConcurrency:
            return "Swift Concurrency"

        case .actors:
            return "Actors"

        case .trickyQuestions:
            return "Tricky Questions"
        }
    }

    /// SF Symbol for each category
    var systemImage: String {
        switch self {

        case .fundamentals:
            return "book.closed.fill"

        case .publishers:
            return "dot.radiowaves.left.and.right"

        case .operators:
            return "function"

        case .threading:
            return "cpu.fill"

        case .memoryManagement:
            return "memorychip.fill"

        case .advanced:
            return "brain.head.profile"

        case .stateManagement:
            return "square.stack.3d.up.fill"

        case .navigation:
            return "arrow.triangle.branch"

        case .animation:
            return "sparkles"

        case .concurrency:
            return "bolt.horizontal.circle.fill"

        case .uikitInterop:
            return "square.on.square.intersection.dashed"

        case .architecture:
            return "building.columns.fill"

        case .performance:
            return "speedometer"

        case .accessibility:
            return "accessibility"

        case .gcdFundamentals:
            return "arrow.triangle.2.circlepath"

        case .gcdAdvanced:
            return "arrow.triangle.2.circlepath.circle.fill"

        case .operationQueue:
            return "list.bullet.rectangle.portrait"

        case .swiftConcurrency:
            return "swift"

        case .actors:
            return "person.3.sequence"

        case .trickyQuestions:
            return "questionmark.folder.fill"
        }
    }
}

// MARK: - Category Mapping

extension CategoryUIModel {

    init(_ category: Flashcard.Category) {
        switch category {

        case .fundamentals:
            self = .fundamentals

        case .publishers:
            self = .publishers

        case .operators:
            self = .operators

        case .threading:
            self = .threading

        case .memoryManagement:
            self = .memoryManagement

        case .advanced:
            self = .advanced

        case .stateManagement:
            self = .stateManagement

        case .navigation:
            self = .navigation

        case .animation:
            self = .animation

        case .concurrency:
            self = .concurrency

        case .uikitInterop:
            self = .uikitInterop

        case .architecture:
            self = .architecture

        case .performance:
            self = .performance

        case .accessibility:
            self = .accessibility

        case .gcdFundamentals:
            self = .gcdFundamentals

        case .gcdAdvanced:
            self = .gcdAdvanced

        case .operationQueue:
            self = .operationQueue

        case .swiftConcurrency:
            self = .swiftConcurrency

        case .actors:
            self = .actors

        case .trickyQuestions:
            self = .trickyQuestions
        }
    }
}

// MARK: - Difficulty

enum DifficultyUIModel: String, CaseIterable, Identifiable, Codable, Equatable, Hashable {

    case beginner
    case intermediate
    case advanced

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .beginner:
            return "Beginner"

        case .intermediate:
            return "Intermediate"

        case .advanced:
            return "Advanced"
        }
    }

    var badgeColor: Color {
        switch self {
        case .beginner:
            return .green

        case .intermediate:
            return .orange

        case .advanced:
            return .red
        }
    }

    var systemImage: String {
        switch self {
        case .beginner:
            return "leaf.fill"

        case .intermediate:
            return "flame.fill"

        case .advanced:
            return "crown.fill"
        }
    }
}

// MARK: - Difficulty Mapping

extension DifficultyUIModel {

    init(_ difficulty: Flashcard.Difficulty) {
        switch difficulty {

        case .beginner:
            self = .beginner

        case .intermediate:
            self = .intermediate

        case .advanced:
            self = .advanced
        }
    }
}

