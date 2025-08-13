//
//  RecipeMockLocalDataSource.swift
//  RecipeBuddyTests
//
//  Created by Ewide Dev 5 on 13/08/25.
//

@testable import RecipeBuddy
import Foundation
import SwiftData

final class RecipeMockLocalDataSource: RecipeLocalDataSource {
    
    private let context: ModelContext
    
    init(context: ModelContext = AppModelContainer.mockContext) {
        self.context = context
    }
    
    @MainActor
    func getAllFavoriteRecipes() async throws -> [RecipeBuddy.Recipe] {
        let data = try context.fetch(FetchDescriptor<Recipe>())
        
        return data
    }
    
    @MainActor
    func saveFavoriteRecipe(_ recipe: RecipeBuddy.Recipe) async throws {
        context.insert(recipe)
        
        try context.save()
    }
    
    @MainActor
    func removeFavoriteRecipe(_ recipe: RecipeBuddy.Recipe) async throws {
        context.delete(recipe)
        
        try context.save()
    }
}
