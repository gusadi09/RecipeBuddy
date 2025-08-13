//
//  RecipeDefaultRepository.swift
//  RecipeBuddy
//
//  Created by Ewide Dev 5 on 13/08/25.
//

import Foundation

final class RecipeDefaultRepository: RecipeRepository {
    let remoteDataSource: RecipeRemoteDataSource
    let localDataSource: RecipeLocalDataSource
    
    init(
        remoteDataSource: RecipeRemoteDataSource = RecipeRemoteDefaultDataSource(),
        localDataSource: RecipeLocalDataSource = RecipeDefaultLocalDataSource()
    ) {
        self.remoteDataSource = remoteDataSource
        self.localDataSource = localDataSource
    }
    
    func getAllFavoriteRecipes() async throws -> [Recipe] {
        try await self.localDataSource.getAllFavoriteRecipes()
    }
    
    func saveFavoriteRecipe(_ recipe: Recipe) async throws {
        try await self.localDataSource.saveFavoriteRecipe(recipe)
    }
    
    func removeFavoriteRecipe(_ recipe: Recipe) async throws {
        try await self.localDataSource.removeFavoriteRecipe(recipe)
    }
    
    func fetchRecipes(query: String, filter: FilterType, sort: SortType) async throws -> RecipeResponse {
        try await self.remoteDataSource.searchRecipes(query: query, filter: filter, sort: sort)
    }
}
