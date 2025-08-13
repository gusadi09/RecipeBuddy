//
//  RecipeRemoteDefaultDataSource.swift
//  RecipeBuddy
//
//  Created by Ewide Dev 5 on 13/08/25.
//

import Foundation

final class RecipeRemoteDefaultDataSource: RecipeRemoteDataSource {
    
    private let provider: RecipeProvider
    
    init(provider: RecipeProvider = RecipeDefaultProvider()) {
        self.provider = provider
    }
    
    func fetchRemoteRecipes() async throws -> RecipeResponse {
        try await provider.request(endpoint: RecipeEndpoint())
    }
    
    func decodeBundleJSON() async throws -> RecipeResponse {
        try provider.jsonBundle(with: "recipe")
    }
    
    func searchRecipes(query: String, filter: FilterType, sort: SortType) async throws -> RecipeResponse {
        let data: RecipeResponse
        do {
            data = try await fetchRemoteRecipes()
        } catch {
            data = try await decodeBundleJSON()
        }
        
        return data.filter({
            guard !query.isEmpty else { return true }
            
            return ($0.title ?? "").lowercased().contains(query.lowercased())
        }).filter({
            guard filter != .all else { return true }
            
            return $0.tags.contains { tag in
                guard let type = FilterType(rawValue: tag) else { return true }
                return type == filter
            }
        })
        .sorted {
            switch sort {
            case .ascendingTime:
                $0.minutes ?? 0 < $1.minutes ?? 0
            case .descendingTime:
                $0.minutes ?? 0 > $1.minutes ?? 0
            case .ascendingName:
                $0.title ?? "" < $1.title ?? ""
            case .descendingName:
                $0.title ?? "" > $1.title ?? ""
            }
        }
    }
}
