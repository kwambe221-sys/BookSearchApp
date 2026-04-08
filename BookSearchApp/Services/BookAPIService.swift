//
//  BookAPIService.swift
//  BookSearchApp
//
//  Created by Boateng, Kwame on 4/7/26.
//

// Services/BookAPIService.swift
import Foundation

class BookAPIService {
    static let shared = BookAPIService()
    private init() {}

    func searchBooks(query: String) async throws -> [Book] {
        let encoded = query.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? query
        let urlString = "https://openlibrary.org/search.json?q=\(encoded)&limit=20&fields=key,title,author_name,publisher,cover_i,first_sentence"
        guard let url = URL(string: urlString) else {
            throw URLError(.badURL)
        }
        let (data, response) = try await URLSession.shared.data(from: url)
        guard let httpResponse = response as? HTTPURLResponse,
              httpResponse.statusCode == 200 else {
            throw URLError(.badServerResponse)
        }
        let decoded = try JSONDecoder().decode(SearchResponse.self, from: data)
        return decoded.docs
    }
}
