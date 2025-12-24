//
//  MenuItemsView.swift
//  LittleLemonDinnerMenuApp
//
//  Created by Baren Baruna Harahap on 23/12/25.
//

import SwiftUI

struct MenuItemsView: View {
    @StateObject private var viewModel = MenuViewViewModel()
    @State private var showingOptions = false
    
    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    
    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVGrid(columns: columns) {
                    // Food Section
                    if !viewModel.foodMenuItems.isEmpty {
                        Section(header: sectionHeader(title: "Food")) {
                            ForEach(viewModel.foodMenuItems) { item in
                                NavigationLink(destination: MenuItemDetailsView(menuItem: item)) {
                                    MenuItemGridItem(menuItem: item)
                                }
                            }
                        }
                    }
                    
                    // Drink section
                    if !viewModel.drinkMenuItems.isEmpty {
                        Section(header: sectionHeader(title: "Drinks")) {
                            ForEach(viewModel.drinkMenuItems) { item in
                                NavigationLink(destination: MenuItemDetailsView(menuItem: item)) {
                                    MenuItemGridItem(menuItem: item)
                                }
                            }
                        }
                    }
                    
                    // Dessert Section
                    if !viewModel.dessertMenuItems.isEmpty {
                        Section(header: sectionHeader(title: "Dessert")) {
                            ForEach(viewModel.dessertMenuItems) { item in
                                NavigationLink(destination: MenuItemDetailsView(menuItem: item)) {
                                    MenuItemGridItem(menuItem: item)
                                }
                            }
                        }
                    }
                }
                .padding()
            }
            .navigationTitle("Menu")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                        showingOptions.toggle()
                    }) {
                        Image(systemName: "slider.horizontal.3")
                    }
                }
            }
            .sheet(isPresented: $showingOptions) {
                MenuItemsOptionView(viewModel: viewModel)
            }
        }
    }
    
    func sectionHeader(title: String) -> some View {
        Text(title)
            .font(.title2)
            .bold()
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.vertical, 5)
            .background(Color(.systemBackground))
    }
}

// Helper view for Grid Item
struct MenuItemGridItem: View {
    let menuItem: MenuItem
    
    var body: some View {
        VStack {
            Rectangle()
                .foregroundColor(.black)
                .aspectRatio(1, contentMode: .fit)
            
            Text(menuItem.title)
                .foregroundColor(.primary)
                .padding(.top, 5)
        }
    }
}

struct MenuItemsView_Previews: PreviewProvider {
    static var previews: some View {
        MenuItemsView()
    }
}
