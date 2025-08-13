//
//  RecipeRemoteDataSource.swift
//  RecipeBuddy
//
//  Created by Ewide Dev 5 on 13/08/25.
//

import Foundation

protocol RecipeRemoteDataSource {
    func fetchRemoteRecipes() async throws -> RecipeResponse
    func decodeBundleJSON() async throws -> RecipeResponse
    func searchRecipes(query: String, filter: FilterType, sort: SortType) async throws -> RecipeResponse
}
