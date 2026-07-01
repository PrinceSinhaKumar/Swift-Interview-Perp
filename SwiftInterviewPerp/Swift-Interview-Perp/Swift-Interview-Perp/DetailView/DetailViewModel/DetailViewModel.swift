//
//  DetailViewModel.swift
//  Swift-Interview-Perp
//
//  Created by  Prince Shrivastav on 27/06/26.
//

import Foundation
import Combine

@Observable
final class CombineDetailViewModel {
    private(set) var question: CombineDetailItem?
    private(set) var isLoading: Bool = false
    private(set) var errorMessage: String?

    private let useCase: CombineDetailUseCaseProtocol
    

    init(useCase: CombineDetailUseCaseProtocol = CombineDetailUseCase(),
         route: AppRoutes) {
        self.useCase = CombineDetailUseCase(repository: CombineDetailRepository(fileName: route.fileName))
    }

    func fetchDetail(for id: Int) async {
        await loadNext(id)
    }

    @MainActor
    private func loadNext(_ id: Int) async {
        guard !isLoading else { return }
        isLoading = true
        defer { isLoading = false }
        do {
            let result = try await useCase.item(id: id)
            question = result
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
