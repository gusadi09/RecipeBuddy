//
//  ContentView.swift
//  RecipeBuddy
//
//  Created by Ewide Dev 5 on 12/08/25.
//

import SwiftUI

struct HomeView: View {
    @State var viewModel = HomeViewModel()

    var body: some View {
        ZStack {
            Group {
                if viewModel.recipes.isEmpty {
                    VStack {
                        Text("Sorry, we can't find recipe matching your search")
                            .font(.headline)
                            .multilineTextAlignment(.center)
                            .foregroundStyle(.gray)
                    }
                    .padding()
                } else {
                    List {
                        ForEach(viewModel.recipes) { recipe in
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
            .navigationTitle("Home")
            .searchable(text: $viewModel.searchText, prompt: "Find recipe...")
            .task {
                await viewModel.fetchRecipes()
            }
            .onChange(of: viewModel.searchText) { _, newVal in
                viewModel.search()
            }
            .navigationDestination(item: $viewModel.selectedRecipe) {
                DetailView(recipe: $0)
            }
            
            VStack {
                Spacer()
                
                HStack {
                    Button {
                        viewModel.showFilterSheet.toggle()
                    } label: {
                        HStack {
                            Image(systemName: "line.3.horizontal.decrease.circle")
                            
                            Text("Filter")
                        }
                        .font(.system(size: 12, weight: viewModel.filterBold()))
                        .foregroundStyle(viewModel.filterColor())
                    }
                    .padding(10)
                    
                    Rectangle()
                        .frame(width: 1, height: 30)
                        .foregroundStyle(.gray)
                    
                    Button {
                        viewModel.showSortSheet.toggle()
                    } label: {
                        HStack {
                            Image(systemName: "list.number")
                            
                            Text("Sort")
                        }
                        .font(.system(size: 12, weight: viewModel.sortBold()))
                        .foregroundStyle(viewModel.sortColor())
                    }
                    .padding(10)
                }
                .clipShape(Capsule())
                .background(
                    Capsule()
                        .foregroundStyle(Color.white)
                        .shadow(color: .black.opacity(0.2), radius: 10)
                )
                .padding(.bottom)
            }
        }
        .sheet(isPresented: $viewModel.showFilterSheet) {
            List {
                ForEach(FilterType.allCases, id: \.self) { item in
                    Button {
                        viewModel.changeFilter(with: item)
                    } label: {
                        Text(item.rawValue.capitalized)
                            .font(.system(size: 12, weight: viewModel.selectedFilterBold(from: item)))
                            .foregroundStyle(viewModel.selectedFilterColor(from: item))
                    }
                }
            }
            .listStyle(.plain)
            .presentationDetents([.medium])
        }
        .sheet(isPresented: $viewModel.showSortSheet) {
            VStack {
                List {
                    ForEach(SortType.allCases, id: \.self) { item in
                        Button {
                            viewModel.changeSort(with: item)
                        } label: {
                            Text(item.rawValue.capitalized)
                                .font(.system(size: 12, weight: viewModel.selectedSortBold(from: item)))
                                .foregroundStyle(viewModel.selectedSortColor(from: item))
                        }
                    }
                }
                .listStyle(.plain)
            }
            .presentationDetents([.medium])
        }
        .toolbar {
            NavigationLink {
                FavoriteView()
            } label: {
                Image(systemName: "heart.text.clipboard.fill")
                    .foregroundStyle(.blue)
            }
        }
        .alert(isPresented: $viewModel.isError) {
            Alert(title: Text("Attention"), message: Text(viewModel.errorMessage.orEmpty()))
        }
    }
}

#Preview {
    NavigationStack {
        HomeView()
    }
}
