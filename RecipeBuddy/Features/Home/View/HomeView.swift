//
//  ContentView.swift
//  RecipeBuddy
//
//  Created by Ewide Dev 5 on 12/08/25.
//

import SwiftUI
import SwiftData

struct HomeView: View {
    @Bindable var viewModel = HomeViewModel()

    var body: some View {
        Text("Hello, World!")
    }
}

#Preview {
    HomeView()
        .modelContainer(for: Item.self, inMemory: true)
}
