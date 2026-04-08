//
//  FavoritesView.swift
//  BookSearchApp
//
//  Created by Boateng, Kwame on 4/7/26.
//

// Views/FavoritesView.swift
import SwiftUI

struct FavoritesView: View {
    @ObservedObject var favoritesVM: FavoritesViewModel

    var body: some View {
        NavigationView {
            Group {
                if favoritesVM.favorites.isEmpty {
                    VStack(spacing: 12) {
                        Image(systemName: "heart.slash")
                            .font(.system(size: 50))
                            .foregroundColor(.gray)
                        Text("No favorites yet.")
                            .foregroundColor(.secondary)
                    }
                } else {
                    List {
                        ForEach(favoritesVM.favorites) { book in
                            BookRowView(book: book, isFavorite: true) {
                                favoritesVM.toggleFavorite(book)
                            }
                        }
                        .onDelete(perform: favoritesVM.delete)
                    }
                    .listStyle(.plain)
                }
            }
            .navigationTitle("Favorites")
            .toolbar {
                EditButton()
            }
            .onAppear {
                favoritesVM.loadFavorites()
            }
        }
    }
}
