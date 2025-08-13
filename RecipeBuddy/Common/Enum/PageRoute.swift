//
//  PageRoute.swift
//  RecipeBuddy
//
//  Created by Ewide Dev 5 on 13/08/25.
//

import Foundation

enum PageRoute: Hashable, Codable {
    case home
    case recipeDetail(String)
    case favorite
}
