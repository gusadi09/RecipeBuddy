//
//  FilterType.swift
//  RecipeBuddy
//
//  Created by Ewide Dev 5 on 13/08/25.
//

import Foundation

enum FilterType: String, Codable, CaseIterable {
    case all = "all"
    case quick = "quick"
    case protein = "protein"
    case vegetarian = "vegetarian"
    case family = "family"
    case breakfast = "breakfast"
}
