//
//  Item.swift
//  RecipeBuddy
//
//  Created by Ewide Dev 5 on 12/08/25.
//

import Foundation
import SwiftData

@Model
final class Recipe {
    var sid: String
    var title: String
    var tags = [String]()
    var minutes: UInt
    var image: URL?
    @Relationship(deleteRule: .cascade) var ingredients = [Ingridient]()
    var steps = [String]()
    
    init(sid: String, title: String, tags: [String], minutes: UInt, image: URL?, ingredients: [Ingridient], steps: [String]) {
        self.sid = sid
        self.title = title
        self.tags = tags
        self.minutes = minutes
        self.image = image
        self.ingredients = ingredients
        self.steps = steps
    }
}

@Model
final class Ingridient{
    var name: String
    var quantity: String
    
    init(name: String, quantity: String) {
        self.name = name
        self.quantity = quantity
    }
}
