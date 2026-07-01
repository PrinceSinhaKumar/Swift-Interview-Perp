//
//  ConcurrencyListRespository.swift
//  Swift-Interview-Perp
//
//  Created by  Prince Shrivastav on 30/06/26.
//

import Foundation

class ConcurrencyListRepositoryImp: QuestionRepo{
    
    let decoder: JSONDecoding
    init(decoder: JSONDecoding = DefaultJSONDecoder()) {
        self.decoder = decoder
    }
    
    func fetchResultFromLoaclJSON() async throws -> FlashcardResponse {
        guard let jsonString = Bundle.main.url(forResource: "concurrency_list", withExtension: "json") else {
            throw RepositoryError.fileNotFound(fileName: "concurrency_list")
        }
        
        let jsonData = try Data(contentsOf: jsonString)
        let decodedResponse = try decoder.decode(
            FlashcardResponse.self,
            from: jsonData
        )
        return decodedResponse
    }
}
