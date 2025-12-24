//
//  MenuItemsOptionView.swift
//  LittleLemonDinnerMenuApp
//
//  Created by Baren Baruna Harahap on 23/12/25.
//

import SwiftUI

struct MenuItemsOptionView: View {
    @Environment(\.dismiss) var dismiss
    @ObservedObject var viewModel: MenuViewViewModel
    
    var body: some View {
        NavigationStack {
            List {
                Section(header: Text("SELECTED CATEGORIES")) {
                    CategorySelectionRow(title: MenuCategory.food.rawValue, isSelected: $viewModel.isShowFood)
                    CategorySelectionRow(title: MenuCategory.drink.rawValue, isSelected: $viewModel.isShowDrinks)
                    CategorySelectionRow(title: MenuCategory.dessert.rawValue, isSelected: $viewModel.isShowDesserts)
                }
                
                Section(header: Text("SORT BY")) {
                    ForEach(SortOption.allCases) { option in
                        Button(action: {
                            viewModel.sortBy = option
                        }) {
                            HStack {
                                Text(option.rawValue)
                                Spacer()
                                if viewModel.sortBy == option {
                                    Image(systemName: "checkmark")
                                        .foregroundColor(.blue)
                                }
                            }
                        }
                        .foregroundColor(.primary)
                    }
                }
            }
            .navigationTitle("Filter")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                }
            }
        }
    }
}
    
struct CategorySelectionRow: View {
    let title: String
    @Binding var isSelected: Bool
    
    var body: some View {
        Button(action: {
            isSelected.toggle()
        }) {
            HStack {
                Text(title)
                Spacer()
                if isSelected {
                    Image(systemName: "checkmark")
                        .foregroundStyle(.blue)
                }
            }
        }
        .foregroundColor(.primary)
    }
}
    
struct MenuItemsOptionView_Previews: PreviewProvider {
    static var previews: some View {
        MenuItemsOptionView(viewModel: MenuViewViewModel())
    }
}
