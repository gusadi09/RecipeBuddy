//
//  RecipeBuddyTests.swift
//  RecipeBuddyTests
//
//  Created by Ewide Dev 5 on 12/08/25.
//

import Testing
import Foundation
@testable import RecipeBuddy

@Suite(.serialized)
struct RecipeBuddyTests {

    let remote = RecipeMockRemoteDataSource()
    let local = RecipeMockLocalDataSource()
    
    @Test func test_decodeBundleJSON() async throws {
        let data = try await remote.decodeBundleJSON()
        
        #expect(!data.isEmpty)
    }
    
    @Test func test_getRemoteJSON() async throws {
        let data = try await remote.fetchRemoteRecipes()
        
        #expect(!data.isEmpty)
    }
    
    @Test func test_filterRemoteJSON() async throws {
        let data = try await remote.searchRecipes(query: "garlic", filter: .quick, sort: .ascendingName)
        
        #expect((data.first?.id ?? "") == "r1")
    }
    
    @Test func test_emptyFilterRemoteJSON() async throws {
        let data = try await remote.searchRecipes(query: "", filter: .all, sort: .ascendingName)
        
        #expect(data.count > 1)
    }
    
    @Test
    func test_addFavorite() async throws {
        try await local.saveFavoriteRecipe(
            Recipe(
                id: "ar10",
                title: "Soup",
                tags: ["Soup", "Hot"],
                minutes: 45,
                image: URL(string: "https://www.connoisseurusveg.com/wp-content/uploads/2024/02/vegetable-noodle-soup-sq.jpg"),
                ingredients: [
                    Ingridient(name: "Chicken", quantity: "500 g")
                ],
                steps: ["Steam chicken"]
            )
        )
        
        let data = try await local.getAllFavoriteRecipes()
        
        #expect((data.first?.tags.count ?? 0) > 0)
    }
    
    @Test
    func test_deleteFavorite() async throws {
        var data = try await local.getAllFavoriteRecipes()
        
        guard let first = data.first else {
            return
        }
        
        try await local.removeFavoriteRecipe(first)
        
        data = try await local.getAllFavoriteRecipes()
        
        #expect(data.isEmpty)
    }
}
