//
//  RecipeDefaultLocalDataSource.swift
//  RecipeBuddy
//
//  Created by Ewide Dev 5 on 13/08/25.
//

import SwiftData

final class RecipeDefaultLocalDataSource: RecipeLocalDataSource {
    private let context: ModelContext
    
    init(context: ModelContext = AppModelContainer.context) {
        self.context = context
    }
    
    @MainActor
    func getAllFavoriteRecipes() async throws -> [Recipe] {
        let data = try context.fetch(FetchDescriptor<Recipe>())
        
        return data
    }
    
    @MainActor
    func saveFavoriteRecipe(_ recipe: Recipe) async throws {
        context.insert(recipe)
        
        try context.save()
    }
    
    @MainActor
    func removeFavoriteRecipe(_ recipe: Recipe) async throws {
        context.delete(recipe)
        
        try context.save()
    }
}
