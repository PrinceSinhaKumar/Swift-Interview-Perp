//
//  DetailRepositoryProtocol.swift
//  Swift-Interview-Perp
//
//  Created by  Prince Shrivastav on 27/06/26.
//

import Foundation

protocol CombineDetailRepositoryProtocol {
    func fetchAll() async throws -> CombineDetailsResponse
    func fetchPage(offset: Int, limit: Int) async throws -> [CombineDetailItem]
    func fetchItem(id: Int) async throws -> CombineDetailItem?
}

final class CombineDetailRepository: CombineDetailRepositoryProtocol {
    private let fileName: String
    private let fileExtension: String
    private let decoder: JSONDecoder

    init(fileName: String = "combineDetails", fileExtension: String = "json", decoder: JSONDecoder = JSONDecoder()) {
        self.fileName = fileName
        self.fileExtension = fileExtension
        self.decoder = decoder
    }

    func fetchAll() async throws -> CombineDetailsResponse {
        let data = try await loadFileData()
        
        return try decoder.decode(CombineDetailsResponse.self, from: data)
    }

    func fetchPage(offset: Int, limit: Int) async throws -> [CombineDetailItem] {
        let all = try await fetchAll().sortedItems
        guard offset < all.count else { return [] }
        let end = min(offset + limit, all.count)
        return Array(all[offset..<end])
    }

    func fetchItem(id: Int) async throws -> CombineDetailItem? {
        let response = try await fetchAll()
        return response.items.values.first(where: { $0.id == id })
    }

    private func loadFileData() async throws -> Data {
        return try await withCheckedThrowingContinuation { continuation in
            DispatchQueue.global(qos: .userInitiated).async {
                do {
                    guard let url = Bundle.main.url(forResource: self.fileName, withExtension: self.fileExtension) else {
                        throw NSError(domain: "CombineDetailRepository", code: 1, userInfo: [NSLocalizedDescriptionKey: "File not found: \(self.fileName).\(self.fileExtension)"])
                    }
                    let data = try Data(contentsOf: url)
                    continuation.resume(returning: data)
                } catch {
                    continuation.resume(throwing: error)
                }
            }
        }
    }
}
