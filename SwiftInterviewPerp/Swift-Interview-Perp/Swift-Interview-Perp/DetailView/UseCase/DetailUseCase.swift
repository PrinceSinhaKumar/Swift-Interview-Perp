//
//  DetailUseCase.swift
//  Swift-Interview-Perp
//
//  Created by  Prince Shrivastav on 27/06/26.
//

import Foundation

protocol CombineDetailUseCaseProtocol {
    func loadInitial(pageSize: Int) async throws -> [CombineDetailItem]
    func loadNext(currentCount: Int, pageSize: Int) async throws -> [CombineDetailItem]
    func item(id: Int) async throws -> CombineDetailItem?
}

final class CombineDetailUseCase: CombineDetailUseCaseProtocol {
    private let repository: CombineDetailRepositoryProtocol

    init(repository: CombineDetailRepositoryProtocol = CombineDetailRepository()) {
        self.repository = repository
    }

    func loadInitial(pageSize: Int) async throws -> [CombineDetailItem] {
        try await repository.fetchPage(offset: 0, limit: pageSize)
    }

    func loadNext(currentCount: Int, pageSize: Int) async throws -> [CombineDetailItem] {
        try await repository.fetchPage(offset: currentCount, limit: pageSize)
    }

    func item(id: Int) async throws -> CombineDetailItem? {
        try await repository.fetchItem(id: id)
    }
}
