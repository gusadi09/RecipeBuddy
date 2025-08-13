//
//  FavoriteView.swift
//  RecipeBuddy
//
//  Created by Ewide Dev 5 on 13/08/25.
//

import SwiftUI

struct FavoriteView: View {
    @State var viewModel = FavoriteViewModel()
    var body: some View {
        Group {
            if viewModel.transform().isEmpty {
                VStack {
                    Text("You don't have any favorite recipe right now")
                        .font(.headline)
                        .multilineTextAlignment(.center)
                        .foregroundStyle(.gray)
                }
                .padding()
            } else {
                List {
                    
                    ForEach(viewModel.transform()) { recipe in
                        RecipeCard(recipe: recipe)
                            .listRowSeparator(.hidden)
                            .onTapGesture {
                                viewModel.selectedRecipe(recipe)
                            }
                    }
                    
                }
                .listStyle(.plain)
            }
        }
        .navigationTitle("Favorite")
        .task {
            await viewModel.getAllFavorite()
        }
        .navigationDestination(item: $viewModel.selectedRecipe) {
            DetailView(recipe: $0)
        }
        .alert(isPresented: $viewModel.isError) {
            Alert(title: Text("Attention"), message: Text(viewModel.errorMessage.orEmpty()))
        }
    }
}

#Preview {
    FavoriteView()
}
