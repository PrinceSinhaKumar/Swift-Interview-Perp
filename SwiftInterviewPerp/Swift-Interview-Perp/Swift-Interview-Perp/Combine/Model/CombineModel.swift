//
//  CombineModel.swift
//  Swift-Interview-Prep
//
//  Created by  Prince Shrivastav on 26/06/26.
//

import Foundation

// MARK: - Root

struct FlashcardResponse: Decodable {
    let metadata: Metadata
    let pages: [String: Page]
}

// MARK: - Metadata

struct Metadata: Decodable {
    let totalItems: Int
    let totalPages: Int
    let pageSize: Int
    let topic: String
    let categories: [String]
    let difficulties: [String]

    enum CodingKeys: String, CodingKey {
        case totalItems = "total_items"
        case totalPages = "total_pages"
        case pageSize = "page_size"
        case topic
        case categories
        case difficulties
    }
}

// MARK: - Page

struct Page: Decodable {
    let page: Int
    let pageSize: Int
    let data: [Flashcard]

    enum CodingKeys: String, CodingKey {
        case page
        case pageSize = "page_size"
        case data
    }
}

// MARK: - Flashcard

struct Flashcard: Decodable, Identifiable {

    let id: Int
    let category: Category
    let difficulty: Difficulty
    let question: String
    let answer: String
    let color: String

    // MARK: Category

    enum Category: String, Decodable, CaseIterable {
        // Shared
        case fundamentals

        // Combine
        case publishers
        case operators
        case threading
        case memoryManagement = "memory_management"
        case advanced

        // SwiftUI
        case stateManagement = "stateManagement"
        case navigation
        case animation
        case concurrency
        case uikitInterop = "uikitInterop"
        case architecture
        case performance
        case accessibility
        
        //Concurrency
        case gcdFundamentals = "gcd_fundamentals"
        case gcdAdvanced = "gcd_advanced"
        case operationQueue = "operation_queue"
        case swiftConcurrency = "swift_concurrency"
        case actors
        case trickyQuestions = "tricky_questions"
    }

    // MARK: Difficulty

    enum Difficulty: String, Decodable, CaseIterable {
        case beginner
        case intermediate
        case advanced
    }
}

// MARK: - Convenience

extension FlashcardResponse {

    /// Returns all flashcards across every page, sorted by id.
    var allCards: [Flashcard] {
        pages.values
            .flatMap(\.data)
            .sorted { $0.id < $1.id }
    }

    /// Returns all flashcards for a given category.
    func cards(for category: Flashcard.Category) -> [Flashcard] {
        allCards.filter { $0.category == category }
    }

    /// Returns all flashcards for a given difficulty.
    func cards(for difficulty: Flashcard.Difficulty) -> [Flashcard] {
        allCards.filter { $0.difficulty == difficulty }
    }

    /// Returns all flashcards for a given page.
    func cards(on page: Int) -> [Flashcard] {
        pages["page_\(page)"]?.data ?? []
    }
}
