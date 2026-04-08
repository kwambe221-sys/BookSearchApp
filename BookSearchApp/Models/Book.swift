//
//  Book.swift
//  BookSearchApp
//
//  Created by Boateng, Kwame on 4/7/26.
//

// Models/Book.swift
import Foundation

struct Book: Decodable, Identifiable {
    let id: String
    let title: String
    let authors: [String]
    let publisher: String
    let coverURL: String?
    let description: String?

    // Computed for display
    var authorsDisplay: String {
        authors.joined(separator: ", ")
    }

    enum CodingKeys: String, CodingKey {
        case key, title, author_name, publisher, cover_i, first_sentence
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let key = try container.decode(String.self, forKey: .key)
        self.id = key
        self.title = try container.decodeIfPresent(String.self, forKey: .title) ?? "Unknown Title"
        self.authors = try container.decodeIfPresent([String].self, forKey: .author_name) ?? []
        let publishers = try container.decodeIfPresent([String].self, forKey: .publisher) ?? []
        self.publisher = publishers.first ?? "Unknown Publisher"
        if let coverId = try container.decodeIfPresent(Int.self, forKey: .cover_i) {
            self.coverURL = "https://covers.openlibrary.org/b/id/\(coverId)-M.jpg"
        } else {
            self.coverURL = nil
        }
        let sentences = try container.decodeIfPresent([String].self, forKey: .first_sentence)
        self.description = sentences?.first
    }

    // Manual init for reconstructing from Core Data
    init(id: String, title: String, authors: [String], publisher: String,
         coverURL: String?, description: String?) {
        self.id = id
        self.title = title
        self.authors = authors
        self.publisher = publisher
        self.coverURL = coverURL
        self.description = description
    }
}

// API response wrapper
struct SearchResponse: Decodable {
    let docs: [Book]
}
