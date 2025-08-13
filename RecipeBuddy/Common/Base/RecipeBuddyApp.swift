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
    var body: some Scene {
        WindowGroup {
            NavigationStack {
                HomeView()
            }
            .preferredColorScheme(.light)
        }
    }
}
