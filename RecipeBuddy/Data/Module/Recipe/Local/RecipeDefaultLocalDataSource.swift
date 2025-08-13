//
//  RecipeDefaultLocalDataSource.swift
//  RecipeBuddy
//
//  Created by Ewide Dev 5 on 13/08/25.
//

import SwiftData

final class RecipeDefaultLocalDataSource: RecipeLocalDataSource {
    private let context: AppModelContainer
    
    init(context: AppModelContainer = AppModelContainer.shared) {
        self.context = context
    }
    
    @MainActor
    func getAllFavoriteRecipes() async throws -> [Recipe] {
        let data = try context.modelContainer.mainContext.fetch(FetchDescriptor<Recipe>())
        
        return data
    }
    
    @MainActor
    func saveFavoriteRecipe(_ recipe: Recipe) async throws {
        context.modelContainer.mainContext.insert(recipe)
        
        try context.modelContainer.mainContext.save()
    }
    
    @MainActor
    func removeFavoriteRecipe(_ recipe: Recipe) async throws {
        context.modelContainer.mainContext.delete(recipe)
        
        try context.modelContainer.mainContext.save()
    }
}
