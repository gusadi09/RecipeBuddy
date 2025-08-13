//
//  RecipeLocalDataSource.swift
//  RecipeBuddy
//
//  Created by Ewide Dev 5 on 13/08/25.
//

import Foundation

protocol RecipeLocalDataSource {
    func getAllFavoriteRecipes() async throws -> [Recipe]
    func saveFavoriteRecipe(_ recipe: Recipe) async throws
    func removeFavoriteRecipe(_ recipe: Recipe) async throws
}
