//
//  SearchViewModel.swift
//  BookSearchApp
//
//  Created by Boateng, Kwame on 4/7/26.
//

// ViewModels/SearchViewModel.swift
import Foundation
internal import Combine

@MainActor
class SearchViewModel: ObservableObject {
    @Published var searchQuery = ""
    @Published var books: [Book] = []
    @Published var isLoading = false
    @Published var errorMessage: String?

    private var searchTask: Task<Void, Never>?

    func search() {
        guard !searchQuery.trimmingCharacters(in: .whitespaces).isEmpty else {
            books = []
            return
        }
        searchTask?.cancel()
        searchTask = Task {
            isLoading = true
            errorMessage = nil
            do {
                let results = try await BookAPIService.shared.searchBooks(query: searchQuery)
                if !Task.isCancelled {
                    books = results
                }
            } catch {
                if !Task.isCancelled {
                    errorMessage = "Search failed: \(error.localizedDescription)"
                }
            }
            isLoading = false
        }
    }
}
