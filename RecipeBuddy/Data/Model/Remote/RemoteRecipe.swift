//
//  RemoteRecipe.swift
//  RecipeBuddy
//
//  Created by Ewide Dev 5 on 13/08/25.
//

import Foundation

typealias RecipeResponse = [RecipeData]

struct RecipeData: Codable, Identifiable, Hashable {
    static func == (lhs: RecipeData, rhs: RecipeData) -> Bool {
        lhs.id.orEmpty() == rhs.id.orEmpty()
    }
    
    let id: String?
    let title: String?
    let tags: [String]
    let minutes: UInt?
    let image: URL?
    let ingredients: [IngridientData]
    let steps: [String]
    
    init(id: String?, title: String?, tags: [String], minutes: UInt?, image: URL?, ingredients: [IngridientData], steps: [String]) {
        self.id = id
        self.title = title
        self.tags = tags
        self.minutes = minutes
        self.image = image
        self.ingredients = ingredients
        self.steps = steps
    }
}

struct IngridientData: Codable, Hashable {
    let name: String?
    let quantity: String?
    
    init(name: String?, quantity: String?) {
        self.name = name
        self.quantity = quantity
    }
}
