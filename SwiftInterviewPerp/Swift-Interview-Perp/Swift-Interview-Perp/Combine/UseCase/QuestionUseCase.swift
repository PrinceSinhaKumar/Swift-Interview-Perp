//
//  CombineQuestionUseCase.swift
//  Swift-Interview-Perp
//
//  Created by  Prince Shrivastav on 26/06/26.
//

import Foundation
protocol QuestionUseCase {
    func fetchQuestion(for pageNumber: Int) async throws -> QuestionUIModel
}

final class CombineQuestionUseCaseImp: QuestionUseCase {
    private var response: FlashcardResponse?
    private let repo: QuestionRepo
    init(repo: QuestionRepo = CombineQuestionRepoImp()) {
        self.repo = repo
    }
    
    func fetchQuestion(for pageNumber: Int) async throws -> QuestionUIModel {
        let pageValue = "page_\(pageNumber)"
        if let response {
            let flashCard = response.pages[pageValue]?.data ?? []
            let uiFlashCardModel: [FlashcardUIModel] = flashCard.map({.init($0)})
            return .init(page: uiFlashCardModel,
                         headerInfo: .init(headerInfo: response.metadata))
        } else {
            let response = try await repo.fetchResultFromLoaclJSON()
            let flashCard = response.pages[pageValue]?.data ?? []
            let uiFlashCardModel: [FlashcardUIModel] = flashCard.map({.init($0)})
            return .init(page: uiFlashCardModel,
                         headerInfo: .init(headerInfo: response.metadata))
        }
    }
}
