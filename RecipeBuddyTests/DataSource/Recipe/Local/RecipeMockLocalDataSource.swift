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
    
    private let context: AppModelContainer
    
    init(context: AppModelContainer = AppModelContainer.shared) {
        self.context = context
    }
    
    @MainActor
    func getAllFavoriteRecipes() async throws -> [RecipeBuddy.Recipe] {
        let data = try context.mockModelContainer.mainContext.fetch(FetchDescriptor<Recipe>())
        
        return data
    }
    
    @MainActor
    func saveFavoriteRecipe(_ recipe: RecipeBuddy.Recipe) async throws {
        context.mockModelContainer.mainContext.insert(recipe)
        
        try context.mockModelContainer.mainContext.save()
    }
    
    @MainActor
    func removeFavoriteRecipe(_ recipe: RecipeBuddy.Recipe) async throws {
        context.mockModelContainer.mainContext.delete(recipe)
        
        try context.mockModelContainer.mainContext.save()
    }
}
