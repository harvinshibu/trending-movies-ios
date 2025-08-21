//
//  FavouritesDBService.swift
//  trending-movies-ios
//
//  Created by Harvin Shibu on 21/08/25.
//

import Foundation
import CoreData

@MainActor
struct FavouritesDBService {
    static let shared = FavouritesDBService()
    
    private let manager = CoreDataManager.shared
    
    func getFavourites() -> [MovieDetailModel]? {
        guard let favourites = CoreDataManager.getAllData(CDConstants.ENTITY_NAME.Favourites,
                                                          ctx: manager.context) as? [FavouritesCDModel] else {
            return nil
        }
        
         return favourites.compactMap { fav in
            guard let json = fav.data else { return nil }
            return try? JSONDecoder().decode(MovieDetailModel.self, from: Data(json.utf8))
        }
    }
    
    
    func deleteFavouritesData() {
        CoreDataManager.deleteAllData(CDConstants.ENTITY_NAME.Favourites, ctx: CoreDataManager.shared.context)
        CoreDataManager.save(CoreDataManager.shared.context)
    }
    
    func addToFavourites(movie: MovieDetailModel) {
        let predicate = NSPredicate(format: "id == %d", movie.id)
        
        // Check if already in favourites
        if let results = CoreDataManager.getAllDataUsingPredicate(
            CDConstants.ENTITY_NAME.Favourites,
            ctx: manager.context,
            predicate: predicate
        ) as? [FavouritesCDModel], !results.isEmpty {
            return
        }
        
        guard let movieData = CommonFunctions.shared.modelToJSONString(movie) else{
            return
        }
        // Insert new record
        manager.context.performAndWait {
            let model = FavouritesCDModel(context: manager.context)
            model.id = Int64(movie.id)
            model.data = movieData
            
            do {
                try manager.context.save()
            } catch {
                manager.context.rollback()
                print("Failed to save data: \(error)")
            }
        }
    }
    
    func removeFromFavourites(movieId: Int) {
        let predicate = NSPredicate(format: "id == %d", movieId)
        
        if let results = CoreDataManager.getAllDataUsingPredicate(
            CDConstants.ENTITY_NAME.Favourites,
            ctx: manager.context,
            predicate: predicate
        ) as? [FavouritesCDModel] {
            
            results.forEach { manager.context.delete($0) }
            
            do {
                try manager.context.save()
            } catch {
                manager.context.rollback()
                print("Failed to remove favourites: \(error)")
            }
        }
    }
    
    func isInFavourites(movieId: Int) -> Bool {
        let predicate = NSPredicate(format: "id == %d", movieId)
        if let results = CoreDataManager.getAllDataUsingPredicate(
            CDConstants.ENTITY_NAME.Favourites,
            ctx: manager.context,
            predicate: predicate
        ) as? [FavouritesCDModel] {
            return !results.isEmpty
        }
        return false
    }
    
    private init() {}
}
