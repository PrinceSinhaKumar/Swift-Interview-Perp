//
//  CombineDetailsResponse.swift
//  Swift-Interview-Perp
//
//  Created by  Prince Shrivastav on 27/06/26.
//

import Foundation
import SwiftUI

struct CombineDetailsResponse: Codable {
    let schemaVersion: String
    let description: String
    let totalItems: Int
    let items: [String: CombineDetailItem]

    enum CodingKeys: String, CodingKey {
        case schemaVersion = "schema_version"
        case description
        case totalItems = "total_items"
        case items
    }

    var sortedItems: [CombineDetailItem] {
        items.values.sorted { $0.id < $1.id }
    }
}

struct CombineDetailItem: Codable, Identifiable {
    let id: Int
    let question: String
    let category: String
    let categoryIcon: String
    let difficulty: String
    let difficultyLevel: Int
    let color: String
    let readTime: String
    let navigation: Navigation
    let content: Content

    enum CodingKeys: String, CodingKey {
        case id, question, category, color, navigation, content
        case categoryIcon = "category_icon"
        case difficulty
        case difficultyLevel = "difficulty_level"
        case readTime = "read_time"
    }

    var title: String { question }
    var tint: Color { Color(hex: color) }
}

struct Navigation: Codable {
    let previousID: Int?
    let nextID: Int?

    enum CodingKeys: String, CodingKey {
        case previousID = "previous_id"
        case nextID = "next_id"
    }
}

struct Content: Codable {
    let answer: String
    let keyPoints: [String]
    let realWorldExample: String?
    let interviewTip: String
    let hasCodeSnippet: Bool?

    enum CodingKeys: String, CodingKey {
        case answer
        case keyPoints = "key_points"
        case realWorldExample = "real_world_example"
        case interviewTip = "interview_tip"
        case hasCodeSnippet = "has_code_snippet"
    }
}
