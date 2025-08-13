//
//  FavoriteViewModel.swift
//  RecipeBuddy
//
//  Created by Ewide Dev 5 on 13/08/25.
//

import Foundation

@Observable
final class FavoriteViewModel {
    @ObservationIgnored
    private let recipeRepository: RecipeRepository
    
    var favorite: [Recipe] = []
    var selectedRecipe: RecipeData?
    var isError: Bool = false
    var errorMessage: String?
    
    init(recipeRepository: RecipeRepository = RecipeDefaultRepository()) {
        self.recipeRepository = recipeRepository
    }
    
    func getAllFavorite() async {
        do {
            favorite = try await recipeRepository.getAllFavoriteRecipes()
        } catch {
            isError = true
            errorMessage = error.localizedDescription
        }
    }
    
    func transform() -> [RecipeData] {
        favorite.compactMap {
            RecipeData(
                id: $0.sid,
                title: $0.title,
                tags: $0.tags,
                minutes: $0.minutes,
                image: $0.image,
                ingredients: $0.ingredients.compactMap({
                    IngridientData(name: $0.name, quantity: $0.quantity)
                }),
                steps: $0.steps
            )
        }
    }
    
    func selectedRecipe(_ recipe: RecipeData) {
        selectedRecipe = recipe
        favorite = []
    }
}
