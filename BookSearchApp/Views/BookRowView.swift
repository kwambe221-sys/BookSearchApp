//
//  BookRowView.swift
//  BookSearchApp
//
//  Created by Boateng, Kwame on 4/7/26.
//

// Views/BookRowView.swift
import SwiftUI

struct BookRowView: View {
    let book: Book
    let isFavorite: Bool
    let onToggleFavorite: () -> Void

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            // Cover Image
            AsyncImage(url: URL(string: book.coverURL ?? "")) { image in
                image.resizable().scaledToFill()
            } placeholder: {
                Rectangle()
                    .fill(Color.gray.opacity(0.3))
                    .overlay(Image(systemName: "book.closed")
                        .foregroundColor(.gray))
            }
            .frame(width: 50, height: 70)
            .cornerRadius(6)
            .clipped()

            // Book Info
            VStack(alignment: .leading, spacing: 4) {
                Text(book.title)
                    .font(.headline)
                    .lineLimit(2)
                Text(book.authorsDisplay.isEmpty ? "Unknown Author" : book.authorsDisplay)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .lineLimit(1)
                Text(book.publisher)
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .lineLimit(1)
            }

            Spacer()

            // Favorite Button
            Button(action: onToggleFavorite) {
                Image(systemName: isFavorite ? "heart.fill" : "heart")
                    .foregroundColor(isFavorite ? .red : .gray)
                    .imageScale(.large)
            }
            .buttonStyle(.plain)
        }
        .padding(.vertical, 6)
    }
}
