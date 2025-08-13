//
//  AppModelContainer.swift
//  RecipeBuddy
//
//  Created by Ewide Dev 5 on 13/08/25.
//

import SwiftData

enum AppModelContainer {
    private static var modelContainer: ModelContainer = {
        let schema = Schema([
            Recipe.self,
            Ingridient.self
        ])
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)
        
        do {
            return try ModelContainer(for: schema, configurations: [modelConfiguration])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()
    
    private static var mockModelContainer: ModelContainer = {
        let schema = Schema([
            Recipe.self,
            Ingridient.self
        ])
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: true)
        
        do {
            return try ModelContainer(for: schema, configurations: [modelConfiguration])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()
    
    static let context: ModelContext = {
        return ModelContext(modelContainer)
    }()
    
    static let mockContext: ModelContext = {
        return ModelContext(mockModelContainer)
    }()
}
