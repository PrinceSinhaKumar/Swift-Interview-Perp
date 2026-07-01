//
//  UIQuestionSwiftUIModel.swift
//  Swift-Interview-Perp
//
//  Created by  Prince Shrivastav on 22/06/26.
//

import SwiftUI

struct UIQuestionSwiftUIModel: Identifiable {
    let id: Int
    let category: String
    let difficulty: QuestionDifficulty?
    let question: String
    let answer: String
    var isViewed: Bool = false
    
    init(from model: QuestionSwiftUIModel) {
        self.id = model.id
        self.category = model.category
        self.difficulty = QuestionDifficulty(rawValue: model.difficulty)
        self.question = model.question
        self.answer = model.answer
    }
}

enum QuestionDifficulty: String {
    case beginner = "Beginner"
    case intermediate = "Intermediate"
    case advanced = "Advanced"
    
    init?(rawValue: String) {
        switch rawValue.lowercased() {
        case "beginner": self = .beginner
        case "intermediate": self = .intermediate
        case "advanced": self = .advanced
        default:
            return nil
        }
    }
    
    var color: Color {
        switch self {
        case .beginner:
                .green
        case .intermediate:
                .orange
        case .advanced:
                .red
        }
    }
}

// ✅ class + @Observable = reference type, no copying issue
@Observable
class CategoryChipModel: Identifiable, Equatable {
    static func == (lhs: CategoryChipModel, rhs: CategoryChipModel) -> Bool {
        return lhs.name == rhs.name
    }
    var id: String { name }
    let name: String
    var isSelected: Bool
    
    init(name: String, isSelected: Bool) {
        self.name = name
        self.isSelected = isSelected
    }
}
