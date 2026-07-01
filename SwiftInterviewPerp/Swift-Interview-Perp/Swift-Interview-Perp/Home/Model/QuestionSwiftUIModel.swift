//
//  QuestionSwiftUIModel.swift
//  Swift-Interview-Perp
//
//  Created by  Prince Shrivastav on 22/06/26.
//

import Foundation

struct QuestionSwiftUIModel: Decodable {
    let id: Int
    let category: String
    let difficulty: String
    let question: String
    let answer: String
}
