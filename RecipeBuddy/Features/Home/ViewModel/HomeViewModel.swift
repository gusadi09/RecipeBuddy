//
//  HomeViewModel.swift
//  RecipeBuddy
//
//  Created by Ewide Dev 5 on 13/08/25.
//

import Combine
import Foundation
import SwiftUI

@Observable
final class HomeViewModel {
    @ObservationIgnored
    private let recipeRepository: RecipeRepository
    
    @ObservationIgnored
    private var cancellables = Set<AnyCancellable>()
    
    @ObservationIgnored
    private let searchTextSubject = PassthroughSubject<String, Never>()
    
    var selectedRecipe: RecipeData?
    var recipes: RecipeResponse = []
    var errorMessage: String?
    var isError: Bool = false
    var filterType: FilterType = .all
    var sortType: SortType?
    var searchText: String = "" {
        didSet {
            searchTextSubject.send(searchText)
        }
    }
    var showFilterSheet: Bool = false
    var showSortSheet: Bool = false
    
    init(recipeRepository: RecipeRepository = RecipeDefaultRepository()) {
        self.recipeRepository = recipeRepository
    }
    
    func fetchRecipes(with query: String = "", filter: FilterType = .all, sort: SortType = .ascendingTime) async {
        do {
            let data = try await self.recipeRepository.fetchRecipes(query: query, filter: filter, sort: sort)
            
            recipes = data
        } catch (let error as NetworkError) {
            isError = true
            errorMessage = error.message
        } catch {
            isError = true
            errorMessage = "Something went wrong, please try again later."
        }
    }
    
    func search() {
        searchTextSubject
            .debounce(for: .milliseconds(500), scheduler: DispatchQueue.main)
            .removeDuplicates()
            .sink { [weak self] debouncedText in
                guard let self = self else { return }
                Task {
                    await self.fetchRecipes(with: debouncedText, filter: self.filterType, sort: self.sortType ?? .ascendingTime)
                }
            }
            .store(in: &cancellables)
    }
    
    func filterColor() -> Color {
        filterType == .all ? Color.black : Color.green
    }
    
    func filterBold() -> Font.Weight {
        filterType == .all ? .regular : .bold
    }
    
    func sortColor() -> Color {
        sortType == .none ? Color.black : Color.green
    }
    
    func sortBold() -> Font.Weight {
        sortType == .none ? .regular : .bold
    }
    
    func changeSort(with type: SortType) {
        sortType = type
        showSortSheet.toggle()
        Task {
            await fetchRecipes(with: searchText, filter: filterType, sort: type)
        }
    }
    
    func changeFilter(with type: FilterType) {
        filterType = type
        showFilterSheet.toggle()
        Task {
            await fetchRecipes(with: searchText, filter: type, sort: sortType ?? .ascendingTime)
        }
    }
    
    func selectedFilterColor(from type: FilterType) -> Color {
        filterType == type ? Color.green : Color.black
    }
    
    func selectedSortColor(from type: SortType) -> Color {
        sortType == type ? Color.green : Color.black
    }
    
    func selectedSortBold(from type: SortType) -> Font.Weight {
        sortType == type ? .bold : .regular
    }
    
    func selectedFilterBold(from type: FilterType) -> Font.Weight {
        filterType == type ? .bold : .regular
    }
    
    func selectedRecipe(_ recipe: RecipeData) {
        selectedRecipe = recipe
    }
}
