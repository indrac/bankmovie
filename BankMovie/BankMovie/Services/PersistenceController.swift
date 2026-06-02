//
//  PersistenceController.swift
//  BankMovie
//
//  Created by Indra Cahyadi on 02/06/26.
//

import CoreData

class PersistenceController {
    static let shared = PersistenceController()
    
    let container: NSPersistentContainer
    
    init(inMemory: Bool = false) {
        container = NSPersistentContainer(name: "BankMovie")
        
        if inMemory {
            container.persistentStoreDescriptions.first?.url = URL(fileURLWithPath: "/dev/null")
        }
        
        container.loadPersistentStores { description, error in
            if let error = error {
                fatalError("Failed to load Core Data stack: \(error)")
            }
        }
        
        container.viewContext.automaticallyMergesChangesFromParent = true
        container.viewContext.mergePolicy = NSMergeByPropertyObjectTrumpMergePolicy
    }
    
    var viewContext: NSManagedObjectContext {
        return container.viewContext
    }
    
    func save() {
        let context = container.viewContext
        
        if context.hasChanges {
            do {
                try context.save()
            } catch {
                let nsError = error as NSError
                print("Failed to save context: \(nsError), \(nsError.userInfo)")
            }
        }
    }
}

// MARK: - Favorite Movie Operations
extension PersistenceController {
    func addFavorite(movie: Movie) {
        let context = container.viewContext
        let favoriteMovie = FavoriteMovieEntity(context: context)
        
        favoriteMovie.id = Int64(movie.id)
        favoriteMovie.title = movie.title
        favoriteMovie.overview = movie.overview
        favoriteMovie.posterPath = movie.posterPath
        favoriteMovie.backdropPath = movie.backdropPath
        favoriteMovie.releaseDate = movie.releaseDate
        favoriteMovie.voteAverage = movie.voteAverage
        favoriteMovie.voteCount = Int64(movie.voteCount)
        favoriteMovie.popularity = movie.popularity
        favoriteMovie.dateAdded = Date()
        
        save()
    }
    
    func removeFavorite(movieId: Int) {
        let context = container.viewContext
        let fetchRequest: NSFetchRequest<FavoriteMovieEntity> = FavoriteMovieEntity.fetchRequest()
        fetchRequest.predicate = NSPredicate(format: "id == %d", movieId)
        
        do {
            let results = try context.fetch(fetchRequest)
            for result in results {
                context.delete(result)
            }
            save()
        } catch {
            print("Failed to remove favorite: \(error)")
        }
    }
    
    func isFavorite(movieId: Int) -> Bool {
        let context = container.viewContext
        let fetchRequest: NSFetchRequest<FavoriteMovieEntity> = FavoriteMovieEntity.fetchRequest()
        fetchRequest.predicate = NSPredicate(format: "id == %d", movieId)
        
        do {
            let count = try context.count(for: fetchRequest)
            return count > 0
        } catch {
            print("Failed to check favorite: \(error)")
            return false
        }
    }
    
    func fetchAllFavorites() -> [Movie] {
        let context = container.viewContext
        let fetchRequest: NSFetchRequest<FavoriteMovieEntity> = FavoriteMovieEntity.fetchRequest()
        fetchRequest.sortDescriptors = [NSSortDescriptor(keyPath: \FavoriteMovieEntity.dateAdded, ascending: false)]
        
        do {
            let results = try context.fetch(fetchRequest)
            return results.map { entity in
                Movie(
                    id: Int(entity.id),
                    title: entity.title ?? "",
                    overview: entity.overview ?? "",
                    posterPath: entity.posterPath,
                    backdropPath: entity.backdropPath,
                    releaseDate: entity.releaseDate,
                    voteAverage: entity.voteAverage,
                    voteCount: Int(entity.voteCount),
                    popularity: entity.popularity,
                    originalLanguage: nil,
                    adult: nil
                )
            }
        } catch {
            print("Failed to fetch favorites: \(error)")
            return []
        }
    }
}
