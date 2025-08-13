//
//  DetailViewModel.swift
//  RecipeBuddy
//
//  Created by Ewide Dev 5 on 13/08/25.
//

import Foundation

@Observable
final class DetailViewModel {
    @ObservationIgnored
    private let recipeRepository: RecipeRepository
    private let local = RecipeDefaultLocalDataSource()
    
    var favorite: [Recipe] = []
    var isFavorite = false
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
    
    func checkFavorite(with recipe: RecipeData) {
        isFavorite = favorite.contains(where: {$0.sid == recipe.id.orEmpty()})
    }
    
    func addFavorite(with recipe: RecipeData) async {
        do {
            let recipeData = Recipe(
                sid: recipe.id.orEmpty(),
                title: recipe.title.orEmpty(),
                tags: recipe.tags,
                minutes: recipe.minutes.orZero(),
                image: recipe.image,
                ingredients: recipe.ingredients.compactMap({
                    Ingridient(name: $0.name.orEmpty(), quantity: $0.quantity.orEmpty())
                }),
                steps: recipe.steps
            )
            
            if isFavorite {
                guard let deletedData = favorite.first(where: {$0.sid == recipeData.sid}) else { return }
                try await recipeRepository.removeFavoriteRecipe(deletedData)
            } else {
                try await recipeRepository.saveFavoriteRecipe(recipeData)
            }
            
            await getAllFavorite()
            checkFavorite(with: recipe)
        } catch {
            isError = true
            errorMessage = error.localizedDescription
            print(error.localizedDescription)
        }
    }
}
