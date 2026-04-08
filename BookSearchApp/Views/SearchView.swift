//
//  SearchView.swift
//  BookSearchApp
//
//  Created by Boateng, Kwame on 4/7/26.
//

// Views/SearchView.swift
import SwiftUI

struct SearchView: View {
    @ObservedObject var searchVM: SearchViewModel
    @ObservedObject var favoritesVM: FavoritesViewModel

    var body: some View {
        NavigationView {
            VStack {
                // Manual search bar
                HStack {
                    TextField("Search books...", text: $searchVM.searchQuery)
                        .textFieldStyle(.roundedBorder)
                        .onSubmit {
                            searchVM.search()
                        }
                    Button {
                        searchVM.search()
                    } label: {
                        Image(systemName: "magnifyingglass")
                            .foregroundColor(.white)
                            .padding(8)
                            .background(Color.blue)
                            .cornerRadius(8)
                    }
                }
                .padding(.horizontal)
                .padding(.top)

                if searchVM.isLoading {
                    ProgressView("Searching...")
                        .padding()
                    Spacer()
                } else if let error = searchVM.errorMessage {
                    Text(error)
                        .foregroundColor(.red)
                        .padding()
                    Spacer()
                } else if searchVM.books.isEmpty && !searchVM.searchQuery.isEmpty {
                    Text("No results found.")
                        .foregroundColor(.secondary)
                        .padding()
                    Spacer()
                } else {
                    List(searchVM.books) { book in
                        BookRowView(book: book,
                                    isFavorite: favoritesVM.isFavorite(book)) {
                            favoritesVM.toggleFavorite(book)
                        }
                    }
                    .listStyle(.plain)
                }
            }
            .navigationTitle("Book Search")
        }
    }
}
