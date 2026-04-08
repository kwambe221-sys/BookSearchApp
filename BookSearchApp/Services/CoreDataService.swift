//
//  CoreDataService.swift
//  BookSearchApp
//
//  Created by Boateng, Kwame on 4/7/26.
//

// Services/CoreDataService.swift
import CoreData
import Foundation

class CoreDataService {
    static let shared = CoreDataService()

    let container: NSPersistentContainer

    private init() {
        container = NSPersistentContainer(name: "BookSearchApp")
        container.loadPersistentStores { _, error in
            if let error {
                fatalError("Core Data failed to load: \(error.localizedDescription)")
            }
        }
        container.viewContext.automaticallyMergesChangesFromParent = true
    }

    var context: NSManagedObjectContext {
        container.viewContext
    }

    // MARK: - CRUD Operations

    func saveFavorite(_ book: Book) {
        let entity = BookEntity(context: context)
        entity.id = book.id
        entity.title = book.title
        entity.authorsRaw = book.authors.joined(separator: "|||")
        entity.publisher = book.publisher
        entity.coverURL = book.coverURL
        entity.bookDescription = book.description
        saveContext()
    }

    func deleteFavorite(id: String) {
        let request: NSFetchRequest<BookEntity> = BookEntity.fetchRequest()
        request.predicate = NSPredicate(format: "id == %@", id)
        if let results = try? context.fetch(request) {
            results.forEach { context.delete($0) }
            saveContext()
        }
    }

    func fetchFavorites() -> [Book] {
        let request: NSFetchRequest<BookEntity> = BookEntity.fetchRequest()
        let entities = (try? context.fetch(request)) ?? []
        return entities.map { entity in
            Book(
                id: entity.id ?? "",
                title: entity.title ?? "Unknown",
                authors: entity.authorsRaw?.components(separatedBy: "|||") ?? [],
                publisher: entity.publisher ?? "Unknown",
                coverURL: entity.coverURL,
                description: entity.bookDescription
            )
        }
    }

    func isFavorite(id: String) -> Bool {
        let request: NSFetchRequest<BookEntity> = BookEntity.fetchRequest()
        request.predicate = NSPredicate(format: "id == %@", id)
        return (try? context.count(for: request)) ?? 0 > 0
    }

    private func saveContext() {
        guard context.hasChanges else { return }
        try? context.save()
    }
}
