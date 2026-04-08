//
//  FavoritesViewModel.swift
//  BookSearchApp
//
//  Created by Boateng, Kwame on 4/7/26.
//

// ViewModels/FavoritesViewModel.swift
import Foundation
internal import Combine

class FavoritesViewModel: ObservableObject {
    @Published var favorites: [Book] = []
    private let store: CoreDataService

    init() {
        self.store = CoreDataService.shared
        self.favorites = []
        self.favorites = store.fetchFavorites()
    }

    func loadFavorites() {
        favorites = store.fetchFavorites()
    }

    func isFavorite(_ book: Book) -> Bool {
        store.isFavorite(id: book.id)
    }

    func toggleFavorite(_ book: Book) {
        if isFavorite(book) {
            store.deleteFavorite(id: book.id)
        } else {
            store.saveFavorite(book)
        }
        loadFavorites()
    }

    func delete(at offsets: IndexSet) {
        offsets.forEach { index in
            store.deleteFavorite(id: favorites[index].id)
        }
        loadFavorites()
    }
    func addTestBooks() {
        let testBook = Book(
            id: "test_001",
            title: "The Great Gatsby",
            authors: ["F. Scott Fitzgerald"],
            publisher: "Scribner",
            coverURL: nil,
            description: "A story of the fabulously wealthy Jay Gatsby."
        )
        store.saveFavorite(testBook)
        loadFavorites()
    }}
