//
//  RecipeCard.swift
//  RecipeBuddy
//
//  Created by Ewide Dev 5 on 13/08/25.
//

import SwiftUI

struct RecipeCard: View {
    
    let recipe: RecipeData
    
    var body: some View {
        HStack {
            AsyncImage(url: recipe.image) { phase in
                switch phase {
                case .empty:
                    ProgressView()
                        .progressViewStyle(.circular)
                case .success(let image):
                    image
                        .resizable()
                case .failure(let error):
                    Image(systemName: "exclamationmark.circle")
                        .scaledToFit()
                @unknown default:
                    ProgressView()
                        .progressViewStyle(.circular)
                }
            }
            .frame(width: 100, height: 110)
            .background(Color.gray)
            
            VStack(alignment: .leading) {
                Text(recipe.title.orEmpty())
                    .font(.system(size: 14, weight: .bold))
                    .foregroundStyle(.black)
                    .lineLimit(2)
                
                LazyHGrid(rows: [GridItem(.flexible(), spacing: 0)], spacing: 10) {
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
            .padding([.leading, .vertical], 10)
            
            Spacer()
            
            (
            Text("\(recipe.minutes.orZero()) ")
                .font(.system(size: 20, weight: .bold))
                .foregroundColor(.black)
            +
            Text("min")
                .font(.system(size: 14, weight: .medium))
                .foregroundColor(.secondary)
            )
            .padding(.trailing, 10)
            
        }
        .clipShape(RoundedRectangle(cornerRadius: 10))
        .background(
            RoundedRectangle(cornerRadius: 10)
                .foregroundStyle(.background)
                .shadow(color: .black.opacity(0.2), radius: 10)
        )
    }
}

#Preview {
    RecipeCard(
        recipe: RecipeData(
            id: "r01",
            title: "Garlic Lemon Chicken",
            tags: ["quick", "protein"],
            minutes: 25,
            image: URL(string: "https://picsum.photos/seed/r1/600/400"),
            ingredients: [], steps: []
        )
    )
}
