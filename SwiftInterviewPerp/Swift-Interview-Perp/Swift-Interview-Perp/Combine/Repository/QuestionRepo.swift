//
//  CombineQuestionRepo.swift
//  Swift-Interview-Perp
//
//  Created by  Prince Shrivastav on 26/06/26.
//

import Foundation

protocol QuestionRepo {
    func fetchResultFromLoaclJSON() async throws -> FlashcardResponse
}

final class CombineQuestionRepoImp: QuestionRepo {
    
    private let decoder: JSONDecoding
    init(decoder: JSONDecoding = DefaultJSONDecoder()) {
        self.decoder = decoder
    }
    
    func fetchResultFromLoaclJSON() async throws -> FlashcardResponse {
        guard let jsonString = Bundle.main.url(forResource: "combine_interview", withExtension: "json") else {
            throw RepositoryError.fileNotFound(fileName: "combine_interview")
        }
        
        let jsonData = try Data(contentsOf: jsonString)
        let decodedResponse = try decoder.decode(
            FlashcardResponse.self,
            from: jsonData
        )
        return decodedResponse
    }
}
