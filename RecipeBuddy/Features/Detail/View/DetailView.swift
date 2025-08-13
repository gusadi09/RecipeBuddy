//
//  DetailView.swift
//  RecipeBuddy
//
//  Created by Ewide Dev 5 on 13/08/25.
//

import SwiftUI

struct DetailView: View {
    let recipe: RecipeData
    @State var viewModel = DetailViewModel()
    
    var body: some View {
        GeometryReader { geometry in
            ScrollView(.vertical) {
                LazyVStack(alignment: .leading) {
                    AsyncImage(url: recipe.image) { phase in
                        switch phase {
                        case .empty:
                            ProgressView()
                                .progressViewStyle(.circular)
                        case .success(let image):
                            image
                                .resizable()
                        case .failure:
                            Image(systemName: "exclamationmark.circle")
                                .scaledToFit()
                        @unknown default:
                            ProgressView()
                                .progressViewStyle(.circular)
                        }
                    }
                    .frame(width: geometry.size.width, height: geometry.size.height/3)
                    
                    VStack(alignment: .leading) {
                        HStack {
                            VStack(alignment: .leading) {
                                Text(recipe.title.orEmpty())
                                    .font(.headline)
                                    .foregroundStyle(.black)
                                
                                LazyHGrid(rows: [GridItem(.flexible(), spacing: 0)], alignment: .top, spacing: 10) {
                                    ForEach(recipe.tags, id: \.self) {
                                        Text($0)
                                            .font(.system(size: 12, weight: .semibold))
                                            .foregroundStyle(.white)
                                            .padding(8)
                                            .background(Color.black)
                                            .clipShape(Capsule())
                                    }
                                }
                                .frame(height: 45)
                            }
                            
                            Spacer()
                            
                            Button {
                                Task {
                                    await viewModel.addFavorite(with: recipe)
                                }
                            } label: {
                                Image(systemName: viewModel.isFavorite ? "heart.fill" : "heart")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 20)
                                    .foregroundStyle(.red)
                            }
                            
                        }
                        
                        Text("Ingridients")
                            .font(.title3)
                            .fontWeight(.semibold)
                            .foregroundStyle(.black)
                            .padding(.bottom, 8)
                        
                        VStack(alignment: .leading) {
                            ForEach(recipe.ingredients.indices, id:\.self) { idx in
                                HStack(alignment: .top, spacing: 2) {
                                    Text("\(idx+1). ")
                                        .font(.system(size: 12))
                                    
                                    Text("\(recipe.ingredients[idx].quantity.orEmpty()) \(recipe.ingredients[idx].name.orEmpty())")
                                        .font(.system(size: 12))
                                    
                                    Spacer()
                                }
                                .foregroundStyle(.black)
                            }
                        }
                        .padding()
                        .background(
                            RoundedRectangle(cornerRadius: 10)
                                .foregroundStyle(.gray.opacity(0.3))
                        )
                        
                        Text("Cooking Steps")
                            .font(.title3)
                            .fontWeight(.semibold)
                            .foregroundStyle(.black)
                            .padding(.bottom, 8)
                            .padding(.top)
                        
                        VStack(alignment: .leading) {
                            ForEach(recipe.steps.indices, id:\.self) { idx in
                                HStack(alignment: .top, spacing: 2) {
                                    Text("\(idx+1). ")
                                        .font(.system(size: 12))
                                    
                                    Text("\(recipe.steps[idx])")
                                        .font(.system(size: 12))
                                    
                                    Spacer()
                                }
                                .foregroundStyle(.black)
                            }
                        }
                        .padding()
                        .background(
                            RoundedRectangle(cornerRadius: 10)
                                .foregroundStyle(.gray.opacity(0.3))
                        )
                    }
                    .padding()
                }
                .onAppear {
                    Task {
                        await viewModel.getAllFavorite()
                        viewModel.checkFavorite(with: recipe)
                    }
                }
                .alert(isPresented: $viewModel.isError) {
                    Alert(title: Text("Attention"), message: Text(viewModel.errorMessage.orEmpty()))
                }
            }
        }
    }
}

#Preview {
    DetailView(recipe: RecipeData(
        id: "r01",
        title: "Garlic Lemon Chicken",
        tags: ["quick", "protein"],
        minutes: 25,
        image: URL(string: "https://picsum.photos/seed/r1/600/400"),
        ingredients: [
            IngridientData(name: "Chicken breast", quantity: "300 g")
        ], steps: ["Marinate chicken with garlic, lemon juice, salt, pepper."]
    ))
}
