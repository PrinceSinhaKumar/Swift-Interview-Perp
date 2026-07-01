//
//  HomeListRepository.swift
//  Swift-Interview-Perp
//
//  Created by  Prince Shrivastav on 22/06/26.
//

import Foundation

class HomeListRepositoryImp: QuestionRepo{
    
    let decoder: JSONDecoding
    init(decoder: JSONDecoding = DefaultJSONDecoder()) {
        self.decoder = decoder
    }
    
    func fetchResultFromLoaclJSON() async throws -> FlashcardResponse {
        guard let jsonString = Bundle.main.url(forResource: "swiftui_questions", withExtension: "json") else {
            throw RepositoryError.fileNotFound(fileName: "swiftui_questions")
        }
        
        let jsonData = try Data(contentsOf: jsonString)
        let decodedResponse = try decoder.decode(
            FlashcardResponse.self,
            from: jsonData
        )
        return decodedResponse
    }
}
