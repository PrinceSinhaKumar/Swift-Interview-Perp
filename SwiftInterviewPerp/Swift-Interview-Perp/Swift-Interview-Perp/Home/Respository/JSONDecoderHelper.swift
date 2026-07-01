//
//  JSONDecoderHelper.swift
//  Swift-Interview-Perp
//
//  Created by Code Assistant on 22/06/26.
//

import Foundation

protocol JSONDecoding {
    func decode<T: Decodable>(_ type: T.Type, from data: Data) throws -> T
}

class DefaultJSONDecoder: JSONDecoding {
    private let decoder: JSONDecoder
    
    init(decoder: JSONDecoder = JSONDecoder()) {
        self.decoder = decoder
    }
    
    func decode<T: Decodable>(_ type: T.Type, from data: Data) throws -> T {
        return try decoder.decode(T.self, from: data)
    }
}

