//
//  RecipeEndpoint.swift
//  RecipeBuddy
//
//  Created by Ewide Dev 5 on 13/08/25.
//

import Foundation

struct RecipeEndpoint: Endpoint {
    var baseURL: URL {
        URL(string: "https://raw.githubusercontent.com/gusadi09/DummyRecipe/refs/heads/main") ?? (NSURL() as URL)
    }
    
    var path: String {
        "/recipe.json"
    }
    
    var method: HTTPMethod {
        .get
    }
    
    var headers: [String : String]? {
        nil
    }
    
    var parameters: [String : Any]? {
        nil
    }
}
