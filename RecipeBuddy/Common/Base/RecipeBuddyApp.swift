//
//  RecipeBuddyApp.swift
//  RecipeBuddy
//
//  Created by Ewide Dev 5 on 12/08/25.
//

import SwiftUI
import SwiftData

@main
struct RecipeBuddyApp: App {
    var sharedModelContainer: ModelContainer = {
        let schema = Schema([
            Item.self,
        ])
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)

        do {
            return try ModelContainer(for: schema, configurations: [modelConfiguration])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()
    
    @Bindable var navigation = NavigationViewModel()

    var body: some Scene {
        WindowGroup {
            NavigationStack(path: $navigation.stack) {
                HomeView()
            }
        }
        .modelContainer(sharedModelContainer)
    }
}
