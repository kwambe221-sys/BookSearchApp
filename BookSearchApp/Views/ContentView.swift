//
//  ContentView.swift
//  BookSearchApp
//
//  Created by Boateng, Kwame on 4/7/26.
//


// Views/ContentView.swift
import SwiftUI

struct ContentView: View {
    @StateObject private var searchVM = SearchViewModel()
    @StateObject private var favoritesVM = FavoritesViewModel()

    var body: some View {
        TabView {
            SearchView(searchVM: searchVM, favoritesVM: favoritesVM)
                .tabItem {
                    Label("Search", systemImage: "magnifyingglass")
                }

            FavoritesView(favoritesVM: favoritesVM)
                .tabItem {
                    Label("Favorites", systemImage: "heart.fill")
                }
                .onAppear {
                    favoritesVM.addTestBooks()
                }
        }
    }
}
