//
//  HomeListViewModel.swift
//  Swift-Interview-Perp
//
//  Created by  Prince Shrivastav on 22/06/26.
//

import Foundation
import Combine

@Observable
class HomeListViewModel {
    
    private let useCase: QuestionUseCase
    init(useCase: QuestionUseCase = HomeListUseCaseImp()) {
        self.useCase = useCase
    }
    
    var requestState: ViewState<[FlashcardUIModel]> = .idle
    private var currentTask: Task<Void, Never>? = nil
    private var pageNumber: Int = 0
    private var requestToken: Int = 0
    var questions: [FlashcardUIModel] = []
    var headerInfo: HeaderInfoUIModel?
    
    
    func fetchCombineRequest() async {
        // Prevent duplicate loads or further requests when no more pages
        if case .loading = requestState { return }
        requestState = .loading

        // Bump and capture request token for stale-response checking
        requestToken &+= 1
        let token = requestToken

        // Capture next page to request
        let nextPage = pageNumber + 1

        do {
            // Assuming the use case supports async fetching by page.
            // Adjust the signature if your UseCase differs.
            let response = try await useCase.fetchQuestion(for: nextPage)
            try Task.checkCancellation()
            // Update only if this response is still the latest
            guard token == requestToken else { return }
            // Update pagination state
            pageNumber = nextPage
            if headerInfo == nil {
                headerInfo = response.headerInfo
                headerInfo?.categories.insert(.init(name: "All", isSelected: true), at: 0)
            }
            questions.append(contentsOf: response.page)
            requestState = .success(response.page)
        } catch is CancellationError {
            
        }
        catch let error as RepositoryError {
            if token == requestToken {
                requestState = .failure(error)
            }
        } catch {
            // Map unknown errors to a generic repository error if needed
            if token == requestToken {
                requestState = .failure(.unknown(error))
            }
        }
    }
    
    func reset() {
        currentTask?.cancel()
        currentTask = nil
        pageNumber = 0
        requestState = .idle
    }
    
    func fetchNextPage(_ id: Int) async {
        guard id == questions.last?.id, !(pageNumber == headerInfo?.pageSize) else { return }
        await fetchCombineRequest()
    }
    
    func updateHeader(_ item: CategoryChipModel) {
        let categories: [CategoryChipModel] = headerInfo?.categories.map({ chip in
            let updated = chip
            updated.isSelected = (chip.name == item.name)
            return updated
        }) ?? []
        headerInfo?.categories = categories
    }
}

extension Array where Element: Equatable {
    
    func removeDuplicate() -> [Element] {
        var items: [Element] = []
        self.forEach { item in
            if !items.contains(item) {
                items.append(item)
            }
        }
        return items
    }
}
